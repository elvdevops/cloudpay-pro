import { useMemo, useState } from "react";
import SearchBar from "../components/SearchBar";
import PaymentTable from "../components/PaymentTable";
import Pagination from "../components/Pagination";
import usePagination from "../hooks/usePagination";

const payments = [
  { id: "PAY-20001", customer: "Ada Okafor", amount: 125000, status: "success", createdAt: "2026-09-04T08:30:00Z" },
  { id: "PAY-20002", customer: "Daniel Eze", amount: 85000, status: "pending", createdAt: "2026-09-04T08:10:00Z" },
  { id: "PAY-20003", customer: "Sarah James", amount: 42000, status: "failed", createdAt: "2026-09-04T07:55:00Z" },
  { id: "PAY-20004", customer: "Michael Obi", amount: 210000, status: "success", createdAt: "2026-09-04T07:20:00Z" },
];

export default function Payments() {
  const [search, setSearch] = useState("");
  const filtered = useMemo(() => payments.filter((p) => `${p.id} ${p.customer}`.toLowerCase().includes(search.toLowerCase())), [search]);
  const pagination = usePagination(filtered, 10);

  return <div className="page">
    <div className="page-header"><div><h1>Payments</h1><p>Monitor incoming and outgoing payment activity.</p></div></div>
    <div className="card">
      <div className="toolbar"><SearchBar value={search} onChange={setSearch} placeholder="Search payments..." /></div>
      <PaymentTable payments={pagination.paginatedItems} />
      <Pagination currentPage={pagination.currentPage} totalPages={pagination.totalPages} onPrevious={pagination.previousPage} onNext={pagination.nextPage} />
    </div>
  </div>;
}
