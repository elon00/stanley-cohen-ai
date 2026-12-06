import LeanVerify.Invariants
namespace LeanVerify
theorem stanley_cohen_ai_curve_price_nonzero (supply : Nat) :
    stanley_cohen_aiCurvePrice supply > 0 := by
  unfold stanley_cohen_aiCurvePrice stanley_cohen_aiInitialPrice
  omega

theorem stanley_cohen_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : stanley_cohen_aiDisburse st caller amt = none := by
  simp [stanley_cohen_aiDisburse, hAuth]

theorem stanley_cohen_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : stanley_cohen_aiDisburse st caller amt = none := by
  unfold stanley_cohen_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
