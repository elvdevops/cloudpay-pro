const request =
  require("supertest");

const app =
  require("../src/app");


describe(
  "Notification Service",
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
                "notification-service"
            });
          }
        );

      }
    );


    describe(
      "Protected endpoints",
      () => {

        test(
          "should reject unauthenticated notification requests",
          async () => {

            const response =
              await request(app)
                .post(
                  "/api/v1/notifications"
                )
                .set(
                  "Idempotency-Key",
                  "notification-test-001"
                )
                .send({
                  notificationType:
                    "PAYMENT_SUCCESS",

                  channel:
                    "EMAIL",

                  recipient:
                    "user@example.com",

                  subject:
                    "Payment Successful",

                  message:
                    "Your payment was successful."
                });

            expect(
              response.statusCode
            ).toBe(401);
          }
        );


        test(
          "should reject unauthenticated notification history requests",
          async () => {

            const response =
              await request(app)
                .get(
                  "/api/v1/notifications"
                );

            expect(
              response.statusCode
            ).toBe(401);
          }
        );

      }
    );

  }
);
