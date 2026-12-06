import LeanVerify.Invariants
namespace LeanVerify
theorem thales_of_miletus_ai_curve_price_nonzero (supply : Nat) :
    thales_of_miletus_aiCurvePrice supply > 0 := by
  unfold thales_of_miletus_aiCurvePrice thales_of_miletus_aiInitialPrice
  omega

theorem thales_of_miletus_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : thales_of_miletus_aiDisburse st caller amt = none := by
  simp [thales_of_miletus_aiDisburse, hAuth]

theorem thales_of_miletus_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : thales_of_miletus_aiDisburse st caller amt = none := by
  unfold thales_of_miletus_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
