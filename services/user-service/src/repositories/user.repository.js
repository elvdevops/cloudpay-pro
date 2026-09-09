const pool = require("../config/database");

async function findUserById(userId) {
  const query = `
    SELECT
      id,
      email,
      first_name,
      last_name,
      phone_number,
      date_of_birth,
      address,
      city,
      state,
      country,
      kyc_status,
      account_status,
      created_at,
      updated_at
    FROM users
    WHERE id = $1
    LIMIT 1
  `;

  const result = await pool.query(
    query,
    [userId]
  );

  return result.rows[0] || null;
}

async function updateUserProfile(userId, data) {
  const {
    firstName,
    lastName,
    phoneNumber,
    dateOfBirth,
    address,
    city,
    state,
    country
  } = data;

  const query = `
    UPDATE users
    SET
      first_name = COALESCE($1, first_name),
      last_name = COALESCE($2, last_name),
      phone_number = COALESCE($3, phone_number),
      date_of_birth = COALESCE($4, date_of_birth),
      address = COALESCE($5, address),
      city = COALESCE($6, city),
      state = COALESCE($7, state),
      country = COALESCE($8, country),
      updated_at = NOW()
    WHERE id = $9
    RETURNING
      id,
      email,
      first_name,
      last_name,
      phone_number,
      date_of_birth,
      address,
      city,
      state,
      country,
      kyc_status,
      account_status,
      created_at,
      updated_at
  `;

  const result = await pool.query(query, [
    firstName,
    lastName,
    phoneNumber,
    dateOfBirth,
    address,
    city,
    state,
    country,
    userId
  ]);

  return result.rows[0] || null;
}

async function updateKycStatus(
  userId,
  kycStatus
) {
  const query = `
    UPDATE users
    SET
      kyc_status = $1,
      updated_at = NOW()
    WHERE id = $2
    RETURNING
      id,
      email,
      kyc_status,
      account_status,
      updated_at
  `;

  const result = await pool.query(
    query,
    [kycStatus, userId]
  );

  return result.rows[0] || null;
}

module.exports = {
  findUserById,
  updateUserProfile,
  updateKycStatus
};
