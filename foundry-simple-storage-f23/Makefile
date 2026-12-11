-include .env

deploy-local:
	forge script script/DeploySimpleStorage.s.sol:DeploySimpleStorage \
		--rpc-url http://127.0.0.1:8545 \
		--private-key $(PRIVATE_KEY) \
		--broadcast

deploy-sepolia:
	forge script script/DeploySimpleStorage.s.sol:DeploySimpleStorage \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--private-key $(PRIVATE_KEY) \
		--broadcast --verify

build:
	forge build

test:
	forge test

clean:
	forge clean