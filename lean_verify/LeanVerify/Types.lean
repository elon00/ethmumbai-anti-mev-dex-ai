-- Grounded in ethmumbai-anti-mev-dex-ai (contracts/EMDEXProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_anti_mev_dex_aiUnitCostWei : Nat := 100000
def ethmumbai_anti_mev_dex_aiMaxCap : Nat := 10000
def ethmumbai_anti_mev_dex_aiDecimals : Nat := 9
inductive EthmumbaiAntiMevDexAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
