import LeanVerify.Transitions
namespace LeanVerify
def compute_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compute_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
