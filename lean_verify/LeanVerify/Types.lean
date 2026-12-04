-- Grounded in multirisk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multiriskUnitCostWei : Nat := 100000
def multiriskMaxCap : Nat := 10000
def multiriskDecimals : Nat := 18
inductive MultiriskErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
