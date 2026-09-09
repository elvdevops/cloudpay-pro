import {
  createContext,
  useContext,
  useState
} from "react";


const AuthContext =
  createContext(null);


export function AuthProvider({
  children
}) {
  const [user, setUser] =
    useState(() => {
      const stored =
        localStorage.getItem(
          "cloudpay_user"
        );

      return stored
        ? JSON.parse(stored)
        : null;
    });


  function login(userData) {
    localStorage.setItem(
      "cloudpay_user",
      JSON.stringify(userData)
    );

    setUser(userData);
  }


  function logout() {
    localStorage.removeItem(
      "cloudpay_user"
    );

    localStorage.removeItem(
      "cloudpay_token"
    );

    setUser(null);
  }


  return (
    <AuthContext.Provider
      value={{
        user,
        login,
        logout,
        isAuthenticated:
          Boolean(user)
      }}
    >
      {children}
    </AuthContext.Provider>
  );
}


export function useAuth() {
  return useContext(
    AuthContext
  );
}
