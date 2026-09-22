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
    // Whitelist and validate known profile fields
    const { firstName, lastName, phoneNumber, dateOfBirth, address } = req.body;

    const MAX = 100; // max string length for simple fields
    if (firstName    !== undefined && (typeof firstName    !== 'string' || firstName.length    > MAX)) return res.status(400).json({ error: 'Invalid firstName' });
    if (lastName     !== undefined && (typeof lastName     !== 'string' || lastName.length     > MAX)) return res.status(400).json({ error: 'Invalid lastName' });
    if (phoneNumber  !== undefined && (typeof phoneNumber  !== 'string' || phoneNumber.length  > 20))  return res.status(400).json({ error: 'Invalid phoneNumber' });
    if (dateOfBirth  !== undefined && (typeof dateOfBirth  !== 'string' || dateOfBirth.length  > 10))  return res.status(400).json({ error: 'Invalid dateOfBirth' });
    if (address      !== undefined && (typeof address      !== 'string' || address.length      > 500)) return res.status(400).json({ error: 'Invalid address' });

    const user = await userService.updateUserProfile(req.user.sub, {
      firstName,
      lastName,
      phoneNumber,
      dateOfBirth,
      address,
    });

    return res.status(200).json({
      message: 'Profile updated successfully',
      user,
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
