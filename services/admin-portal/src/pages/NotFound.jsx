import { Link } from "react-router-dom";

export default function NotFound() {
  return <div className="page"><div className="card empty-state"><h1>404</h1><h2>Page not found</h2><p>The page you requested does not exist.</p><Link className="button button-primary" to="/">Return to dashboard</Link></div></div>;
}
