-- Grounded in hashkey-oracle-ai (contracts/HKORACLEProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_oracle_aiUnitCostWei : Nat := 100000
def hashkey_oracle_aiMaxCap : Nat := 10000
def hashkey_oracle_aiDecimals : Nat := 9
inductive HashkeyOracleAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
