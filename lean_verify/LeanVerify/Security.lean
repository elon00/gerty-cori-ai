import LeanVerify.Invariants
namespace LeanVerify
theorem gerty_cori_ai_curve_price_nonzero (supply : Nat) :
    gerty_cori_aiCurvePrice supply > 0 := by
  unfold gerty_cori_aiCurvePrice gerty_cori_aiInitialPrice
  omega

theorem gerty_cori_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : gerty_cori_aiDisburse st caller amt = none := by
  simp [gerty_cori_aiDisburse, hAuth]

theorem gerty_cori_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : gerty_cori_aiDisburse st caller amt = none := by
  unfold gerty_cori_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
