const admin = require("firebase-admin/app");
admin.initializeApp();

const calculateAppOCR = require("./calculate_app_o_c_r.js");
exports.calculateAppOCR = calculateAppOCR.calculateAppOCR;
const calculateAppNPS = require("./calculate_app_n_p_s.js");
exports.calculateAppNPS = calculateAppNPS.calculateAppNPS;
const notificationsFunction3 = require("./notifications_function3.js");
exports.notificationsFunction3 = notificationsFunction3.notificationsFunction3;
const notif = require("./notif.js");
exports.notif = notif.notif;
const deleteOldUserReports = require("./delete_old_user_reports.js");
exports.deleteOldUserReports = deleteOldUserReports.deleteOldUserReports;
const getAverageParkingStatus = require("./get_average_parking_status.js");
exports.getAverageParkingStatus =
  getAverageParkingStatus.getAverageParkingStatus;
