import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_anti_mev_dex_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_anti_mev_dex_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
