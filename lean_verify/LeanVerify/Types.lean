-- Grounded in tipper-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tipper_kitUnitCostWei : Nat := 100000
def tipper_kitMaxCap : Nat := 10000
def tipper_kitDecimals : Nat := 18
inductive TipperKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
