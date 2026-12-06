-- Grounded in william-sanders-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def william_sanders_aiUnitCostWei : Nat := 1
def william_sanders_aiMaxCap : Nat := 10000
def william_sanders_aiDecimals : Nat := 9
inductive WilliamSandersAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
