import LeanVerify.Invariants
namespace LeanVerify
theorem bahrain_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : bahrain_sovereign_aiExecute st n c sig = none := by
  simp [bahrain_sovereign_aiExecute, hP]

theorem bahrain_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    bahrain_sovereign_aiExecute st n c false = none := by
  simp [bahrain_sovereign_aiExecute]

theorem bahrain_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : bahrain_sovereign_aiExecute st n c sig = none := by
  unfold bahrain_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
