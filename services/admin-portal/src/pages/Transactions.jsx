import { Link } from "react-router-dom";
import { useMemo, useState } from "react";
import SearchBar from "../components/SearchBar";
import DataTable from "../components/DataTable";
import StatusBadge from "../components/StatusBadge";
import Pagination from "../components/Pagination";
import usePagination from "../hooks/usePagination";
import { formatCurrency, formatDate } from "../utils/formatters";

const transactions = [
  { id: "TXN-10001", user: "Ada Okafor", amount: 125000, type: "payment", status: "completed", createdAt: "2026-09-04T08:30:00Z" },
  { id: "TXN-10002", user: "Daniel Eze", amount: 85000, type: "payment", status: "processing", createdAt: "2026-09-04T08:10:00Z" },
  { id: "TXN-10003", user: "Sarah James", amount: 42000, type: "refund", status: "failed", createdAt: "2026-09-04T07:55:00Z" },
  { id: "TXN-10004", user: "Michael Obi", amount: 210000, type: "payment", status: "completed", createdAt: "2026-09-04T07:20:00Z" },
];

export default function Transactions() {
  const [search, setSearch] = useState("");
  const filtered = useMemo(() => transactions.filter((t) => `${t.id} ${t.user} ${t.type}`.toLowerCase().includes(search.toLowerCase())), [search]);
  const pagination = usePagination(filtered, 10);
  const columns = [
    { key: "id", label: "Transaction ID", render: (v) => <Link to={`/transactions/${v}`}>{v}</Link> },
    { key: "user", label: "User" },
    { key: "type", label: "Type" },
    { key: "amount", label: "Amount", render: (v) => formatCurrency(v) },
    { key: "status", label: "Status", render: (v) => <StatusBadge status={v} /> },
    { key: "createdAt", label: "Date", render: (v) => formatDate(v) },
  ];

  return <div className="page">
    <div className="page-header"><div><h1>Transactions</h1><p>Track and investigate transaction activity.</p></div></div>
    <div className="card"><div className="toolbar"><SearchBar value={search} onChange={setSearch} placeholder="Search transactions..." /></div>
      <DataTable columns={columns} data={pagination.paginatedItems} emptyMessage="No transactions found." />
      <Pagination currentPage={pagination.currentPage} totalPages={pagination.totalPages} onPrevious={pagination.previousPage} onNext={pagination.nextPage} />
    </div>
  </div>;
}
