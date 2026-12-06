// check
exports.handler = async (event) => {
  const ua = (event.headers["user-agent"] || "").toLowerCase();
  const isBrowser =
    ua.includes("mozilla") ||
    ua.includes("chrome") ||
    ua.includes("safari") ||
    ua.includes("edge") ||
    ua.includes("opera");

  if (isBrowser) {
    return {
      statusCode: 403,
      headers: { "Content-Type": "text/plain; charset=utf-8" },
      body: "Access Denied - XV7 Protected Script"
    };
  }

  return {
    statusCode: 200,
    headers: { "Content-Type": "text/plain; charset=utf-8" },
    body: `loadstring(game:HttpGet("https://raw.githubusercontent.com/zwz522117-max/XV7.-7/main/XV7_Main(1)(2)(3).lua"))()`
  };
};

