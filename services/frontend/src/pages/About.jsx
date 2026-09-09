import {
  ShieldCheck,
  Target,
  Rocket,
  Users
} from "lucide-react";


const values = [
  {
    icon: ShieldCheck,
    title: "Trust",
    text: "Financial technology must be built around security, reliability and transparency."
  },
  {
    icon: Target,
    title: "Customer Focus",
    text: "We design our platform around the real problems businesses face when moving money."
  },
  {
    icon: Rocket,
    title: "Innovation",
    text: "We continuously explore better ways to build financial infrastructure."
  },
  {
    icon: Users,
    title: "People",
    text: "Great technology starts with talented people working toward a shared mission."
  }
];


export default function About() {
  return (
    <div className="company-page fade-in">

      <section className="company-hero animated-background">

        <div className="content-width">

          <span className="eyebrow">
            ABOUT CLOUDPAY PRO
          </span>

          <h1>
            Building the infrastructure
            behind better financial experiences.
          </h1>

          <p>
            CloudPay Pro is being built to simplify
            the way businesses and customers interact
            with digital payments and financial services.
          </p>

        </div>

      </section>


      <section className="company-section">

        <div className="content-width company-two-column">

          <div>
            <span className="eyebrow">
              OUR MISSION
            </span>

            <h2 className="section-title">
              Make financial infrastructure
              simpler, faster and more accessible.
            </h2>
          </div>


          <div className="company-copy">

            <p>
              CloudPay Pro is a modern fintech platform
              designed around the needs of businesses
              operating in an increasingly digital economy.
            </p>

            <p>
              Our platform brings payments, transactions,
              financial records, security and reporting
              together through a cloud-native architecture.
            </p>

            <p>
              We believe financial infrastructure should
              be reliable enough for enterprises while
              remaining simple enough for everyday users.
            </p>

          </div>

        </div>

      </section>


      <section className="company-section values-section">

        <div className="content-width">

          <div className="section-heading">

            <span className="eyebrow">
              OUR VALUES
            </span>

            <h2 className="section-title">
              Principles that guide us.
            </h2>

          </div>


          <div className="values-grid">

            {values.map(value => {

              const Icon =
                value.icon;

              return (
                <div
                  className="value-card card"
                  key={value.title}
                >

                  <div className="feature-icon">
                    <Icon size={24} />
                  </div>

                  <h3>
                    {value.title}
                  </h3>

                  <p>
                    {value.text}
                  </p>

                </div>
              );
            })}

          </div>

        </div>

      </section>

    </div>
  );
}
