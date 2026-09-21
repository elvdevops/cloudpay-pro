import { useState } from "react";
import { Check, Info, AlertTriangle } from "lucide-react";

const initial = [
  { id: 1, title: "Fraud review required", message: "A high-risk transaction needs manual review.", time: "10 minutes ago", type: "warning", read: false },
  { id: 2, title: "System operational", message: "All core GeneraPay services are healthy.", time: "1 hour ago", type: "info", read: true },
  { id: 3, title: "Report generated", message: "Your latest transaction report is ready.", time: "3 hours ago", type: "success", read: true },
];

export default function Notifications() {
  const [items, setItems] = useState(initial);
  const markRead = (id) => setItems((current) => current.map((n) => n.id === id ? { ...n, read: true } : n));
  const icon = (type) => type === "warning" ? <AlertTriangle size={20}/> : type === "success" ? <Check size={20}/> : <Info size={20}/>;
  return <div className="page"><div className="page-header"><div><h1>Notifications</h1><p>Operational alerts and administrator notifications.</p></div></div>
    <div className="card"><div className="stack-list">{items.map((n) => <article className={`notification-item ${n.read ? "" : "unread"}`} key={n.id}><div>{icon(n.type)}</div><div><strong>{n.title}</strong><p>{n.message}</p><small>{n.time}</small></div>{!n.read && <button className="button button-secondary" onClick={() => markRead(n.id)}>Mark read</button>}</article>)}</div></div>
  </div>;
}
