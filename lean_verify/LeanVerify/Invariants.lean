import LeanVerify.Transitions
namespace LeanVerify
def celest_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= celest_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
