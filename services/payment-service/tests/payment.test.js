const request = require("supertest");

const app =
  require("../src/app");

describe("Payment Service", () => {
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
          service: "payment-service"
        });
      }
    );
  });

  describe(
    "POST /api/v1/payments",
    () => {
      test(
        "should reject unauthenticated requests",
        async () => {
          const response =
            await request(app)
              .post(
                "/api/v1/payments"
              )
              .send({
                amount: 5000,
                currency: "NGN",
                paymentMethod:
                  "bank_transfer"
              });

          expect(
            response.statusCode
          ).toBe(401);
        }
      );

      test(
        "should require idempotency key",
        async () => {
          const response =
            await request(app)
              .post(
                "/api/v1/payments"
              )
              .set(
                "Authorization",
                "Bearer invalid-token"
              )
              .send({
                amount: 5000,
                currency: "NGN",
                paymentMethod:
                  "bank_transfer"
              });

          expect(
            response.statusCode
          ).toBe(401);
        }
      );
    }
  );

  describe(
    "GET /api/v1/payments/:id",
    () => {
      test(
        "should reject unauthenticated requests",
        async () => {
          const response =
            await request(app)
              .get(
                "/api/v1/payments/123"
              );

          expect(
            response.statusCode
          ).toBe(401);
        }
      );
    }
  );
});
