const _ = require('lodash');

// Group bookings by day for the daily report.
module.exports = (bookings) => _.groupBy(bookings, (b) => b.date.slice(0, 10));
