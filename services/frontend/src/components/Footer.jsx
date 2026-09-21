import {
  Link
} from "react-router-dom";


export default function Footer() {
  return (
    <footer className="footer">

      <div>
        © 2026 GeneraPay.
        All rights reserved.
      </div>


      <div className="footer-links">

        <Link to="/about">
          Company
        </Link>

        <Link to="/ceo">
          Leadership
        </Link>

        <a href="#">
          Privacy
        </a>

        <a href="#">
          Terms
        </a>

      </div>

    </footer>
  );
}
