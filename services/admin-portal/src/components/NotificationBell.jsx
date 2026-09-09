import {
  Bell
} from "lucide-react";

export default function NotificationBell({
  count = 0
}) {
  return (
    <button
      type="button"
      className="notification-button"
      aria-label="Notifications"
    >
      <Bell size={19} />

      {count > 0 && (
        <span className="notification-count">
          {count > 99 ? "99+" : count}
        </span>
      )}
    </button>
  );
}
