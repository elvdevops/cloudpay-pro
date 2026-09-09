const userService =
  require("../services/user.service");

async function getProfile(
  req,
  res,
  next
) {
  try {
    const user =
      await userService.getUserProfile(
        req.user.sub
      );

    return res.status(200).json({
      user
    });
  } catch (error) {
    next(error);
  }
}

async function updateProfile(
  req,
  res,
  next
) {
  try {
    const user =
      await userService.updateUserProfile(
        req.user.sub,
        req.body
      );

    return res.status(200).json({
      message:
        "Profile updated successfully",
      user
    });
  } catch (error) {
    next(error);
  }
}

async function updateKycStatus(
  req,
  res,
  next
) {
  try {
    const { kycStatus } = req.body;

    if (!kycStatus) {
      return res.status(400).json({
        error:
          "kycStatus is required"
      });
    }

    const result =
      await userService.updateKycStatus(
        req.user.sub,
        kycStatus
      );

    return res.status(200).json({
      message:
        "KYC status updated successfully",
      user: result
    });
  } catch (error) {
    next(error);
  }
}

module.exports = {
  getProfile,
  updateProfile,
  updateKycStatus
};
