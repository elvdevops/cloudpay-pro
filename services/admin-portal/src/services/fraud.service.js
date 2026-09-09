import api from "./api";

export const getFraudAlerts = async (params = {}) => {
  const response = await api.get("/fraud/alerts", { params });
  return response.data;
};

export const getFraudAlert = async (alertId) => {
  const response = await api.get(`/fraud/alerts/${alertId}`);
  return response.data;
};

export const reviewFraudAlert = async (alertId, payload) => {
  const response = await api.post(`/fraud/alerts/${alertId}/review`, payload);
  return response.data;
};

export const updateFraudAlertStatus = async (alertId, status) => {
  const response = await api.patch(
    `/fraud/alerts/${alertId}/status`,
    { status }
  );
  return response.data;
};

export const blockTransaction = async (transactionId, reason) => {
  const response = await api.post(`/fraud/transactions/${transactionId}/block`, {
    reason,
  });
  return response.data;
};

export const getFraudStats = async (params = {}) => {
  const response = await api.get("/fraud/stats", { params });
  return response.data;
};

export default {
  getFraudAlerts,
  getFraudAlert,
  reviewFraudAlert,
  updateFraudAlertStatus,
  blockTransaction,
  getFraudStats,
};
