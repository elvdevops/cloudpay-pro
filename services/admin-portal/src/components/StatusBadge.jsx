const statusMap = {
  success: "status-success",
  completed: "status-success",
  active: "status-success",

  pending: "status-warning",
  processing: "status-warning",

  failed: "status-danger",
  cancelled: "status-danger",
  blocked: "status-danger",

  refunded: "status-info",
  review: "status-info"
};

export default function StatusBadge({
  status
}) {
  const normalizedStatus =
    String(status || "unknown")
      .toLowerCase();

  const className =
    statusMap[normalizedStatus] ||
    "status-neutral";

  return (
    <span
      className={`status-badge ${className}`}
    >
      {normalizedStatus}
    </span>
  );
}
