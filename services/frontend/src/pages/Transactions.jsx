import TransactionTable from "../components/TransactionTable";


export default function Transactions() {
  return (
    <div className="page-container fade-in">

      <div className="content-width">

        <div className="page-header">

          <div>

            <span className="eyebrow">
              ACTIVITY
            </span>

            <h1 className="page-title">
              Transactions
            </h1>

            <p>
              Review your transaction history.
            </p>

          </div>

        </div>


        <TransactionTable />

      </div>

    </div>
  );
}
