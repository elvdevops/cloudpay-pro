'use strict';

const { Kafka } = require('kafkajs');

const TOPIC   = 'generapay.transactions.created';
const DLQ     = 'generapay.dlq.fraud';
const GROUP   = 'fraud-detection-group';

let consumer   = null;
let dlqProducer = null;

async function initConsumer() {
  const kafkaRequired = process.env.KAFKA_REQUIRED === 'true';
  const brokers = (process.env.KAFKA_BROKERS || '').split(',').filter(Boolean);
  if (!brokers.length) {
    if (kafkaRequired) throw new Error('KAFKA_BROKERS required');
    console.warn('[fraud-consumer] Kafka disabled');
    return;
  }

  const kafka = new Kafka({ clientId: 'fraud-detection', brokers, retry: { retries: 5 } });
  consumer    = kafka.consumer({ groupId: GROUP });
  dlqProducer = kafka.producer();

  try {
    await consumer.connect();
    await dlqProducer.connect();
    await consumer.subscribe({ topic: TOPIC, fromBeginning: false });
    await consumer.run({ eachMessage: handleMessage });
    console.log(`[fraud-consumer] Running, subscribed to: ${TOPIC}`);
  } catch (err) {
    if (kafkaRequired) throw err;
    console.warn('[fraud-consumer] Could not start:', err.message);
    consumer = null;
  }
}

async function handleMessage({ message }) {
  let event;
  try {
    event = JSON.parse(message.value.toString());
  } catch {
    console.error('[fraud-consumer] Invalid JSON');
    return;
  }

  const { payload } = event;
  try {
    // Dynamically require to avoid circular dependency issues at startup
    const fraudService = require('../services/fraud.service');
    await fraudService.assessTransaction({
      transactionId: payload.transactionId,
      userId:        payload.userId,
      amount:        parseFloat(payload.amount),
      currency:      payload.currency,
      transactionType: payload.transactionType,
    });
  } catch (err) {
    console.error(`[fraud-consumer] Assessment failed for ${payload.transactionId}:`, err.message);
    if (dlqProducer) {
      await dlqProducer.send({
        topic: DLQ,
        messages: [{ value: JSON.stringify({ originalEvent: event, failureReason: err.message, timestamp: new Date().toISOString() }) }],
      }).catch(e => console.error('[fraud-consumer] DLQ error:', e.message));
    }
  }
}

async function disconnectConsumer() {
  if (consumer)    await consumer.disconnect();
  if (dlqProducer) await dlqProducer.disconnect();
}

module.exports = { initConsumer, disconnectConsumer };
