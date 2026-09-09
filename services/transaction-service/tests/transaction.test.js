const request = require("supertest");

const app =
  require("../src/app");

describe("Transaction Service", () => {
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
          service: "transaction-service"
        });
      }
    );
  });

  describe(
    "POST /api/v1/transactions",
    () => {
      test(
        "should reject unauthenticated requests",
        async () => {
          const response =
            await request(app)
              .post(
                "/api/v1/transactions"
              )
              .send({
                transactionType:
                  "TRANSFER",
                amount: 5000,
                currency: "NGN"
              });

          expect(
            response.statusCode
          ).toBe(401);
        }
      );

      test(
        "should reject invalid JWT",
        async () => {
          const response =
            await request(app)
              .post(
                "/api/v1/transactions"
              )
              .set(
                "Authorization",
                "Bearer invalid-token"
              )
              .set(
                "Idempotency-Key",
                "transaction-test-001"
              )
              .send({
                transactionType:
                  "TRANSFER",
                amount: 5000,
                currency: "NGN"
              });

          expect(
            response.statusCode
          ).toBe(401);
        }
      );
    }
  );

  describe(
    "GET /api/v1/transactions/:id",
    () => {
      test(
        "should reject unauthenticated requests",
        async () => {
          const response =
            await request(app)
              .get(
                "/api/v1/transactions/123"
              );

          expect(
            response.statusCode
          ).toBe(401);
        }
      );
    }
  );
});
