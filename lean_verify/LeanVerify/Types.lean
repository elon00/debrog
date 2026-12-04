-- Grounded in debrog (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def debrogUnitCostWei : Nat := 1
def debrogMaxCap : Nat := 10000
def debrogDecimals : Nat := 9
inductive DebrogErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
