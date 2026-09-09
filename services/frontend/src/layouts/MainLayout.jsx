import {
  useState
} from "react";

import {
  Outlet
} from "react-router-dom";

import Navbar from "../components/Navbar";
import Sidebar from "../components/Sidebar";
import Footer from "../components/Footer";


export default function MainLayout() {
  const [sidebarOpen, setSidebarOpen] =
    useState(false);


  return (
    <div className="app-container">

      <Navbar
        onMenuClick={() =>
          setSidebarOpen(true)
        }
      />


      <Sidebar
        open={sidebarOpen}
        onClose={() =>
          setSidebarOpen(false)
        }
      />


      <main className="main-content">

        <Outlet />

        <Footer />

      </main>

    </div>
  );
}
