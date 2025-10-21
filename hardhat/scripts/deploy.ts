import { ethers } from "hardhat";

async function deploy() {
    const [owner, ...others] = await ethers.getSigners();
    const contract = await ethers.getContractFactory("ERC20");
    
    const gerda = await contract.deploy(100000, "GerdaCoin", 12, "GERDA");
    const krendel = await contract.deploy(150000, "KrendelCoin", 12, "KRENDEL");
    const rtk = await contract.deploy(300000, "RTKCoin", 12, "RTK");
    const profi = await contract.deploy(0, "Professional", 12, "PROFI");
}

deploy().catch((error) => {
    console.error(error);
    process.exit(1);
});