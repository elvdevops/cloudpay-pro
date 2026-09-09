import {
  useEffect,
  useState
} from "react";


export default function useTheme() {
  const [theme, setTheme] =
    useState(() => {
      return (
        localStorage.getItem(
          "cloudpay_theme"
        ) || "light"
      );
    });


  useEffect(() => {
    document.documentElement
      .setAttribute(
        "data-theme",
        theme
      );

    localStorage.setItem(
      "cloudpay_theme",
      theme
    );
  }, [theme]);


  function toggleTheme() {
    setTheme(
      current =>
        current === "light"
          ? "dark"
          : "light"
    );
  }


  return {
    theme,
    toggleTheme
  };
}
