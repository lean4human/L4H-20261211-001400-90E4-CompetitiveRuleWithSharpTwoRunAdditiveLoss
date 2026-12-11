-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.OnlineAlgorithms.SchiavoTwoRunRentOrBuy

private theorem schiavoComparatorCost_eq_foldr (K carry : ℝ)
    (steps : List (ℝ × Bool)) :
    GuardedRentOrBuy.comparatorCost K carry steps =
      steps.foldr
        (fun (step : ℝ × Bool) (tail : ℝ → ℝ) (o : ℝ) =>
          GuardedRentOrBuy.bill K o step.1 step.2 +
            tail (GuardedRentOrBuy.nextCarry o step.1 step.2))
        (fun _ : ℝ => 0) carry := by
  induction steps generalizing carry with
  | nil => rfl
  | cons step rest ih =>
    obtain ⟨a, reset⟩ := step
    simp only [GuardedRentOrBuy.comparatorCost, List.foldr_cons, ih]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, GuardedRentOrBuy.sessionCost, GuardedRentOrBuy.actions,
    GuardedRentOrBuy.AtMostTwoRuns, schiavoComparatorCost_eq_foldr,
    GuardedRentOrBuy.bill, GuardedRentOrBuy.nextCarry] using
    GuardedRentOrBuy.schiavo_section5b_third_question
