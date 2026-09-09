const notificationService =
  require(
    "../services/notification.service"
  );


async function sendNotification(
  req,
  res,
  next
) {
  try {
    const {
      notificationType,
      channel,
      recipient,
      subject,
      message,
      metadata
    } = req.body;

    const result =
      await notificationService
        .sendNotification({
          userId:
            req.user.sub,

          notificationType,

          channel:
            channel?.toUpperCase(),

          recipient,

          subject,

          message,

          metadata,

          idempotencyKey:
            req.idempotencyKey
        });

    return res
      .status(
        result.duplicate
          ? 200
          : 201
      )
      .json({
        message:
          result.duplicate
            ? "Existing notification returned"
            : "Notification sent successfully",

        notification:
          result.notification
      });
  } catch (error) {
    next(error);
  }
}


async function getNotification(
  req,
  res,
  next
) {
  try {
    const notification =
      await notificationService
        .getNotification(
          req.params.id
        );

    return res.status(200).json({
      notification
    });
  } catch (error) {
    next(error);
  }
}


async function getUserNotifications(
  req,
  res,
  next
) {
  try {
    const notifications =
      await notificationService
        .getUserNotifications(
          req.user.sub,
          req.query.limit
        );

    return res.status(200).json({
      notifications
    });
  } catch (error) {
    next(error);
  }
}


module.exports = {
  sendNotification,
  getNotification,
  getUserNotifications
};
