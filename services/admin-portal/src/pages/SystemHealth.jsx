import SystemStatus from "../components/SystemStatus";
import { Activity, Clock, Server } from "lucide-react";

const services = ["API Gateway", "Auth Service", "User Service", "Payment Service", "Transaction Service", "Ledger Service", "Notification Service", "Reporting Service", "Fraud Detection", "Audit Service"];

export default function SystemHealth() {
  return <div className="page"><div className="page-header"><div><h1>System Health</h1><p>Current health of CloudPay Pro platform services.</p></div></div>
    <div className="stats-grid"><div className="card"><Server/><strong>10</strong><span>Services monitored</span></div><div className="card"><Activity/><strong>100%</strong><span>Healthy services</span></div><div className="card"><Clock/><strong>99.99%</strong><span>Availability</span></div></div>
    <div className="card"><div className="card-header"><h2>Service Status</h2></div><div className="system-grid">{services.map((service) => <SystemStatus key={service} service={service} status="healthy" />)}</div></div>
  </div>;
}
