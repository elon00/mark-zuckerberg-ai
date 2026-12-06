import LeanVerify.Transitions
namespace LeanVerify
def mark_zuckerberg_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mark_zuckerberg_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
