import FraudAlert from "../components/FraudAlert";
import DataTable from "../components/DataTable";
import StatusBadge from "../components/StatusBadge";
import { formatCurrency, formatDate } from "../utils/formatters";

const alerts = [
  { id: "FRAUD-001", transaction: "TXN-10003", customer: "Sarah James", amount: 420000, level: "high", status: "review", createdAt: "2026-09-04T07:55:00Z" },
  { id: "FRAUD-002", transaction: "TXN-09981", customer: "Unknown", amount: 780000, level: "medium", status: "pending", createdAt: "2026-09-04T06:40:00Z" },
  { id: "FRAUD-003", transaction: "TXN-09972", customer: "John Doe", amount: 950000, level: "critical", status: "blocked", createdAt: "2026-09-04T05:20:00Z" },
];

export default function Fraud() {
  const columns = [
    { key: "id", label: "Alert ID" }, { key: "transaction", label: "Transaction" }, { key: "customer", label: "Customer" },
    { key: "amount", label: "Amount", render: (v) => formatCurrency(v) }, { key: "level", label: "Risk" },
    { key: "status", label: "Status", render: (v) => <StatusBadge status={v} /> }, { key: "createdAt", label: "Date", render: (v) => formatDate(v) },
  ];
  return <div className="page">
    <div className="page-header"><div><h1>Fraud Monitoring</h1><p>Review suspicious activity and risk alerts.</p></div></div>
    <div className="card"><FraudAlert level="high" title="High-risk activity detected" message="Several transactions have triggered fraud rules and require investigation." /></div>
    <div className="card"><div className="card-header"><h2>Fraud Alerts</h2></div><DataTable columns={columns} data={alerts} emptyMessage="No fraud alerts." /></div>
  </div>;
}
