'use strict';

const { Kafka } = require('kafkajs');

const TOPIC_TRANSACTIONS_CREATED = 'generapay.transactions.created';

let producer = null;
let kafkaReady = false;

async function initProducer() {
  const kafkaRequired = process.env.KAFKA_REQUIRED === 'true';
  const brokers = (process.env.KAFKA_BROKERS || '').split(',').filter(Boolean);
  if (!brokers.length) {
    if (kafkaRequired) throw new Error('KAFKA_BROKERS is required but not set');
    console.warn('[transaction-producer] KAFKA_BROKERS not set — Kafka disabled');
    return;
  }
  const kafka = new Kafka({ clientId: 'transaction-service', brokers, retry: { retries: 5, initialRetryTime: 300 } });
  producer = kafka.producer();
  try {
    await producer.connect();
    kafkaReady = true;
    console.log('[transaction-producer] Connected to Kafka');
  } catch (err) {
    if (kafkaRequired) throw err;
    console.warn('[transaction-producer] Could not connect to Kafka:', err.message);
    producer = null;
  }
}

async function publishTransactionCreated(transaction) {
  if (!kafkaReady || !producer) return;
  const event = {
    eventId:   require('crypto').randomUUID(),
    eventType: 'transaction.created',
    version:   '1.0',
    timestamp: new Date().toISOString(),
    payload: {
      transactionId:        transaction.id,
      transactionReference: transaction.transaction_reference,
      paymentId:            transaction.payment_id,
      userId:               transaction.user_id,
      transactionType:      transaction.transaction_type,
      amount:               String(transaction.amount),
      currency:             transaction.currency,
      status:               transaction.status,
    },
  };
  await producer.send({
    topic: TOPIC_TRANSACTIONS_CREATED,
    messages: [{ key: transaction.id, value: JSON.stringify(event) }],
  });
}

async function disconnectProducer() {
  if (producer) { await producer.disconnect(); kafkaReady = false; }
}

module.exports = { initProducer, publishTransactionCreated, disconnectProducer };
