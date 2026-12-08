/// <reference types="vite/client" />

interface ImportMetaEnv {
  readonly VITE_BACKEND_URL?: string;
  readonly VITE_APP_WALLET_ADDRESS?: string;
  readonly VITE_PI_SANDBOX?: string;
}

interface ImportMeta {
  readonly env: ImportMetaEnv;
}

interface Window {
  __ENV?: { backendURL?: string; appWalletAddress?: string };
  Pi?: any;
}
