import { useState } from "react";
import useAuth from "../hooks/useAuth";
import useTheme from "../hooks/useTheme";

export default function Settings() {
  const { admin } = useAuth();
  const { theme, setTheme } = useTheme();
  const [saved, setSaved] = useState(false);
  const [form, setForm] = useState({ name: admin?.name || "", email: admin?.email || "" });
  const save = (e) => { e.preventDefault(); setSaved(true); setTimeout(() => setSaved(false), 2500); };
  return <div className="page"><div className="page-header"><div><h1>Settings</h1><p>Manage administrator preferences and portal configuration.</p></div></div>
    <div className="content-grid">
      <form className="card" onSubmit={save}><div className="card-header"><h2>Profile</h2></div>
        <div className="form-group"><label htmlFor="name">Name</label><input id="name" value={form.name} onChange={(e) => setForm({...form, name:e.target.value})}/></div>
        <div className="form-group"><label htmlFor="email">Email</label><input id="email" type="email" value={form.email} onChange={(e) => setForm({...form, email:e.target.value})}/></div>
        <button className="button button-primary" type="submit">Save changes</button>{saved && <p>Settings saved.</p>}
      </form>
      <div className="card"><div className="card-header"><h2>Appearance</h2></div>
        <div className="form-group"><label htmlFor="theme">Theme</label><select id="theme" value={theme} onChange={(e) => setTheme(e.target.value)}><option value="light">Light</option><option value="dark">Dark</option></select></div>
      </div>
    </div>
  </div>;
}
