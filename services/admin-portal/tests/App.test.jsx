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
  "GeneraPay Admin Portal",
  () => {

    test(
      "renders GeneraPay Admin",
      () => {

        render(
          <MemoryRouter>
            <App />
          </MemoryRouter>
        );

        expect(
          screen.getByText(
            /GeneraPay Admin/i
          )
        ).toBeInTheDocument();

      }
    );

  }
);
