-- Grounded in reputex-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def reputex_kitUnitCostWei : Nat := 100000
def reputex_kitMaxCap : Nat := 10000
def reputex_kitDecimals : Nat := 18
inductive ReputexKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
