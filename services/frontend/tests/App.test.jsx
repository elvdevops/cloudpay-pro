import {
  describe,
  expect,
  test
} from "vitest";

import {
  render,
  screen
} from "@testing-library/react";

import {
  MemoryRouter
} from "react-router-dom";

import App from "../src/App";


describe(
  "CloudPay Pro Frontend",
  () => {

    test(
      "renders CloudPay Pro",
      () => {

        render(
          <MemoryRouter>
            <App />
          </MemoryRouter>
        );

        expect(
          screen.getAllByText(
            /CloudPay/
          ).length
        ).toBeGreaterThan(0);

      }
    );

  }
);
