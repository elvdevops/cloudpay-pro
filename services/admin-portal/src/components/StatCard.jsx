export default function StatCard({
  title,
  value,
  change,
  icon: Icon,
  trend = "neutral"
}) {
  return (
    <article className="stat-card">

      <div className="stat-card-header">

        <div className="stat-card-icon">
          {Icon && <Icon size={21} />}
        </div>

        {change && (
          <span
            className={`stat-change ${trend}`}
          >
            {change}
          </span>
        )}

      </div>

      <div className="stat-card-body">

        <span>
          {title}
        </span>

        <strong>
          {value}
        </strong>

      </div>

    </article>
  );
}
