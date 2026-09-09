import DataTable from "./DataTable";
import StatusBadge from "./StatusBadge";

import {
  formatCurrency,
  formatDate
} from "../utils/formatters";

const columns = [
  {
    key: "id",
    label: "Transaction ID"
  },
  {
    key: "user",
    label: "User"
  },
  {
    key: "amount",
    label: "Amount",
    render: (value) =>
      formatCurrency(value)
  },
  {
    key: "status",
    label: "Status",
    render: (value) => (
      <StatusBadge status={value} />
    )
  },
  {
    key: "createdAt",
    label: "Date",
    render: (value) =>
      formatDate(value)
  }
];

export default function TransactionTable({
  transactions = []
}) {
  return (
    <DataTable
      columns={columns}
      data={transactions}
      emptyMessage="No transactions found."
    />
  );
}
