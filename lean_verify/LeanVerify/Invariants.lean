import LeanVerify.Transitions
namespace LeanVerify
def indexxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= indexxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
