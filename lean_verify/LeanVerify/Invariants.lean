import LeanVerify.Transitions
namespace LeanVerify
def synckit_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synckit_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
