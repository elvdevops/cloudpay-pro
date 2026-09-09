export default function StatCard({
  title,
  value,
  change,
  icon: Icon,
  positive = true
}) {
  return (
    <div className="stat-card card">

      <div className="stat-header">

        <div className="stat-icon">
          <Icon size={22} />
        </div>

        <span
          className={
            `stat-change ${
              positive
                ? "positive"
                : "negative"
            }`
          }
        >
          {change}
        </span>

      </div>


      <div className="stat-content">

        <p>
          {title}
        </p>

        <h3>
          {value}
        </h3>

      </div>

    </div>
  );
}
