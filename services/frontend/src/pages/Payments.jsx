import {
  CreditCard,
  Plus,
  ArrowUpRight
} from "lucide-react";


export default function Payments() {
  return (
    <div className="page-container fade-in">

      <div className="content-width">

        <div className="page-header">

          <div>

            <span className="eyebrow">
              FINANCIAL OPERATIONS
            </span>

            <h1 className="page-title">
              Payments
            </h1>

            <p>
              Manage and monitor your payment activity.
            </p>

          </div>


          <button className="btn btn-primary">
            <Plus size={18} />
            New Payment
          </button>

        </div>


        <div className="payment-grid">

          <div className="payment-card card">

            <div className="payment-icon">
              <CreditCard size={25} />
            </div>

            <span>
              Available balance
            </span>

            <strong>
              $128,450.00
            </strong>

            <button className="payment-link">
              View balance
              <ArrowUpRight size={16} />
            </button>

          </div>


          <div className="payment-card card">

            <span>
              Successful payments
            </span>

            <strong>
              1,842
            </strong>

            <small>
              This month
            </small>

          </div>


          <div className="payment-card card">

            <span>
              Processing volume
            </span>

            <strong>
              $84,290.00
            </strong>

            <small>
              This month
            </small>

          </div>

        </div>

      </div>

    </div>
  );
}
