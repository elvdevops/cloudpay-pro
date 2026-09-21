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
          "generapay_user"
        );

      return stored
        ? JSON.parse(stored)
        : null;
    });


  function login(userData) {
    localStorage.setItem(
      "generapay_user",
      JSON.stringify(userData)
    );

    setUser(userData);
  }


  function logout() {
    localStorage.removeItem(
      "generapay_user"
    );

    localStorage.removeItem(
      "generapay_token"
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
