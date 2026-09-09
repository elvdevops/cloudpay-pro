import { useState } from "react";
import DataTable from "../components/DataTable";
import StatusBadge from "../components/StatusBadge";
import { formatCurrency, formatDate } from "../utils/formatters";

const disputes = [
  { id: "DSP-001", transaction: "TXN-09821", customer: "Ada Okafor", amount: 150000, reason: "Unauthorized transaction", status: "pending", createdAt: "2026-09-03T12:00:00Z" },
  { id: "DSP-002", transaction: "TXN-09771", customer: "Daniel Eze", amount: 85000, reason: "Duplicate charge", status: "completed", createdAt: "2026-09-02T09:30:00Z" },
];

export default function Disputes() {
  const [filter, setFilter] = useState("all");
  const data = filter === "all" ? disputes : disputes.filter((d) => d.status === filter);
  const columns = [
    { key: "id", label: "Dispute ID" }, { key: "transaction", label: "Transaction" }, { key: "customer", label: "Customer" },
    { key: "amount", label: "Amount", render: (v) => formatCurrency(v) }, { key: "reason", label: "Reason" },
    { key: "status", label: "Status", render: (v) => <StatusBadge status={v} /> }, { key: "createdAt", label: "Date", render: (v) => formatDate(v) },
  ];
  return <div className="page"><div className="page-header"><div><h1>Disputes</h1><p>Review and resolve customer payment disputes.</p></div></div>
    <div className="card"><div className="toolbar"><label>Status <select value={filter} onChange={(e) => setFilter(e.target.value)}><option value="all">All</option><option value="pending">Pending</option><option value="completed">Resolved</option></select></label></div>
      <DataTable columns={columns} data={data} emptyMessage="No disputes found." /></div>
  </div>;
}
