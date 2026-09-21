import {
  NavLink
} from "react-router-dom";

import {
  LayoutDashboard,
  CreditCard,
  ArrowLeftRight,
  Building2,
  UserRound,
  Info,
  X
} from "lucide-react";


const links = [
  {
    path: "/dashboard",
    label: "Dashboard",
    icon: LayoutDashboard
  },
  {
    path: "/payments",
    label: "Payments",
    icon: CreditCard
  },
  {
    path: "/transactions",
    label: "Transactions",
    icon: ArrowLeftRight
  }
];


export default function Sidebar({
  open,
  onClose
}) {
  return (
    <aside
      className={
        `sidebar ${open ? "sidebar-open" : ""}`
      }
    >

      <button
        className="sidebar-close"
        onClick={onClose}
      >
        <X size={22} />
      </button>


      <nav className="sidebar-nav">

        <div className="sidebar-section">
          <span>
            PLATFORM
          </span>
        </div>


        {links.map(link => {
          const Icon = link.icon;

          return (
            <NavLink
              key={link.path}
              to={link.path}
              className={({ isActive }) =>
                `sidebar-link ${
                  isActive
                    ? "active"
                    : ""
                }`
              }
              onClick={onClose}
            >
              <Icon size={20} />

              <span>
                {link.label}
              </span>
            </NavLink>
          );
        })}


        <div className="sidebar-section">
          <span>
            COMPANY
          </span>
        </div>


        <NavLink
          to="/about"
          className="sidebar-link"
          onClick={onClose}
        >
          <Building2 size={20} />
          <span>About Company</span>
        </NavLink>


        <NavLink
          to="/ceo"
          className="sidebar-link"
          onClick={onClose}
        >
          <UserRound size={20} />
          <span>Meet the CEO</span>
        </NavLink>


        <NavLink
          to="/"
          className="sidebar-link"
          onClick={onClose}
        >
          <Info size={20} />
          <span>About GeneraPay</span>
        </NavLink>

      </nav>
    </aside>
  );
}
