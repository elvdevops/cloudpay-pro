import {
  Bell,
  Moon,
  Sun,
  Menu
} from "lucide-react";

import useAuth from "../hooks/useAuth";
import useTheme from "../hooks/useTheme";

import NotificationBell from "./NotificationBell";

export default function Navbar({
  onMenuClick
}) {
  const {
    admin,
    logout
  } = useAuth();

  const {
    theme,
    toggleTheme
  } = useTheme();

  return (
    <header className="admin-navbar">

      <button
        type="button"
        className="mobile-menu-button"
        onClick={onMenuClick}
        aria-label="Open navigation"
      >
        <Menu size={22} />
      </button>

      <div className="navbar-brand">
        CloudPay Pro
        <span>Admin</span>
      </div>

      <div className="navbar-actions">

        <NotificationBell />

        <button
          type="button"
          className="icon-button"
          onClick={toggleTheme}
          aria-label="Toggle theme"
        >
          {theme === "light" ? (
            <Moon size={19} />
          ) : (
            <Sun size={19} />
          )}
        </button>

        <div className="admin-profile">
          <div className="admin-avatar">
            {(admin?.name || "A")
              .charAt(0)
              .toUpperCase()}
          </div>

          <div className="admin-profile-info">
            <strong>
              {admin?.name || "Administrator"}
            </strong>

            <span>
              {admin?.role || "admin"}
            </span>
          </div>
        </div>

        <button
          type="button"
          className="logout-button"
          onClick={logout}
        >
          Logout
        </button>

      </div>

    </header>
  );
}
