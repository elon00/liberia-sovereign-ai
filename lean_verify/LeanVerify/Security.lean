import LeanVerify.Invariants
namespace LeanVerify
theorem liberia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : liberia_sovereign_aiExecute st n c sig = none := by
  simp [liberia_sovereign_aiExecute, hP]

theorem liberia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    liberia_sovereign_aiExecute st n c false = none := by
  simp [liberia_sovereign_aiExecute]

theorem liberia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : liberia_sovereign_aiExecute st n c sig = none := by
  unfold liberia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
