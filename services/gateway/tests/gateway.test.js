const request = require("supertest");

const app =
  require("../src/app");

describe("API Gateway", () => {
  describe("GET /health", () => {
    test(
      "should return healthy status",
      async () => {
        const response =
          await request(app)
            .get("/health");

        expect(
          response.statusCode
        ).toBe(200);

        expect(
          response.body
        ).toMatchObject({
          status: "healthy",
          service: "api-gateway"
        });
      }
    );
  });

  describe(
    "GET /api/v1/gateway/status",
    () => {
      test(
        "should return gateway status",
        async () => {
          const response =
            await request(app)
              .get(
                "/api/v1/gateway/status"
              );

          expect(
            response.statusCode
          ).toBe(200);

          expect(
            response.body.status
          ).toBe("operational");
        }
      );
    }
  );

  describe(
    "GET /api/v1/gateway/services",
    () => {
      test(
        "should reject unauthenticated requests",
        async () => {
          const response =
            await request(app)
              .get(
                "/api/v1/gateway/services"
              );

          expect(
            response.statusCode
          ).toBe(401);
        }
      );
    }
  );

  describe(
    "GET /api/v1/users/me",
    () => {
      test(
        "should reject requests without JWT",
        async () => {
          const response =
            await request(app)
              .get(
                "/api/v1/users/me"
              );

          expect(
            response.statusCode
          ).toBe(401);
        }
      );
    }
  );
});
