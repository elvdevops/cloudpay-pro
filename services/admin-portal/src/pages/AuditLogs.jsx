import DataTable from "../components/DataTable";
import { formatDate } from "../utils/formatters";

const logs = [
  { id: "LOG-001", actor: "admin@generapay.com", action: "LOGIN", resource: "Admin Portal", ip: "192.0.2.10", createdAt: "2026-09-04T08:40:00Z" },
  { id: "LOG-002", actor: "admin@generapay.com", action: "USER_VIEW", resource: "USR-1001", ip: "192.0.2.10", createdAt: "2026-09-04T08:35:00Z" },
  { id: "LOG-003", actor: "ops@generapay.com", action: "DISPUTE_REVIEW", resource: "DSP-001", ip: "192.0.2.20", createdAt: "2026-09-04T08:20:00Z" },
];

export default function AuditLogs() {
  const columns = [
    { key: "id", label: "Log ID" }, { key: "actor", label: "Actor" }, { key: "action", label: "Action" },
    { key: "resource", label: "Resource" }, { key: "ip", label: "IP Address" }, { key: "createdAt", label: "Timestamp", render: (v) => formatDate(v) },
  ];
  return <div className="page"><div className="page-header"><div><h1>Audit Logs</h1><p>Track administrative actions across the portal.</p></div></div>
    <div className="card"><DataTable columns={columns} data={logs} emptyMessage="No audit events found." /></div></div>;
}
