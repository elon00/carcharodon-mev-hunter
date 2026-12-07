import LeanVerify.Transitions
namespace LeanVerify
def carcharodon_mev_hunterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= carcharodon_mev_hunterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
