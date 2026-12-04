-- Grounded in schro (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def schroUnitCostWei : Nat := 1
def schroMaxCap : Nat := 10000
def schroDecimals : Nat := 9
inductive SchroErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
