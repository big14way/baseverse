import type { ReactNode } from "react";

import { createAppKit } from "@reown/appkit/react";
import { WagmiAdapter } from "@reown/appkit-adapter-wagmi";
import { WagmiProvider } from "wagmi";
import { QueryClientProvider, QueryClient } from "@tanstack/react-query";
import { BaseSepolia } from "../utils/contact";

// 1. Get projectId from https://cloud.reown.com
const projectId = "2d6454cc5c2fdc9eaad38d77535b559c";

// 2. Set up Wagmi adapter
const wagmiAdapter = new WagmiAdapter({
  networks: [BaseSepolia],
  projectId,
});

// 3. Create modal
createAppKit({
  adapters: [wagmiAdapter],
  networks: [BaseSepolia],
  projectId,
  metadata: {
    name: "BaseVerse",
    description: "A dungeon crawler game on Base",
    url: "https://baseverse.app",
    icons: ["https://avatars.githubusercontent.com/u/37784886"],
  },
  features: {
    analytics: true,
  },
});

const queryClient = new QueryClient();

export const CustomRainbowKitProvider = ({ children }: { children: ReactNode }) => {
  return (
    <WagmiProvider config={wagmiAdapter.wagmiConfig}>
      <QueryClientProvider client={queryClient}>
        {children}
      </QueryClientProvider>
    </WagmiProvider>
  );
};

// export default CustomRainbowKitProvider;