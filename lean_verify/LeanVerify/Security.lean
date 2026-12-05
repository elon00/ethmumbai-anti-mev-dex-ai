import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_anti_mev_dex_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_anti_mev_dex_aiMint st amt val = none := by
  simp [ethmumbai_anti_mev_dex_aiMint, hLock]

theorem ethmumbai_anti_mev_dex_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_anti_mev_dex_aiUnitCostWei) : ethmumbai_anti_mev_dex_aiMint st amt val = none := by
  unfold ethmumbai_anti_mev_dex_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_anti_mev_dex_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_anti_mev_dex_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_anti_mev_dex_aiAcceptOwner]
end LeanVerify
