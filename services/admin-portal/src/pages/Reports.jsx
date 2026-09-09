import { useState } from "react";
import { Download, FileText } from "lucide-react";
import { formatCurrency } from "../utils/formatters";

export default function Reports() {
  const [period, setPeriod] = useState("30");
  const reports = [
    ["Transaction Summary", "12,846 transactions", formatCurrency(18425000)],
    ["Payment Performance", "9,642 payments", "98.4% success rate"],
    ["Fraud & Risk", "37 alerts reviewed", "3 escalated"],
    ["Disputes", "24 disputes", "91.7% resolved"],
  ];
  const downloadReport = (name) => {
    const blob = new Blob([`${name}\nCloudPay Pro report\nPeriod: ${period} days`], { type: "text/plain" });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a"); a.href = url; a.download = `${name.toLowerCase().replace(/\s+/g, "-")}.txt`; a.click(); URL.revokeObjectURL(url);
  };
  return <div className="page"><div className="page-header"><div><h1>Reports</h1><p>Generate operational and financial reports.</p></div></div>
    <div className="card"><div className="toolbar"><label>Reporting period <select value={period} onChange={(e) => setPeriod(e.target.value)}><option value="7">Last 7 days</option><option value="30">Last 30 days</option><option value="90">Last 90 days</option></select></label></div></div>
    <div className="content-grid">{reports.map(([name, metric, detail]) => <div className="card" key={name}><FileText size={24}/><h2>{name}</h2><p>{metric}</p><strong>{detail}</strong><button className="button button-primary" onClick={() => downloadReport(name)}><Download size={16}/> Export</button></div>)}</div>
  </div>;
}
