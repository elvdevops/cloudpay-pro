import DataTable from "./DataTable";
import StatusBadge from "./StatusBadge";

import {
  formatCurrency,
  formatDate
} from "../utils/formatters";

const columns = [
  {
    key: "id",
    label: "Payment ID"
  },
  {
    key: "customer",
    label: "Customer"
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

export default function PaymentTable({
  payments = []
}) {
  return (
    <DataTable
      columns={columns}
      data={payments}
      emptyMessage="No payments found."
    />
  );
}
