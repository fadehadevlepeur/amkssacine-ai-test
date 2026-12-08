type RuntimeEnv = {
  backendURL?: string;
  appWalletAddress?: string;
};

const runtime: RuntimeEnv =
  (typeof window !== "undefined" && (window as any).__ENV) || {};

// Ignore unreplaced Docker placeholders such as "$$BACKEND_URL$$".
const clean = (value: string | undefined, fallback: string): string =>
  !value || value.startsWith("$$") ? fallback : value;

export const config = {
  backendURL: clean(
    runtime.backendURL,
    import.meta.env.VITE_BACKEND_URL ?? "http://localhost:3000"
  ).replace(/\/+$/, ""),
  appWalletAddress: clean(
    runtime.appWalletAddress,
    import.meta.env.VITE_APP_WALLET_ADDRESS ?? ""
  ),
  piSandbox: import.meta.env.VITE_PI_SANDBOX === "true",
} as const;
