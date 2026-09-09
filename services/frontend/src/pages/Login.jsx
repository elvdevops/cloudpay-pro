import {
  useState
} from "react";

import {
  Link,
  useNavigate
} from "react-router-dom";

import {
  LockKeyhole,
  Mail
} from "lucide-react";

import {
  useAuth
} from "../context/AuthContext";


export default function Login() {
  const navigate =
    useNavigate();

  const {
    login
  } = useAuth();


  const [email, setEmail] =
    useState("");

  const [password, setPassword] =
    useState("");


  function handleSubmit(event) {
    event.preventDefault();

    login({
      name: "CloudPay User",
      email
    });

    navigate("/dashboard");
  }


  return (
    <div className="auth-page">

      <div className="auth-card card">

        <div className="auth-header">

          <div className="brand-mark large">
            CP
          </div>

          <h1>
            Welcome back
          </h1>

          <p>
            Sign in to your CloudPay Pro account.
          </p>

        </div>


        <form
          onSubmit={handleSubmit}
          className="auth-form"
        >

          <label>
            Email address

            <div className="input-wrapper">

              <Mail size={18} />

              <input
                type="email"
                value={email}
                onChange={event =>
                  setEmail(
                    event.target.value
                  )
                }
                placeholder="you@example.com"
                required
              />

            </div>
          </label>


          <label>
            Password

            <div className="input-wrapper">

              <LockKeyhole size={18} />

              <input
                type="password"
                value={password}
                onChange={event =>
                  setPassword(
                    event.target.value
                  )
                }
                placeholder="••••••••"
                required
              />

            </div>
          </label>


          <button
            type="submit"
            className="btn btn-primary"
          >
            Sign In
          </button>

        </form>


        <p className="auth-footer">
          New to CloudPay Pro?
          <Link to="/about">
            Learn more
          </Link>
        </p>

      </div>

    </div>
  );
}
