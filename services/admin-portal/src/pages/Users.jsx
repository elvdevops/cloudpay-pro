import { Link } from "react-router-dom";
import { useMemo, useState } from "react";
import SearchBar from "../components/SearchBar";
import StatusBadge from "../components/StatusBadge";
import DataTable from "../components/DataTable";
import Pagination from "../components/Pagination";
import usePagination from "../hooks/usePagination";

const users = [
  { id: "USR-1001", name: "Ada Okafor", email: "ada@example.com", role: "customer", status: "active" },
  { id: "USR-1002", name: "Daniel Eze", email: "daniel@example.com", role: "customer", status: "active" },
  { id: "USR-1003", name: "Sarah James", email: "sarah@example.com", role: "merchant", status: "pending" },
  { id: "USR-1004", name: "Michael Obi", email: "michael@example.com", role: "customer", status: "blocked" },
  { id: "USR-1005", name: "Grace Nwosu", email: "grace@example.com", role: "merchant", status: "active" },
];

export default function Users() {
  const [search, setSearch] = useState("");
  const filtered = useMemo(() => users.filter((u) => `${u.name} ${u.email} ${u.id}`.toLowerCase().includes(search.toLowerCase())), [search]);
  const pagination = usePagination(filtered, 10);

  const columns = [
    { key: "id", label: "User ID", render: (v) => <Link to={`/users/${v}`}>{v}</Link> },
    { key: "name", label: "Name" },
    { key: "email", label: "Email" },
    { key: "role", label: "Role" },
    { key: "status", label: "Status", render: (v) => <StatusBadge status={v} /> },
  ];

  return <div className="page">
    <div className="page-header"><div><h1>Users</h1><p>Manage CloudPay Pro customers and merchants.</p></div></div>
    <div className="card">
      <div className="toolbar"><SearchBar value={search} onChange={setSearch} placeholder="Search users..." /></div>
      <DataTable columns={columns} data={pagination.paginatedItems} emptyMessage="No users match your search." />
      <Pagination currentPage={pagination.currentPage} totalPages={pagination.totalPages} onPrevious={pagination.previousPage} onNext={pagination.nextPage} />
    </div>
  </div>;
}
