const request =
  require("supertest");

const jwt =
  require("jsonwebtoken");

const app =
  require("../src/app");

const {
  jwtSecret
} = require(
  "../src/config/env"
);


function createToken() {
  return jwt.sign(
    {
      sub:
        "11111111-1111-1111-1111-111111111111",

      role:
        "USER"
    },
    jwtSecret,
    {
      expiresIn:
        "1h"
    }
  );
}


describe(
  "Fraud Detection Service",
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
                "fraud-detection"
            });
          }
        );

      }
    );


    describe(
      "Protected endpoints",
      () => {

        test(
          "should reject unauthenticated requests",
          async () => {

            const response =
              await request(app)
                .post(
                  "/api/v1/fraud/assess"
                )
                .send({
                  transactionId:
                    "22222222-2222-2222-2222-222222222222",

                  userId:
                    "11111111-1111-1111-1111-111111111111",

                  amount:
                    10000,

                  currency:
                    "NGN"
                });

            expect(
              response.statusCode
            ).toBe(401);
          }
        );

      }
    );


    describe(
      "Risk calculation",
      () => {

        test(
          "should classify a normal transaction as low risk",
          async () => {

            const {
              calculateRisk
            } = require(
              "../src/services/fraud.service"
            );

            const repository =
              require(
                "../src/repositories/fraud.repository"
              );

            jest
              .spyOn(
                repository,
                "countRecentUserTransactions"
              )
              .mockResolvedValue(1);

            const result =
              await calculateRisk({
                userId:
                  "11111111-1111-1111-1111-111111111111",

                amount:
                  10000,

                currency:
                  "NGN",

                isNewDevice:
                  false,

                previousFraud:
                  false,

                ipReputation:
                  "GOOD",

                velocity:
                  "NORMAL"
              });

            expect(
              result.riskScore
            ).toBe(0);

            expect(
              result.riskLevel
            ).toBe("LOW");

            expect(
              result.decision
            ).toBe("ALLOW");

            repository
              .countRecentUserTransactions
              .mockRestore();
          }
        );


        test(
          "should increase risk for a large transaction",
          async () => {

            const {
              calculateRisk
            } = require(
              "../src/services/fraud.service"
            );

            const repository =
              require(
                "../src/repositories/fraud.repository"
              );

            jest
              .spyOn(
                repository,
                "countRecentUserTransactions"
              )
              .mockResolvedValue(1);

            const result =
              await calculateRisk({
                userId:
                  "11111111-1111-1111-1111-111111111111",

                amount:
                  2000000,

                currency:
                  "NGN",

                isNewDevice:
                  false,

                previousFraud:
                  false,

                ipReputation:
                  "GOOD",

                velocity:
                  "NORMAL"
              });

            expect(
              result.riskScore
            ).toBeGreaterThan(0);

            expect(
              result.riskFactors.length
            ).toBeGreaterThan(0);

            repository
              .countRecentUserTransactions
              .mockRestore();
          }
        );

      }
    );

  }
);
