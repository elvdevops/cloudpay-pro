import api from "./api";

export const getPayments = async (params = {}) => {
  const response = await api.get("/payments", { params });
  return response.data;
};

export const getPayment = async (paymentId) => {
  const response = await api.get(`/payments/${paymentId}`);
  return response.data;
};

export const createPayment = async (payload) => {
  const response = await api.post("/payments", payload);
  return response.data;
};

export const updatePayment = async (paymentId, payload) => {
  const response = await api.patch(`/payments/${paymentId}`, payload);
  return response.data;
};

export const refundPayment = async (paymentId, payload = {}) => {
  const response = await api.post(`/payments/${paymentId}/refund`, payload);
  return response.data;
};

export const cancelPayment = async (paymentId) => {
  const response = await api.post(`/payments/${paymentId}/cancel`);
  return response.data;
};

export const getPaymentStats = async (params = {}) => {
  const response = await api.get("/payments/stats", { params });
  return response.data;
};

export default {
  getPayments,
  getPayment,
  createPayment,
  updatePayment,
  refundPayment,
  cancelPayment,
  getPaymentStats,
};
