-- Grounded in david-wagner-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def david_wagner_aiUnitCostWei : Nat := 1
def david_wagner_aiMaxCap : Nat := 10000
def david_wagner_aiDecimals : Nat := 9
inductive DavidWagnerAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
