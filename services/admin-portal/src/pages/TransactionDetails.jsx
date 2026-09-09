import { Link, useParams } from "react-router-dom";
import StatusBadge from "../components/StatusBadge";
import { formatCurrency, formatDate } from "../utils/formatters";

export default function TransactionDetails() {
  const { transactionId } = useParams();
  const transaction = { id: transactionId || "TXN-10001", user: "Ada Okafor", amount: 125000, currency: "NGN", type: "payment", status: "completed", reference: "CP-REF-10001", createdAt: "2026-09-04T08:30:00Z" };

  return <div className="page">
    <div className="page-header"><div><Link to="/transactions">← Back to transactions</Link><h1>Transaction Details</h1><p>{transaction.id}</p></div></div>
    <div className="card"><div className="card-header"><h2>{transaction.id}</h2><StatusBadge status={transaction.status} /></div>
      <div className="detail-list">
        <div><span>User</span><strong>{transaction.user}</strong></div>
        <div><span>Amount</span><strong>{formatCurrency(transaction.amount, transaction.currency)}</strong></div>
        <div><span>Type</span><strong>{transaction.type}</strong></div>
        <div><span>Reference</span><strong>{transaction.reference}</strong></div>
        <div><span>Created</span><strong>{formatDate(transaction.createdAt)}</strong></div>
      </div>
    </div>
  </div>;
}
