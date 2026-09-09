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
  "CloudPay Pro Admin Portal",
  () => {

    test(
      "renders CloudPay Pro Admin",
      () => {

        render(
          <MemoryRouter>
            <App />
          </MemoryRouter>
        );

        expect(
          screen.getByText(
            /CloudPay Pro Admin/i
          )
        ).toBeInTheDocument();

      }
    );

  }
);
