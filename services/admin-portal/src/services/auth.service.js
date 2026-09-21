import api from "./api";

const TOKEN_KEY = "generapay_admin_token";
const ADMIN_KEY = "generapay_admin";

const authService = {
  async login(credentials) {
    const { email, password } = credentials;

    if (!email || !password) {
      throw new Error("Email and password are required.");
    }

    /*
     * Development authentication.
     *
     * This will eventually call:
     *
     * POST /auth/login
     *
     * through the GeneraPay API Gateway.
     */

    const admin = {
      id: "admin-local",
      name: email,
      email,
      role: "admin",
      permissions: [
        "dashboard:view",
        "users:view",
        "users:manage",
        "payments:view",
        "transactions:view",
        "fraud:view",
        "disputes:view",
        "reports:view",
        "audit:view",
        "notifications:view",
        "system:view",
        "settings:view",
      ],
    };

    const token = "cloudpay-development-token";

    localStorage.setItem(TOKEN_KEY, token);
    localStorage.setItem(ADMIN_KEY, JSON.stringify(admin));

    return {
      admin,
      token,
    };
  },

  async logout() {
    localStorage.removeItem(TOKEN_KEY);
    localStorage.removeItem(ADMIN_KEY);

    return true;
  },

  getToken() {
    return localStorage.getItem(TOKEN_KEY);
  },

  getCurrentAdmin() {
    const admin = localStorage.getItem(ADMIN_KEY);

    if (!admin) {
      return null;
    }

    try {
      return JSON.parse(admin);
    } catch {
      localStorage.removeItem(ADMIN_KEY);
      return null;
    }
  },

  isAuthenticated() {
    return Boolean(
      localStorage.getItem(TOKEN_KEY) &&
      localStorage.getItem(ADMIN_KEY)
    );
  },

  async getProfile() {
    const response = await api.get("/auth/profile");

    return response.data;
  },
};

export default authService;