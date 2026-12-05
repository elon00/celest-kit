-- Grounded in celest-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def celest_kitUnitCostWei : Nat := 100000
def celest_kitMaxCap : Nat := 10000
def celest_kitDecimals : Nat := 18
inductive CelestKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
