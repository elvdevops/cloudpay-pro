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
  "Audit Service",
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
                "audit-service"
            });
          }
        );

      }
    );


    describe(
      "Authentication",
      () => {

        test(
          "should reject unauthenticated requests",
          async () => {

            const response =
              await request(app)
                .post(
                  "/api/v1/audit"
                )
                .send({
                  eventType:
                    "PAYMENT",

                  action:
                    "PAYMENT_CREATED",

                  service:
                    "payment-service"
                });

            expect(
              response.statusCode
            ).toBe(401);
          }
        );


        test(
          "should reject invalid tokens",
          async () => {

            const response =
              await request(app)
                .post(
                  "/api/v1/audit"
                )
                .set(
                  "Authorization",
                  "Bearer invalid-token"
                )
                .send({
                  eventType:
                    "PAYMENT",

                  action:
                    "PAYMENT_CREATED",

                  service:
                    "payment-service"
                });

            expect(
              response.statusCode
            ).toBe(401);
          }
        );

      }
    );


    describe(
      "Audit validation",
      () => {

        test(
          "should reject missing required fields",
          async () => {

            const token =
              createToken();

            const response =
              await request(app)
                .post(
                  "/api/v1/audit"
                )
                .set(
                  "Authorization",
                  `Bearer ${token}`
                )
                .send({
                  action:
                    "PAYMENT_CREATED"
                });

            expect(
              response.statusCode
            ).toBe(400);
          }
        );


        test(
          "should reject invalid event types",
          async () => {

            const token =
              createToken();

            const response =
              await request(app)
                .post(
                  "/api/v1/audit"
                )
                .set(
                  "Authorization",
                  `Bearer ${token}`
                )
                .send({
                  eventType:
                    "INVALID",

                  action:
                    "PAYMENT_CREATED",

                  service:
                    "payment-service"
                });

            expect(
              response.statusCode
            ).toBe(400);
          }
        );

      }
    );

  }
);
