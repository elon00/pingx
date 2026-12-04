import LeanVerify.Transitions
namespace LeanVerify
def pingxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pingxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
