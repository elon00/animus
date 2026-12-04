-- Grounded in animus (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def animusUnitCostWei : Nat := 1
def animusMaxCap : Nat := 10000
def animusDecimals : Nat := 9
inductive AnimusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
