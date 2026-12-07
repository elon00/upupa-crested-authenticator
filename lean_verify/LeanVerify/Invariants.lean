import LeanVerify.Transitions
namespace LeanVerify
def upupa_crested_authenticatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= upupa_crested_authenticatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
