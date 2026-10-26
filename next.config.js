// Pages that draw their own calendar (e.g. the "Relist, Renew, or Walk Away"
// quiz in hth-signup-widget) call these public booking endpoints straight from
// the browser, so they need CORS. They're the same endpoints the booking
// widget itself uses; no cookies or credentials are involved.
const publicBookingCors = [
  { key: "Access-Control-Allow-Origin", value: "*" },
  { key: "Access-Control-Allow-Methods", value: "GET, POST, OPTIONS" },
  { key: "Access-Control-Allow-Headers", value: "Content-Type" },
];

/** @type {import('next').NextConfig} */
const nextConfig = {
  async headers() {
    return [
      {
        // Allow /embed/booking to be framed by any site (WordPress, Thrive, static HTML landing pages).
        source: "/embed/:path*",
        headers: [
          { key: "X-Frame-Options", value: "ALLOWALL" },
          { key: "Content-Security-Policy", value: "frame-ancestors *;" },
        ],
      },
      { source: "/api/availability", headers: publicBookingCors },
      { source: "/api/event-types/:slug", headers: publicBookingCors },
      { source: "/api/booking/step1", headers: publicBookingCors },
      { source: "/api/booking/step2", headers: publicBookingCors },
    ];
  },
};

module.exports = nextConfig;
