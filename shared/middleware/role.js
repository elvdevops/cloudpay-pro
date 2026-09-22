'use strict';

/**
 * Route guard middleware factory.
 *
 * Ensures that the authenticated user's role is in the allowed list.
 * Must be placed AFTER the authenticate middleware so that req.user is set.
 *
 * Usage:
 *   router.get('/admin/report', authenticate, requireRole('admin'), controller.getReport);
 *
 * @param {...string} roles  One or more allowed role values (e.g. 'admin', 'analyst').
 * @returns {import('express').RequestHandler}
 */
function requireRole(...roles) {
  const normalised = roles.map((r) => r.toLowerCase());
  return function roleGuard(req, res, next) {
    const userRole = req.user && req.user.role ? req.user.role.toLowerCase() : null;
    if (!userRole || !normalised.includes(userRole)) {
      return res.status(403).json({ error: 'Forbidden' });
    }
    next();
  };
}

module.exports = { requireRole };
