import {
  AlertTriangle
} from "lucide-react";

export default function FraudAlert({
  level = "medium",
  title,
  message
}) {
  return (
    <div
      className={`fraud-alert fraud-${level}`}
    >
      <AlertTriangle size={20} />

      <div>
        <strong>
          {title || "Fraud Alert"}
        </strong>

        <p>
          {message ||
            "A potentially suspicious activity requires review."}
        </p>
      </div>
    </div>
  );
}
