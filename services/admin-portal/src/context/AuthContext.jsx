import {
  createContext,
  useContext,
  useEffect,
  useState,
} from "react";

import authService from "../services/auth.service";

const AuthContext = createContext(null);

export function AuthProvider({ children }) {
  const [admin, setAdmin] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const currentAdmin =
      authService.getCurrentAdmin();

    setAdmin(currentAdmin);
    setLoading(false);
  }, []);

  const login = async (credentials) => {
    const result =
      await authService.login(credentials);

    setAdmin(result.admin);

    return result;
  };

  const logout = async () => {
    await authService.logout();

    setAdmin(null);
  };

  const value = {
    admin,
    loading,

    isAuthenticated:
      Boolean(admin) &&
      authService.isAuthenticated(),

    login,
    logout,
  };

  return (
    <AuthContext.Provider value={value}>
      {children}
    </AuthContext.Provider>
  );
}

export function useAuthContext() {
  const context = useContext(AuthContext);

  if (!context) {
    throw new Error(
      "useAuthContext must be used inside AuthProvider"
    );
  }

  return context;
}