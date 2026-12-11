import Mathlib

def wishpool_target_prop : Prop :=
  let bill := fun (K carry a : ℝ) (reset : Bool) =>
    carry + a + (if reset then K else 0)
  let nextCarry := fun (carry a : ℝ) (reset : Bool) =>
    if reset then 0 else carry + a
  let sessionCost := fun (K : ℝ) (xs : List ℝ) (first : Bool) (rs : List Bool) =>
    bill K 0 0 first +
      (xs.zip rs).foldr
        (fun (step : ℝ × Bool) (tail : ℝ → ℝ) (carry : ℝ) =>
          bill K carry step.1 step.2 + tail (nextCarry carry step.1 step.2))
        (fun _ : ℝ => 0) 0
  let actions := fun (rule : List ℝ → Bool) (xs : List ℝ) =>
    List.ofFn fun i : Fin xs.length => rule (xs.take (i.val + 1))
  let atMostTwoRuns := fun (xs : List ℝ) =>
    ∃ (a b : ℝ) (m n : ℕ), xs = List.replicate m a ++ List.replicate n b
  ∃ c : ℝ, 1 ≤ c ∧ ∀ K : ℝ, 0 < K →
    ∃ rule : List ℝ → Bool,
      ∀ (xs : List ℝ), (∀ a ∈ xs, 0 ≤ a) →
      ∀ (first : Bool) (rs : List Bool), rs.length = xs.length →
        let online := sessionCost K xs (rule []) (actions rule xs)
        let offline := sessionCost K xs first rs
        online ≤ c * offline ∧ (atMostTwoRuns xs → online ≤ offline + 2 * K)
