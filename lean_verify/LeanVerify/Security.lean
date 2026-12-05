import LeanVerify.Invariants
namespace LeanVerify
theorem leslie_lamport_ai_curve_price_nonzero (supply : Nat) :
    leslie_lamport_aiCurvePrice supply > 0 := by
  unfold leslie_lamport_aiCurvePrice leslie_lamport_aiInitialPrice
  omega

theorem leslie_lamport_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : leslie_lamport_aiDisburse st caller amt = none := by
  simp [leslie_lamport_aiDisburse, hAuth]

theorem leslie_lamport_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : leslie_lamport_aiDisburse st caller amt = none := by
  unfold leslie_lamport_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
