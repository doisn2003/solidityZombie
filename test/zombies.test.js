const { expect } = require("chai");
const hre = require("hardhat");

describe("zombieFactory contract", function () {
     // 1. Fixture: Thiết lập môi trường deploy contract sạch sẽ
    async function deployZombieFactoryFixture() {
    // Lấy các ví giả lập từ mạng Hardhat
    const [owner, alice] = await hre.viem.getWalletClients();
    // Deploy contract ZombieFactory
    const zombieFactory = await hre.viem.deployContract("ZombieFactory");
    // Lấy public client để đọc dữ liệu từ blockchain
    const publicClient = await hre.viem.getPublicClient();
    return { zombieFactory, owner, alice, publicClient };
  }
})