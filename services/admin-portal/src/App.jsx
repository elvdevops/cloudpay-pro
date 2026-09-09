import {
  Navigate,
  Route,
  Routes
} from "react-router-dom";

import {
  AuthProvider
} from "./context/AuthContext";

import {
  ThemeProvider
} from "./context/ThemeContext";

import AdminLayout from "./layouts/AdminLayout";
import AuthLayout from "./layouts/AuthLayout";
import ProtectedRoute from "./components/ProtectedRoute";

import Login from "./pages/Login";
import Dashboard from "./pages/Dashboard";
import Users from "./pages/Users";
import UserDetails from "./pages/UserDetails";
import Payments from "./pages/Payments";
import Transactions from "./pages/Transactions";
import TransactionDetails from "./pages/TransactionDetails";
import Fraud from "./pages/Fraud";
import Disputes from "./pages/Disputes";
import Reports from "./pages/Reports";
import AuditLogs from "./pages/AuditLogs";
import Notifications from "./pages/Notifications";
import SystemHealth from "./pages/SystemHealth";
import Settings from "./pages/Settings";
import NotFound from "./pages/NotFound";

export default function App() {
  return (
    <AuthProvider>
      <ThemeProvider>
        <Routes>

          {/* Public authentication routes */}
          <Route element={<AuthLayout />}>
            <Route
              path="/login"
              element={<Login />}
            />
          </Route>

          {/* Protected admin routes */}
          <Route element={<ProtectedRoute />}>
            <Route element={<AdminLayout />}>

              <Route
                path="/"
                element={<Dashboard />}
              />

              <Route
                path="/users"
                element={<Users />}
              />

              <Route
                path="/users/:userId"
                element={<UserDetails />}
              />

              <Route
                path="/payments"
                element={<Payments />}
              />

              <Route
                path="/transactions"
                element={<Transactions />}
              />

              <Route
                path="/transactions/:transactionId"
                element={<TransactionDetails />}
              />

              <Route
                path="/fraud"
                element={<Fraud />}
              />

              <Route
                path="/disputes"
                element={<Disputes />}
              />

              <Route
                path="/reports"
                element={<Reports />}
              />

              <Route
                path="/audit-logs"
                element={<AuditLogs />}
              />

              <Route
                path="/notifications"
                element={<Notifications />}
              />

              <Route
                path="/system-health"
                element={<SystemHealth />}
              />

              <Route
                path="/settings"
                element={<Settings />}
              />

            </Route>
          </Route>

          {/* 404 route */}
          <Route
            path="/not-found"
            element={<NotFound />}
          />

          {/* Catch-all route */}
          <Route
            path="*"
            element={
              <Navigate
                to="/not-found"
                replace
              />
            }
          />

        </Routes>
      </ThemeProvider>
    </AuthProvider>
  );
}