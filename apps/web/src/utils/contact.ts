import { defineChain } from 'viem'

export const SomniaTestnet = defineChain({
    id: 50312,
    name: "Somnia Testnet",
    network: "Somnia Testnet",
    nativeCurrency: {
      decimals: 18,
      name: "Somnia",
      symbol: "STT",
    },
    rpcUrls: {
      default: {
        http: ["https://dream-rpc.somnia.network "],
      },
      public: {
        http: ["https://dream-rpc.somnia.network "],
      },
    },
    blockExplorers: {
      default: { name: "Block Explorer Url", url: "https://shannon-explorer.somnia.network/" },
    },
    testnet: true,
  });

export const BaseSepolia = defineChain({
    id: 84532,
    name: "Base Sepolia",
    network: "base-sepolia",
    nativeCurrency: {
      decimals: 18,
      name: "Sepolia Ether",
      symbol: "ETH",
    },
    rpcUrls: {
      default: {
        http: ["https://sepolia.base.org"],
      },
      public: {
        http: ["https://sepolia.base.org"],
      },
    },
    blockExplorers: {
      default: {
        name: "BaseScan",
        url: "https://sepolia.basescan.org"
      },
    },
    testnet: true,
  });