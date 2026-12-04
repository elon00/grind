-- Grounded in grind (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def grindUnitCostWei : Nat := 1
def grindMaxCap : Nat := 10000
def grindDecimals : Nat := 9
inductive GrindErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
