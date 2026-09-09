const request = require("supertest");

const app =
  require("../src/app");

describe("User Service", () => {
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
          service: "user-service"
        });
      }
    );
  });

  describe(
    "GET /api/v1/users/me",
    () => {
      test(
        "should reject unauthenticated requests",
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

  describe(
    "PATCH /api/v1/users/me",
    () => {
      test(
        "should reject unauthenticated requests",
        async () => {
          const response =
            await request(app)
              .patch(
                "/api/v1/users/me"
              )
              .send({
                firstName: "John"
              });

          expect(
            response.statusCode
          ).toBe(401);
        }
      );
    }
  );
});
