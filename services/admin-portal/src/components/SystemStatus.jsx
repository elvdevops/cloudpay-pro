import {
  CheckCircle,
  AlertCircle
} from "lucide-react";

export default function SystemStatus({
  service,
  status = "healthy"
}) {
  const healthy = status === "healthy";

  return (
    <div className="system-status">

      {healthy ? (
        <CheckCircle size={18} />
      ) : (
        <AlertCircle size={18} />
      )}

      <div>
        <strong>
          {service}
        </strong>

        <span>
          {healthy
            ? "Operational"
            : "Attention required"}
        </span>
      </div>

    </div>
  );
}
