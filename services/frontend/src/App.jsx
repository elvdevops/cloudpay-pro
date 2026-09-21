import {
  Routes,
  Route
} from "react-router-dom";

import {
  AuthProvider
} from "./context/AuthContext";

import MainLayout
  from "./layouts/MainLayout";

import ProtectedRoute from "./components/ProtectedRoute";

import Home
  from "./pages/Home";

import Login
  from "./pages/Login";

import Dashboard
  from "./pages/Dashboard";

import Payments
  from "./pages/Payments";

import Transactions
  from "./pages/Transactions";

import About
  from "./pages/About";

import CEO
  from "./pages/CEO";

import NotFound
  from "./pages/NotFound";


export default function App() {
  return (
    <AuthProvider>

      <Routes>

        <Route
          path="/"
          element={
            <MainLayout />
          }
        >

          <Route
            index
            element={<Home />}
          />

          <Route
            path="about"
            element={<About />}
          />

          <Route
            path="ceo"
            element={<CEO />}
          />

          <Route element={<ProtectedRoute />}>
            <Route
              path="dashboard"
              element={<Dashboard />}
            />

            <Route
              path="payments"
              element={<Payments />}
            />

            <Route
              path="transactions"
              element={<Transactions />}
            />
          </Route>

        </Route>


        <Route
          path="/login"
          element={<Login />}
        />


        <Route
          path="*"
          element={<NotFound />}
        />

      </Routes>

    </AuthProvider>
  );
}