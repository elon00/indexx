-- Grounded in indexx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def indexxUnitCostWei : Nat := 1
def indexxMaxCap : Nat := 10000
def indexxDecimals : Nat := 9
inductive IndexxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
