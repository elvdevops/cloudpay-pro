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
  "GeneraPay Pro Frontend",
  () => {

    test(
      "renders GeneraPay Pro",
      () => {

        render(
          <MemoryRouter>
            <App />
          </MemoryRouter>
        );

        expect(
          screen.getAllByText(
            /GeneraPay/
          ).length
        ).toBeGreaterThan(0);

      }
    );

  }
);
