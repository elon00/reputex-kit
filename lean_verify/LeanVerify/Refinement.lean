import LeanVerify.Correctness
namespace LeanVerify
def reputex_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (reputex_kitMint reputex_kitInit 2 (2 * reputex_kitUnitCostWei)).isSome = true := by decide
example : reputex_kitMint { reputex_kitInit with locked := 2 } 1 reputex_kitUnitCostWei = none := by decide
example : reputex_kitAcceptOwner reputex_kitInit 0 = none := by decide
end LeanVerify
