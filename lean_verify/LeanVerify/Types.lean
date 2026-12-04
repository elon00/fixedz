-- Grounded in fixedz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fixedzUnitCostWei : Nat := 1
def fixedzMaxCap : Nat := 10000
def fixedzDecimals : Nat := 9
inductive FixedzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
