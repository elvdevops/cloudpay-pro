'use strict';

const { Kafka } = require('kafkajs');

const TOPIC_PAYMENTS_CREATED       = 'generapay.payments.created';
const TOPIC_PAYMENTS_STATUS_CHANGED = 'generapay.payments.status_changed';

let producer = null;
let kafkaReady = false;

async function initProducer() {
  const kafkaRequired = process.env.KAFKA_REQUIRED === 'true';
  const brokers = (process.env.KAFKA_BROKERS || '').split(',').filter(Boolean);

  if (!brokers.length) {
    if (kafkaRequired) throw new Error('KAFKA_BROKERS is required but not set');
    console.warn('[payment-producer] KAFKA_BROKERS not set — Kafka disabled');
    return;
  }

  const kafka = new Kafka({
    clientId: 'payment-service',
    brokers,
    retry: { retries: 5, initialRetryTime: 300 },
  });

  producer = kafka.producer();

  try {
    await producer.connect();
    kafkaReady = true;
    console.log('[payment-producer] Connected to Kafka');
  } catch (err) {
    if (kafkaRequired) throw err;
    console.warn('[payment-producer] Could not connect to Kafka — running without messaging:', err.message);
    producer = null;
  }
}

async function publishPaymentCreated(payment) {
  if (!kafkaReady || !producer) return;
  const event = {
    eventId:   require('crypto').randomUUID(),
    eventType: 'payment.created',
    version:   '1.0',
    timestamp: new Date().toISOString(),
    payload: {
      paymentId:        payment.id,
      paymentReference: payment.payment_reference,
      userId:           payment.user_id,
      amount:           String(payment.amount),
      currency:         payment.currency,
      paymentMethod:    payment.payment_method,
      status:           payment.status,
    },
  };
  await producer.send({
    topic: TOPIC_PAYMENTS_CREATED,
    messages: [{ key: payment.id, value: JSON.stringify(event) }],
  });
}

async function publishPaymentStatusChanged(payment) {
  if (!kafkaReady || !producer) return;
  const event = {
    eventId:   require('crypto').randomUUID(),
    eventType: 'payment.status_changed',
    version:   '1.0',
    timestamp: new Date().toISOString(),
    payload: {
      paymentId:  payment.id,
      userId:     payment.user_id,
      status:     payment.status,
    },
  };
  await producer.send({
    topic: TOPIC_PAYMENTS_STATUS_CHANGED,
    messages: [{ key: payment.id, value: JSON.stringify(event) }],
  });
}

async function disconnectProducer() {
  if (producer) {
    await producer.disconnect();
    kafkaReady = false;
  }
}

module.exports = { initProducer, publishPaymentCreated, publishPaymentStatusChanged, disconnectProducer };
