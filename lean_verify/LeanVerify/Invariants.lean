import LeanVerify.Transitions
namespace LeanVerify
def socgate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= socgate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
