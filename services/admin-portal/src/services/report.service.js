import api from "./api";

export const getReports = async (params = {}) => {
  const response = await api.get("/reports", { params });
  return response.data;
};

export const getReport = async (reportId) => {
  const response = await api.get(`/reports/${reportId}`);
  return response.data;
};

export const generateReport = async (payload) => {
  const response = await api.post("/reports", payload);
  return response.data;
};

export const getTransactionReport = async (params = {}) => {
  const response = await api.get("/reports/transactions", { params });
  return response.data;
};

export const getPaymentReport = async (params = {}) => {
  const response = await api.get("/reports/payments", { params });
  return response.data;
};

export const getFraudReport = async (params = {}) => {
  const response = await api.get("/reports/fraud", { params });
  return response.data;
};

export const getDisputeReport = async (params = {}) => {
  const response = await api.get("/reports/disputes", { params });
  return response.data;
};

export const downloadReport = async (reportId, format = "csv") => {
  const response = await api.get(`/reports/${reportId}/download`, {
    params: { format },
    responseType: "blob",
  });
  return response.data;
};

export default {
  getReports,
  getReport,
  generateReport,
  getTransactionReport,
  getPaymentReport,
  getFraudReport,
  getDisputeReport,
  downloadReport,
};
