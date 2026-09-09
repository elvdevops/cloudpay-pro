import { Link, useParams } from "react-router-dom";
import StatusBadge from "../components/StatusBadge";
import { formatCurrency, formatDate } from "../utils/formatters";

const user = {
  id: "USR-1001", name: "Ada Okafor", email: "ada@example.com", phone: "+234 800 000 0000",
  role: "customer", status: "active", joinedAt: "2026-01-14T10:00:00Z",
  totalTransactions: 48, totalVolume: 4285000
};

export default function UserDetails() {
  const { userId } = useParams();
  const current = { ...user, id: userId || user.id };

  return <div className="page">
    <div className="page-header"><div><Link to="/users">← Back to users</Link><h1>User Details</h1><p>{current.id}</p></div></div>
    <div className="content-grid">
      <div className="card">
        <div className="card-header"><h2>Profile</h2><StatusBadge status={current.status} /></div>
        <div className="detail-list">
          <div><span>Name</span><strong>{current.name}</strong></div>
          <div><span>Email</span><strong>{current.email}</strong></div>
          <div><span>Phone</span><strong>{current.phone}</strong></div>
          <div><span>Role</span><strong>{current.role}</strong></div>
          <div><span>Joined</span><strong>{formatDate(current.joinedAt)}</strong></div>
        </div>
      </div>
      <div className="card">
        <div className="card-header"><h2>Activity</h2></div>
        <div className="detail-list">
          <div><span>Total transactions</span><strong>{current.totalTransactions}</strong></div>
          <div><span>Total volume</span><strong>{formatCurrency(current.totalVolume)}</strong></div>
        </div>
      </div>
    </div>
  </div>;
}
