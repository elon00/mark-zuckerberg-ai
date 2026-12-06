-- Grounded in mark-zuckerberg-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def mark_zuckerberg_aiUnitCostWei : Nat := 1
def mark_zuckerberg_aiMaxCap : Nat := 10000
def mark_zuckerberg_aiDecimals : Nat := 9
inductive MarkZuckerbergAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
