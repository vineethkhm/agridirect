// scripts/deploy.js
import hre from "hardhat";

async function main() {
  console.log("Starting deployment...");

  // Get the contract factory
  const AgriSupplyChain = await hre.ethers.getContractFactory("AgriSupplyChain");

  // Deploy the contract
  const agri = await AgriSupplyChain.deploy();

  // Wait for deployment to finish
  await agri.waitForDeployment();

  console.log("AgriSupplyChain deployed to:", agri.target);
}

// Run the main function
main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
