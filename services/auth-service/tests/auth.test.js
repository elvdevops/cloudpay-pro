const request = require("supertest");

const app = require("../src/app");

describe("Auth Service", () => {
  describe("GET /health", () => {
    test("should return healthy status", async () => {
      const response = await request(app)
        .get("/health");

      expect(response.statusCode).toBe(200);

      expect(response.body).toMatchObject({
        status: "healthy",
        service: "auth-service"
      });
    });
  });

  describe("POST /api/v1/auth/register", () => {
    test("should reject missing credentials", async () => {
      const response = await request(app)
        .post("/api/v1/auth/register")
        .send({});

      expect(response.statusCode).toBe(400);

      expect(response.body.error).toBe(
        "Email and password are required"
      );
    });

    test("should reject short passwords", async () => {
      const response = await request(app)
        .post("/api/v1/auth/register")
        .send({
          email: "test@example.com",
          password: "123"
        });

      expect(response.statusCode).toBe(400);

      expect(response.body.error).toBe(
        "Password must be at least 8 characters"
      );
    });
  });

  describe("GET /api/v1/auth/me", () => {
    test("should reject unauthenticated requests", async () => {
      const response = await request(app)
        .get("/api/v1/auth/me");

      expect(response.statusCode).toBe(401);
    });
  });
});
