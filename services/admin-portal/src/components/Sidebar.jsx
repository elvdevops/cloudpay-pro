import {
  BarChart3,
  CreditCard,
  FileText,
  LayoutDashboard,
  ShieldAlert,
  Users,
  WalletCards,
  Settings,
  Activity,
  Bell,
  X
} from "lucide-react";

import {
  NavLink
} from "react-router-dom";

const navigation = [
  {
    label: "Dashboard",
    path: "/",
    icon: LayoutDashboard
  },
  {
    label: "Users",
    path: "/users",
    icon: Users
  },
  {
    label: "Payments",
    path: "/payments",
    icon: CreditCard
  },
  {
    label: "Transactions",
    path: "/transactions",
    icon: WalletCards
  },
  {
    label: "Fraud",
    path: "/fraud",
    icon: ShieldAlert
  },
  {
    label: "Disputes",
    path: "/disputes",
    icon: FileText
  },
  {
    label: "Reports",
    path: "/reports",
    icon: BarChart3
  },
  {
    label: "Audit Logs",
    path: "/audit-logs",
    icon: Activity
  },
  {
    label: "Notifications",
    path: "/notifications",
    icon: Bell
  },
  {
    label: "System Health",
    path: "/system-health",
    icon: Activity
  },
  {
    label: "Settings",
    path: "/settings",
    icon: Settings
  }
];

export default function Sidebar({
  open,
  onClose
}) {
  return (
    <aside
      className={`admin-sidebar ${
        open ? "sidebar-open" : ""
      }`}
    >

      <div className="sidebar-header">

        <div className="sidebar-logo">
          CP
        </div>

        <div>
          <strong>
            CloudPay Pro
          </strong>

          <span>
            Administration
          </span>
        </div>

        <button
          type="button"
          className="sidebar-close"
          onClick={onClose}
          aria-label="Close navigation"
        >
          <X size={20} />
        </button>

      </div>

      <nav className="sidebar-navigation">

        {navigation.map(
          ({
            label,
            path,
            icon: Icon
          }) => (
            <NavLink
              key={path}
              to={path}
              onClick={onClose}
              className={({ isActive }) =>
                isActive
                  ? "nav-link active"
                  : "nav-link"
              }
            >
              <Icon size={19} />

              <span>
                {label}
              </span>
            </NavLink>
          )
        )}

      </nav>

    </aside>
  );
}
