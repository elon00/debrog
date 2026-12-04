import LeanVerify.Transitions
namespace LeanVerify
def debrogSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= debrogMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
