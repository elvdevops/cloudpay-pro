import {
  USER_ROLES
} from "./constants";

export const ROLE_PERMISSIONS = {
  [USER_ROLES.SUPER_ADMIN]: [
    "*"
  ],

  [USER_ROLES.ADMIN]: [
    "dashboard",
    "users",
    "payments",
    "transactions",
    "reports",
    "notifications"
  ],

  [USER_ROLES.OPERATIONS]: [
    "dashboard",
    "payments",
    "transactions",
    "disputes"
  ],

  [USER_ROLES.SUPPORT]: [
    "dashboard",
    "users",
    "transactions"
  ],

  [USER_ROLES.COMPLIANCE]: [
    "dashboard",
    "fraud",
    "audit",
    "reports"
  ]
};

export function hasPermission(
  role,
  permission
) {
  const permissions =
    ROLE_PERMISSIONS[role] || [];

  return (
    permissions.includes("*") ||
    permissions.includes(permission)
  );
}
