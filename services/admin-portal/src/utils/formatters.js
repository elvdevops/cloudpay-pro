export function formatCurrency(
  amount,
  currency = "NGN"
) {
  return new Intl.NumberFormat(
    "en-NG",
    {
      style: "currency",
      currency
    }
  ).format(amount || 0);
}

export function formatDate(
  value
) {
  if (!value) {
    return "—";
  }

  return new Intl.DateTimeFormat(
    "en-NG",
    {
      dateStyle: "medium",
      timeStyle: "short"
    }
  ).format(new Date(value));
}

export function formatNumber(
  value
) {
  return new Intl.NumberFormat(
    "en-NG"
  ).format(value || 0);
}

export function truncate(
  value,
  length = 20
) {
  if (!value) {
    return "";

  }

  return value.length > length
    ? `${value.slice(0, length)}...`
    : value;
}
