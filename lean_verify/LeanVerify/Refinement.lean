import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_anti_mev_dex_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_anti_mev_dex_aiMint ethmumbai_anti_mev_dex_aiInit 2 (2 * ethmumbai_anti_mev_dex_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_anti_mev_dex_aiMint { ethmumbai_anti_mev_dex_aiInit with locked := 2 } 1 ethmumbai_anti_mev_dex_aiUnitCostWei = none := by decide
example : ethmumbai_anti_mev_dex_aiAcceptOwner ethmumbai_anti_mev_dex_aiInit 0 = none := by decide
end LeanVerify
