import {
  WalletCards,
  ArrowUpRight,
  ArrowDownLeft,
  Activity
} from "lucide-react";

import StatCard from "../components/StatCard";
import TransactionTable from "../components/TransactionTable";


export default function Dashboard() {
  return (
    <div className="page-container fade-in">

      <div className="content-width">

        <div className="page-header">

          <div>
            <span className="eyebrow">
              OVERVIEW
            </span>

            <h1 className="page-title">
              Dashboard
            </h1>

            <p>
              Monitor your financial activity
              from one place.
            </p>
          </div>

        </div>


        <div className="stats-grid">

          <StatCard
            title="Total Balance"
            value="$128,450.00"
            change="+12.5%"
            icon={WalletCards}
          />

          <StatCard
            title="Money Received"
            value="$45,280.00"
            change="+8.2%"
            icon={ArrowDownLeft}
          />

          <StatCard
            title="Money Sent"
            value="$18,430.00"
            change="+5.4%"
            icon={ArrowUpRight}
          />

          <StatCard
            title="Transactions"
            value="2,840"
            change="+18.7%"
            icon={Activity}
          />

        </div>


        <TransactionTable />

      </div>

    </div>
  );
}
