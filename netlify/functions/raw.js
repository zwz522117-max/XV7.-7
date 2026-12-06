exports.handler = async (event) => {
  const headers = event.headers || {};
  const ua = (headers["user-agent"] || headers["User-Agent"] || "").toLowerCase();

  // حجب المتصفحات فقط والسماح لطلبات Roblox والمنفذات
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

  // ضع كود سكربت XV7 الفعلي هنا داخل علامات التبكيت
  const scriptCode = `
print("XV7 Loaded Successfully!")
`;

  return {
    statusCode: 200,
    headers: {
      "Content-Type": "text/plain; charset=utf-8",
      "Cache-Control": "no-store"
    },
    body: scriptCode
  };
};
