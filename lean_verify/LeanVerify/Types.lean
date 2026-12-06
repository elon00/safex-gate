-- Grounded in safex-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def safex_gateUnitCostWei : Nat := 100000
def safex_gateMaxCap : Nat := 10000
def safex_gateDecimals : Nat := 18
inductive SafexGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
