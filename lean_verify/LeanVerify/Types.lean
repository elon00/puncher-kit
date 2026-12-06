-- Grounded in puncher-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def puncher_kitUnitCostWei : Nat := 100000
def puncher_kitMaxCap : Nat := 10000
def puncher_kitDecimals : Nat := 18
inductive PuncherKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
