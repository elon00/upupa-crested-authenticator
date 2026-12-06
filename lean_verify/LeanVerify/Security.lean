import LeanVerify.Invariants
namespace LeanVerify
theorem upupa_crested_authenticator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : upupa_crested_authenticatorMint st amt val = none := by
  simp [upupa_crested_authenticatorMint, hLock]

theorem upupa_crested_authenticator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * upupa_crested_authenticatorUnitCostWei) : upupa_crested_authenticatorMint st amt val = none := by
  unfold upupa_crested_authenticatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem upupa_crested_authenticator_zero_owner_rejected (st : ContractState) :
    upupa_crested_authenticatorAcceptOwner st 0 = none := by
  simp [upupa_crested_authenticatorAcceptOwner]
end LeanVerify
