import LeanVerify.Transitions
namespace LeanVerify
def drivezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= drivezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
