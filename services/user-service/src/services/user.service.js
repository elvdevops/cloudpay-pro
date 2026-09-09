const userRepository =
  require("../repositories/user.repository");

const ALLOWED_KYC_STATUSES = [
  "pending",
  "verified",
  "rejected"
];

async function getUserProfile(userId) {
  const user =
    await userRepository.findUserById(userId);

  if (!user) {
    const error = new Error(
      "User profile not found"
    );

    error.statusCode = 404;

    throw error;
  }

  return user;
}

async function updateUserProfile(
  userId,
  data
) {
  const user =
    await userRepository.updateUserProfile(
      userId,
      data
    );

  if (!user) {
    const error = new Error(
      "User profile not found"
    );

    error.statusCode = 404;

    throw error;
  }

  return user;
}

async function updateKycStatus(
  userId,
  kycStatus
) {
  if (
    !ALLOWED_KYC_STATUSES.includes(
      kycStatus
    )
  ) {
    const error = new Error(
      "Invalid KYC status"
    );

    error.statusCode = 400;

    throw error;
  }

  const user =
    await userRepository.updateKycStatus(
      userId,
      kycStatus
    );

  if (!user) {
    const error = new Error(
      "User profile not found"
    );

    error.statusCode = 404;

    throw error;
  }

  return user;
}

module.exports = {
  getUserProfile,
  updateUserProfile,
  updateKycStatus
};
