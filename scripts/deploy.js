const hre = require("hardhat");


async function main() {
const initial = 0; // start at 0
const Counter = await hre.ethers.getContractFactory("Counter");
const counter = await Counter.deploy(initial);
await counter.waitForDeployment();


const address = await counter.getAddress();
console.log("Counter deployed to:", address);
}


main()
.then(() => process.exit(0))
.catch((error) => { console.error(error); process.exit(1); });