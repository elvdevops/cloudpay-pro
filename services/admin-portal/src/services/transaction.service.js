import api from "./api";

export const getTransactions = async (params = {}) => {
  const response = await api.get("/transactions", { params });
  return response.data;
};

export const getTransaction = async (transactionId) => {
  const response = await api.get(`/transactions/${transactionId}`);
  return response.data;
};

export const getTransactionTimeline = async (transactionId) => {
  const response = await api.get(`/transactions/${transactionId}/timeline`);
  return response.data;
};

export const updateTransactionStatus = async (transactionId, status) => {
  const response = await api.patch(
    `/transactions/${transactionId}/status`,
    { status }
  );
  return response.data;
};

export const retryTransaction = async (transactionId) => {
  const response = await api.post(`/transactions/${transactionId}/retry`);
  return response.data;
};

export const getTransactionStats = async (params = {}) => {
  const response = await api.get("/transactions/stats", { params });
  return response.data;
};

export default {
  getTransactions,
  getTransaction,
  getTransactionTimeline,
  updateTransactionStatus,
  retryTransaction,
  getTransactionStats,
};
