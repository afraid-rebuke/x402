export type PaymentRequiredPayload = Record<string, unknown>;

export function parsePaymentRequiredHeader(
  headerValue: string | null | undefined
): PaymentRequiredPayload {
  if (!headerValue || typeof headerValue !== "string") {
    throw new Error("Missing PAYMENT-REQUIRED header in 402 response");
  }

  let decoded: string;
  try {
    decoded = Buffer.from(headerValue, "base64").toString("utf8");
  } catch {
    throw new Error("Invalid PAYMENT-REQUIRED header: not valid base64");
  }

  try {
    const json = JSON.parse(decoded) as PaymentRequiredPayload;
    if (!json || typeof json !== "object") {
      throw new Error("Invalid PAYMENT-REQUIRED header: decoded JSON is not an object");
    }
    return json;
  } catch {
    throw new Error("Invalid PAYMENT-REQUIRED header: decoded value is not valid JSON");
  }
}
