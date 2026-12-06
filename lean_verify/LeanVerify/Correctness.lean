import LeanVerify.Security
namespace LeanVerify
theorem upupa_crested_authenticator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : upupa_crested_authenticatorMint st amt val = some st') :
    st'.totalSupply <= upupa_crested_authenticatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold upupa_crested_authenticatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem upupa_crested_authenticator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : upupa_crested_authenticatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold upupa_crested_authenticatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
