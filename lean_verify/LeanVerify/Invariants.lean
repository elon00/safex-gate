import LeanVerify.Transitions
namespace LeanVerify
def safex_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= safex_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
