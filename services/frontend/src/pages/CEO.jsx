import {
  Linkedin,
  Mail,
  ArrowRight
} from "lucide-react";


export default function CEO() {
  return (
    <div className="ceo-page fade-in">

      <section className="ceo-hero animated-background">

        <div className="content-width ceo-grid">

          <div className="ceo-photo-wrapper">

            <div className="ceo-photo-placeholder">
              <span>
                <img
                  src="/images/ceo.jpeg"
                  alt="CloudPay Pro CEO"
                  className="ceo-avatar"
                />
              </span>
            </div>

          </div>


          <div className="ceo-introduction">

            <span className="eyebrow">
              LEADERSHIP
            </span>

            <h1>
              Meet the
              <span className="gradient-text">
                {" "}CEO
              </span>
            </h1>

            <h2>
              Elvis Halim
            </h2>

            <p>
              Founder & Chief Executive Officer
            </p>


            <div className="ceo-actions">

              <a
                href="https://www.linkedin.com/in/elvis-halim?utm_source=share_via&utm_content=profile&utm_medium=member_android"
                className="btn btn-primary"
              >
                <Linkedin size={18} />
                LinkedIn
              </a>

              <a
                href="mailto:elvownz@gmail.com"
                className="btn btn-secondary"
              >
                <Mail size={18} />
                Contact
              </a>

            </div>

          </div>

        </div>

      </section>


      <section className="company-section">

        <div className="content-width ceo-story">

          <div>

            <span className="eyebrow">
              THE VISION
            </span>

            <h2 className="section-title">
              Building a better way
              to move money.
            </h2>

          </div>


          <div className="company-copy">

            <p>
              Elvis Halim founded CloudPay Pro
              with the goal of building modern financial
              infrastructure for businesses and customers.
            </p>

            <p>
              Under this vision, CloudPay Pro is being
              developed as a cloud-native fintech platform
              combining payments, transactions, security,
              financial records and analytics.
            </p>

            <p>
              The company's approach is centered on
              technology, trust, operational excellence
              and continuous innovation.
            </p>

          </div>

        </div>

      </section>


      <section className="leadership-cta">

        <div>

          <span className="eyebrow">
            BUILDING THE FUTURE
          </span>

          <h2>
            We're building something
            bigger than payments.
          </h2>

          <p>
            Explore the CloudPay Pro platform
            and discover our vision.
          </p>

          <a
            href="/about"
            className="btn btn-primary"
          >
            About CloudPay Pro
            <ArrowRight size={18} />
          </a>

        </div>

      </section>

    </div>
  );
}
