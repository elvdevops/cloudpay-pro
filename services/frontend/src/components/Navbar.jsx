import {
  Link
} from "react-router-dom";

import {
  Menu,
  Moon,
  Sun,
  LogOut
} from "lucide-react";

import useTheme from "../hooks/useTheme";
import { useAuth } from "../context/AuthContext";


export default function Navbar({
  onMenuClick
}) {
  const {
    theme,
    toggleTheme
  } = useTheme();

  const {
    user,
    logout
  } = useAuth();


  return (
    <header className="navbar">
      <div className="navbar-left">

        <button
          className="mobile-menu-button"
          onClick={onMenuClick}
          aria-label="Open menu"
        >
          <Menu size={22} />
        </button>


        <Link
          to="/"
          className="brand"
        >
          <span className="brand-mark">
            CP
          </span>

          <span>
            GeneraPay
            <strong> Pro</strong>
          </span>
        </Link>

      </div>


      <div className="navbar-actions">

        <button
          className="icon-button"
          onClick={toggleTheme}
          aria-label="Toggle theme"
        >
          {theme === "light" ? (
            <Moon size={20} />
          ) : (
            <Sun size={20} />
          )}
        </button>


        {user && (
          <>
            <div className="user-avatar">
              {user.name
                ?.charAt(0)
                .toUpperCase() || "U"}
            </div>

            <button
              className="icon-button"
              onClick={logout}
              aria-label="Logout"
            >
              <LogOut size={20} />
            </button>
          </>
        )}

      </div>
    </header>
  );
}
