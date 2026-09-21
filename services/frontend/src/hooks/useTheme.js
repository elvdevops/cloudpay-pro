import {
  useEffect,
  useState
} from "react";


export default function useTheme() {
  const [theme, setTheme] =
    useState(() => {
      return (
        localStorage.getItem(
          "generapay_theme"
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
      "generapay_theme",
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
