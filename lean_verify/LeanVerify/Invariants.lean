import LeanVerify.Transitions
namespace LeanVerify
def genpack_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= genpack_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
