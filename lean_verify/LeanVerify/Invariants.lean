import LeanVerify.Transitions
namespace LeanVerify
def aurum_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aurum_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
