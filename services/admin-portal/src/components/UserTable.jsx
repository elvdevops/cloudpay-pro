import DataTable from "./DataTable";
import StatusBadge from "./StatusBadge";

const columns = [
  {
    key: "id",
    label: "User ID"
  },
  {
    key: "name",
    label: "Name"
  },
  {
    key: "email",
    label: "Email"
  },
  {
    key: "status",
    label: "Status",
    render: (value) => (
      <StatusBadge status={value} />
    )
  }
];

export default function UserTable({
  users = []
}) {
  return (
    <DataTable
      columns={columns}
      data={users}
      emptyMessage="No users found."
    />
  );
}
