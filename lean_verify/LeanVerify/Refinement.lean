import LeanVerify.Correctness
namespace LeanVerify
def upupa_crested_authenticatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (upupa_crested_authenticatorMint upupa_crested_authenticatorInit 2 (2 * upupa_crested_authenticatorUnitCostWei)).isSome = true := by decide
example : upupa_crested_authenticatorMint { upupa_crested_authenticatorInit with locked := 2 } 1 upupa_crested_authenticatorUnitCostWei = none := by decide
example : upupa_crested_authenticatorAcceptOwner upupa_crested_authenticatorInit 0 = none := by decide
end LeanVerify
