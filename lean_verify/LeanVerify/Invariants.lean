import LeanVerify.Transitions
namespace LeanVerify
def schroSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= schroMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
