-- Grounded in automai (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def automaiUnitCostWei : Nat := 1
def automaiMaxCap : Nat := 10000
def automaiDecimals : Nat := 9
inductive AutomaiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
