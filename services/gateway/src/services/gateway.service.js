const {
  authServiceUrl,
  userServiceUrl
} = require("../config/env");

function getServiceConfiguration() {
  return {
    authService: authServiceUrl,
    userService: userServiceUrl
  };
}

function getGatewayStatus() {
  return {
    status: "operational",
    service: "api-gateway",
    services: {
      auth: "registered",
      users: "registered"
    }
  };
}

module.exports = {
  getServiceConfiguration,
  getGatewayStatus
};
