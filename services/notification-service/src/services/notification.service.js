const {
  v4: uuidv4
} = require("uuid");

const repository =
  require(
    "../repositories/notification.repository"
  );

const {
  emailProvider,
  smsProvider,
  pushProvider
} = require("../config/env");


const ALLOWED_CHANNELS = [
  "EMAIL",
  "SMS",
  "PUSH"
];


const ALLOWED_STATUSES = [
  "PENDING",
  "SENT",
  "FAILED"
];


function createError(
  message,
  statusCode
) {
  const error =
    new Error(message);

  error.statusCode =
    statusCode;

  return error;
}


function getProvider(
  channel
) {
  switch (channel) {
    case "EMAIL":
      return emailProvider;

    case "SMS":
      return smsProvider;

    case "PUSH":
      return pushProvider;

    default:
      return "console";
  }
}


async function deliverNotification({
  channel,
  recipient,
  subject,
  message
}) {
  const provider =
    getProvider(channel);

  /*
   * Development provider.
   *
   * Later this abstraction can be
   * replaced with:
   *
   * EMAIL -> Amazon SES
   * SMS   -> Twilio
   * PUSH  -> Firebase
   */

  if (
    provider === "console"
  ) {
    console.log(
      "\n================================="
    );

    console.log(
      `NOTIFICATION [${channel}]`
    );

    console.log(
      `Recipient: ${recipient}`
    );

    if (subject) {
      console.log(
        `Subject: ${subject}`
      );
    }

    console.log(
      `Message: ${message}`
    );

    console.log(
      "=================================\n"
    );

    return {
      provider: "console",
      providerMessageId:
        `console-${uuidv4()}`
    };
  }

  throw createError(
    `Notification provider '${provider}' is not implemented`,
    500
  );
}


async function sendNotification({
  userId,
  notificationType,
  channel,
  recipient,
  subject,
  message,
  metadata,
  idempotencyKey
}) {
  if (
    !notificationType
  ) {
    throw createError(
      "notificationType is required",
      400
    );
  }

  if (
    !ALLOWED_CHANNELS
      .includes(channel)
  ) {
    throw createError(
      "Invalid notification channel",
      400
    );
  }

  if (
    !recipient
  ) {
    throw createError(
      "Notification recipient is required",
      400
    );
  }

  if (
    !message
  ) {
    throw createError(
      "Notification message is required",
      400
    );
  }

  const existing =
    await repository
      .findByIdempotencyKey(
        userId,
        idempotencyKey
      );

  if (existing) {
    return {
      notification: existing,
      duplicate: true
    };
  }

  const notification =
    await repository
      .createNotification({
        userId,
        notificationType,
        channel,
        recipient,
        subject,
        message,
        metadata,
        idempotencyKey
      });

  try {
    const delivery =
      await deliverNotification({
        channel,
        recipient,
        subject,
        message
      });

    const sent =
      await repository
        .markAsSent(
          notification.id,
          delivery.provider,
          delivery.providerMessageId
        );

    return {
      notification: sent,
      duplicate: false
    };
  } catch (error) {
    await repository
      .markAsFailed(
        notification.id,
        error.message
      );

    throw error;
  }
}


async function getNotification(
  notificationId
) {
  const notification =
    await repository
      .findById(
        notificationId
      );

  if (!notification) {
    throw createError(
      "Notification not found",
      404
    );
  }

  return notification;
}


async function getUserNotifications(
  userId,
  limit
) {
  const parsedLimit =
    Math.min(
      Number(limit) || 50,
      100
    );

  return repository
    .listUserNotifications(
      userId,
      parsedLimit
    );
}


module.exports = {
  sendNotification,
  getNotification,
  getUserNotifications
};
