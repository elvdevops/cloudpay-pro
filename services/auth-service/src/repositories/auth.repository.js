const pool = require("../config/database");

async function findUserByEmail(email) {
  const query = `
    SELECT
      id,
      email,
      password_hash,
      role,
      is_active,
      created_at
    FROM users
    WHERE email = $1
    LIMIT 1
  `;

  const result = await pool.query(query, [email]);

  return result.rows[0] || null;
}

async function findUserById(id) {
  const query = `
    SELECT
      id,
      email,
      role,
      is_active,
      created_at
    FROM users
    WHERE id = $1
    LIMIT 1
  `;

  const result = await pool.query(query, [id]);

  return result.rows[0] || null;
}

async function createUser({
  email,
  passwordHash,
  role = "customer"
}) {
  const query = `
    INSERT INTO users (
      email,
      password_hash,
      role,
      is_active
    )
    VALUES ($1, $2, $3, true)
    RETURNING
      id,
      email,
      role,
      is_active,
      created_at
  `;

  const result = await pool.query(query, [
    email,
    passwordHash,
    role
  ]);

  return result.rows[0];
}

module.exports = {
  findUserByEmail,
  findUserById,
  createUser
};
