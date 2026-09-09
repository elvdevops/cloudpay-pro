const request =
  require("supertest");

const app =
  require("../src/app");


describe(
  "Ledger Service",
  () => {

    describe(
      "GET /health",
      () => {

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
              status:
                "healthy",
              service:
                "ledger-service"
            });
          }
        );

      }
    );


    describe(
      "Protected endpoints",
      () => {

        test(
          "should reject unauthenticated account requests",
          async () => {

            const response =
              await request(app)
                .post(
                  "/api/v1/ledger/accounts"
                )
                .send({
                  accountNumber:
                    "ACC-10001",
                  accountName:
                    "Test Account",
                  accountType:
                    "ASSET",
                  currency:
                    "NGN"
                });

            expect(
              response.statusCode
            ).toBe(401);
          }
        );


        test(
          "should reject unauthenticated transaction requests",
          async () => {

            const response =
              await request(app)
                .post(
                  "/api/v1/ledger/transactions"
                )
                .set(
                  "Idempotency-Key",
                  "ledger-test-001"
                )
                .send({
                  transactionType:
                    "TRANSFER",
                  currency:
                    "NGN",
                  entries: []
                });

            expect(
              response.statusCode
            ).toBe(401);
          }
        );

      }
    );

  }
);
