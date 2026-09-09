import api from "./api";

export const getAuditLogs = async (params = {}) => {
  const response = await api.get("/audit-logs", { params });
  return response.data;
};

export const getAuditLog = async (logId) => {
  const response = await api.get(`/audit-logs/${logId}`);
  return response.data;
};

export const getAuditLogsByActor = async (actorId, params = {}) => {
  const response = await api.get(`/audit-logs/actor/${actorId}`, { params });
  return response.data;
};

export const getAuditLogsByResource = async (resourceId, params = {}) => {
  const response = await api.get(`/audit-logs/resource/${resourceId}`, {
    params,
  });
  return response.data;
};

export const exportAuditLogs = async (params = {}) => {
  const response = await api.get("/audit-logs/export", {
    params,
    responseType: "blob",
  });
  return response.data;
};

export default {
  getAuditLogs,
  getAuditLog,
  getAuditLogsByActor,
  getAuditLogsByResource,
  exportAuditLogs,
};
