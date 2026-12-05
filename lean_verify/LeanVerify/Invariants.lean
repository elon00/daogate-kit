import LeanVerify.Transitions
namespace LeanVerify
def daogate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= daogate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
