'use strict';

const { Kafka } = require('kafkajs');
const notificationService = require('../services/notification.service');

const TOPICS = [
  'generapay.payments.created',
  'generapay.notifications.requested',
];
const DLQ_TOPIC = 'generapay.dlq.notifications';
const GROUP_ID  = 'notification-service-group';
const MAX_RETRIES = 3;

let consumer = null;
let dlqProducer = null;

async function initConsumer() {
  const kafkaRequired = process.env.KAFKA_REQUIRED === 'true';
  const brokers = (process.env.KAFKA_BROKERS || '').split(',').filter(Boolean);
  if (!brokers.length) {
    if (kafkaRequired) throw new Error('KAFKA_BROKERS required');
    console.warn('[notification-consumer] Kafka disabled — no brokers configured');
    return;
  }

  const kafka = new Kafka({ clientId: 'notification-service', brokers, retry: { retries: 5 } });
  consumer   = kafka.consumer({ groupId: GROUP_ID });
  dlqProducer = kafka.producer();

  try {
    await consumer.connect();
    await dlqProducer.connect();
    for (const topic of TOPICS) {
      await consumer.subscribe({ topic, fromBeginning: false });
    }
    await consumer.run({ eachMessage: handleMessage });
    console.log('[notification-consumer] Running, subscribed to:', TOPICS);
  } catch (err) {
    if (kafkaRequired) throw err;
    console.warn('[notification-consumer] Could not start:', err.message);
    consumer = null;
  }
}

async function handleMessage({ topic, message }) {
  let event;
  try {
    event = JSON.parse(message.value.toString());
  } catch {
    console.error('[notification-consumer] Invalid JSON in message');
    return;
  }

  const payload = event.payload || {};

  for (let attempt = 1; attempt <= MAX_RETRIES; attempt++) {
    try {
      if (topic === 'generapay.payments.created') {
        // Auto-notify user of payment creation
        await notificationService.sendNotification({
          userId:           payload.userId,
          notificationType: 'PAYMENT_CREATED',
          channel:          'EMAIL',
          recipient:        payload.userId, // resolved by user-service in real impl
          subject:          'Payment received',
          message:          `Your payment of ${payload.currency} ${payload.amount} has been received.`,
          metadata:         { paymentId: payload.paymentId },
          idempotencyKey:   `payment-created-${payload.paymentId}`,
        });
      } else if (topic === 'generapay.notifications.requested') {
        await notificationService.sendNotification({
          userId:           payload.userId,
          notificationType: payload.notificationType,
          channel:          payload.channel,
          recipient:        payload.recipient,
          subject:          payload.subject,
          message:          payload.message,
          metadata:         payload.metadata,
          idempotencyKey:   payload.idempotencyKey || event.eventId,
        });
      }
      return; // success
    } catch (err) {
      if (attempt === MAX_RETRIES) {
        console.error(`[notification-consumer] Max retries exceeded for ${event.eventId}:`, err.message);
        await sendToDLQ(event, err.message);
      } else {
        console.warn(`[notification-consumer] Retry ${attempt}/${MAX_RETRIES} for ${event.eventId}`);
        await sleep(300 * attempt);
      }
    }
  }
}

async function sendToDLQ(event, reason) {
  if (!dlqProducer) return;
  try {
    await dlqProducer.send({
      topic: DLQ_TOPIC,
      messages: [{ value: JSON.stringify({ originalEvent: event, failureReason: reason, timestamp: new Date().toISOString() }) }],
    });
  } catch (e) {
    console.error('[notification-consumer] DLQ send failed:', e.message);
  }
}

async function disconnectConsumer() {
  if (consumer) await consumer.disconnect();
  if (dlqProducer) await dlqProducer.disconnect();
}

function sleep(ms) { return new Promise(r => setTimeout(r, ms)); }

module.exports = { initConsumer, disconnectConsumer };
