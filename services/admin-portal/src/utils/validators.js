export function isValidEmail(
  email
) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/
    .test(email);
}

export function isRequired(
  value
) {
  return (
    value !== undefined &&
    value !== null &&
    String(value).trim().length > 0
  );
}

export function isStrongPassword(
  password
) {
  return (
    typeof password === "string" &&
    password.length >= 8 &&
    /[A-Z]/.test(password) &&
    /[a-z]/.test(password) &&
    /\d/.test(password)
  );
}
