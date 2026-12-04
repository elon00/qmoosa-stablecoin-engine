import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_stablecoin_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_stablecoin_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
