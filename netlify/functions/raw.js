const VALID_KEYS = new Set([
  "XV7-VIP-2026",
  "XV7-FRIEND-99"
]);

exports.handler = async (event) => {
  const headers = event.headers || {};
  const ua = (
    headers["user-agent"] ||
    headers["User-Agent"] ||
    ""
  ).toLowerCase();

  // حجب المتصفحات والسماح لطلبات Roblox والمنفذات
  const isRoblox = ua.includes("roblox") || ua.includes("delta");
  const isBrowser =
    !isRoblox &&
    (ua.includes("mozilla") ||
      ua.includes("chrome") ||
      ua.includes("safari") ||
      ua.includes("edge") ||
      ua.includes("opera") ||
      ua.includes("firefox"));

  if (isBrowser) {
    return {
      statusCode: 403,
      headers: {
        "Content-Type": "text/plain; charset=utf-8",
        "Cache-Control": "no-store"
      },
      body: "Access Denied - XV7 Protected Script"
    };
  }

  const params = event.queryStringParameters || {};
  const key = (params.key || "").trim();

  if (!key || !VALID_KEYS.has(key)) {
    return {
      statusCode: 401,
      headers: {
        "Content-Type": "text/plain; charset=utf-8",
        "Cache-Control": "no-store"
      },
      body: "INVALID_KEY"
    };
  }

  const githubRawUrl =
    "https://raw.githubusercontent.com/zwz522117-max/XV7.-7/main/XV7_Main(1)(2)(3).lua";

  try {
    const response = await fetch(githubRawUrl, {
      headers: {
        "Cache-Control": "no-cache"
      }
    });

    if (!response.ok) {
      return {
        statusCode: 502,
        headers: {
          "Content-Type": "text/plain; charset=utf-8",
          "Cache-Control": "no-store"
        },
        body: `Failed to fetch XV7 source (${response.status})`
      };
    }

    const scriptCode = await response.text();

    return {
      statusCode: 200,
      headers: {
        "Content-Type": "text/plain; charset=utf-8",
        "Cache-Control": "no-store"
      },
      body: scriptCode
    };
  } catch (err) {
    return {
      statusCode: 500,
      headers: {
        "Content-Type": "text/plain; charset=utf-8",
        "Cache-Control": "no-store"
      },
      body: `Server error: ${err.message}`
    };
  }
};
