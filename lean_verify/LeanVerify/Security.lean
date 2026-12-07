import LeanVerify.Invariants
namespace LeanVerify
theorem peru_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : peru_sovereign_aiExecute st n c sig = none := by
  simp [peru_sovereign_aiExecute, hP]

theorem peru_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    peru_sovereign_aiExecute st n c false = none := by
  simp [peru_sovereign_aiExecute]

theorem peru_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : peru_sovereign_aiExecute st n c sig = none := by
  unfold peru_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
