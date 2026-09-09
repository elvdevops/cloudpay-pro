import {
  Link
} from "react-router-dom";

import {
  ArrowRight,
  ShieldCheck,
  Zap,
  Globe,
  BarChart3
} from "lucide-react";


const features = [
  {
    icon: ShieldCheck,
    title: "Secure by Design",
    text: "Security is built into every layer of the CloudPay platform."
  },
  {
    icon: Zap,
    title: "Fast Payments",
    text: "Move money through modern payment infrastructure designed for speed."
  },
  {
    icon: Globe,
    title: "Built for Scale",
    text: "Cloud-native infrastructure designed to support growing businesses."
  },
  {
    icon: BarChart3,
    title: "Actionable Insights",
    text: "Turn transaction data into meaningful financial intelligence."
  }
];


export default function Home() {
  return (
    <div className="landing-page">

      <section className="hero animated-background">

        <div className="hero-content">

          <span className="eyebrow">
            THE FUTURE OF DIGITAL PAYMENTS
          </span>

          <h1>
            Financial infrastructure
            <br />

            <span className="gradient-text">
              built for modern business.
            </span>
          </h1>

          <p>
            CloudPay Pro provides modern payment,
            transaction and financial infrastructure
            designed to help businesses move money
            securely and efficiently.
          </p>


          <div className="hero-actions">

            <Link
              to="/login"
              className="btn btn-primary"
            >
              Get Started
              <ArrowRight size={18} />
            </Link>

            <Link
              to="/about"
              className="btn btn-secondary"
            >
              Discover CloudPay
            </Link>

          </div>

        </div>


        <div className="hero-visual">

          <div className="floating-card card-main">

            <div className="mini-card-header">
              <span>
                CloudPay Pro
              </span>

              <span>
                ●
              </span>
            </div>

            <div className="balance">
              $128,450.00
            </div>

            <div className="balance-label">
              Available Balance
            </div>

            <div className="card-line" />

            <div className="mini-card-footer">
              <span>
                **** 4829
              </span>

              <span>
                VISA
              </span>
            </div>

          </div>


          <div className="floating-card card-small">
            <span>
              Monthly Growth
            </span>

            <strong>
              +24.8%
            </strong>
          </div>

        </div>

      </section>


      <section className="features-section">

        <div className="section-heading">

          <span className="eyebrow">
            WHY CLOUDPAY
          </span>

          <h2 className="section-title">
            Everything your financial
            platform needs.
          </h2>

        </div>


        <div className="features-grid">

          {features.map(feature => {
            const Icon =
              feature.icon;

            return (
              <div
                className="feature-card card"
                key={feature.title}
              >

                <div className="feature-icon">
                  <Icon size={25} />
                </div>

                <h3>
                  {feature.title}
                </h3>

                <p>
                  {feature.text}
                </p>

              </div>
            );
          })}

        </div>

      </section>

    </div>
  );
}
