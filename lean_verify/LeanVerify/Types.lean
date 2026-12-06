-- Grounded in stakegate-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stakegate_kitUnitCostWei : Nat := 100000
def stakegate_kitMaxCap : Nat := 10000
def stakegate_kitDecimals : Nat := 18
inductive StakegateKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
