-- Grounded in genpack-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def genpack_kitUnitCostWei : Nat := 100000
def genpack_kitMaxCap : Nat := 10000
def genpack_kitDecimals : Nat := 18
inductive GenpackKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
