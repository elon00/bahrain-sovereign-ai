-- Grounded in bahrain-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def bahrain_sovereign_aiQuotaCap : Nat := 10000
def bahrain_sovereign_aiEpochUnit : Nat := 100000
inductive BahrainSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
