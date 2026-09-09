const gatewayService =
  require("../services/gateway.service");

function getStatus(req, res) {
  const status =
    gatewayService.getGatewayStatus();

  return res.status(200).json(status);
}

function getServices(req, res) {
  const services =
    gatewayService.getServiceConfiguration();

  return res.status(200).json({
    services
  });
}

module.exports = {
  getStatus,
  getServices
};
