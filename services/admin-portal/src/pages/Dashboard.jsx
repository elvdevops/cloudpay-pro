import { Link } from "react-router-dom";
import { Activity, AlertTriangle, CreditCard, DollarSign, Users, WalletCards } from "lucide-react";
import StatCard from "../components/StatCard";
import TransactionTable from "../components/TransactionTable";
import FraudAlert from "../components/FraudAlert";
import SystemStatus from "../components/SystemStatus";
import { formatCurrency } from "../utils/formatters";

const recentTransactions = [
  { id: "TXN-10001", user: "Ada Okafor", amount: 125000, status: "completed", createdAt: "2026-09-04T08:30:00Z" },
  { id: "TXN-10002", user: "Daniel Eze", amount: 85000, status: "processing", createdAt: "2026-09-04T08:10:00Z" },
  { id: "TXN-10003", user: "Sarah James", amount: 42000, status: "failed", createdAt: "2026-09-04T07:55:00Z" },
  { id: "TXN-10004", user: "Michael Obi", amount: 210000, status: "completed", createdAt: "2026-09-04T07:20:00Z" },
];

export default function Dashboard() {
  return (
    <div className="page">
      <div className="page-header">
        <div>
          <h1>Dashboard</h1>
          <p>Overview of CloudPay Pro operations and platform activity.</p>
        </div>
      </div>

      <section className="stats-grid">
        <StatCard title="Total Revenue" value={formatCurrency(18425000)} change="+12.4%" trend="positive" icon={DollarSign} />
        <StatCard title="Transactions" value="12,846" change="+8.7%" trend="positive" icon={WalletCards} />
        <StatCard title="Active Users" value="4,281" change="+5.2%" trend="positive" icon={Users} />
        <StatCard title="Payments" value="9,642" change="+10.1%" trend="positive" icon={CreditCard} />
      </section>

      <section className="content-grid">
        <div className="card">
          <div className="card-header">
            <div><h2>Recent Transactions</h2><p>Latest payment activity.</p></div>
            <Link className="button button-secondary" to="/transactions">View all</Link>
          </div>
          <TransactionTable transactions={recentTransactions} />
        </div>

        <div className="card">
          <div className="card-header"><div><h2>System Status</h2><p>Core services.</p></div></div>
          <div className="stack-list">
            <SystemStatus service="API Gateway" status="healthy" />
            <SystemStatus service="Payment Service" status="healthy" />
            <SystemStatus service="Transaction Service" status="healthy" />
            <SystemStatus service="Notification Service" status="healthy" />
          </div>
        </div>
      </section>

      <section className="content-grid">
        <div className="card">
          <div className="card-header"><div><h2>Fraud Monitoring</h2><p>Items requiring attention.</p></div><Link className="button button-secondary" to="/fraud">Review</Link></div>
          <FraudAlert level="medium" title="3 transactions require review" message="Suspicious payment activity has been flagged for manual review." />
        </div>
        <div className="card">
          <div className="card-header"><div><h2>Operations</h2><p>Quick links.</p></div></div>
          <div className="quick-links">
            <Link to="/payments"><CreditCard size={18} /> Payments</Link>
            <Link to="/users"><Users size={18} /> Users</Link>
            <Link to="/audit-logs"><Activity size={18} /> Audit logs</Link>
            <Link to="/disputes"><AlertTriangle size={18} /> Disputes</Link>
          </div>
        </div>
      </section>
    </div>
  );
}
