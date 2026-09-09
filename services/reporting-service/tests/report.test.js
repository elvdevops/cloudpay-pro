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
        "ADMIN"
    },
    jwtSecret,
    {
      expiresIn:
        "1h"
    }
  );
}


describe(
  "Reporting Service",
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
                "reporting-service"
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
                .get(
                  "/api/v1/reports/dashboard"
                )
                .query({
                  startDate:
                    "2026-08-01",

                  endDate:
                    "2026-08-23"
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
                .get(
                  "/api/v1/reports/dashboard"
                )
                .set(
                  "Authorization",
                  "Bearer invalid-token"
                );

            expect(
              response.statusCode
            ).toBe(401);
          }
        );

      }
    );


    describe(
      "Date validation",
      () => {

        test(
          "should reject missing dates",
          async () => {

            const token =
              createToken();

            const response =
              await request(app)
                .get(
                  "/api/v1/reports/dashboard"
                )
                .set(
                  "Authorization",
                  `Bearer ${token}`
                );

            expect(
              response.statusCode
            ).toBe(400);
          }
        );


        test(
          "should reject invalid date ranges",
          async () => {

            const token =
              createToken();

            const response =
              await request(app)
                .get(
                  "/api/v1/reports/dashboard"
                )
                .set(
                  "Authorization",
                  `Bearer ${token}`
                )
                .query({
                  startDate:
                    "2026-08-23",

                  endDate:
                    "2026-08-01"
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
