import Mathlib.Data.Fintype.Perm
import Mathlib.SetTheory.Cardinal.NatCard

/-- An internal position whose value is larger than both adjacent values. -/
private def orderedPinnacleAt {n : ℕ} (π : Equiv.Perm (Fin n)) (j : Fin n) : Prop :=
  ∃ l r : Fin n, l.val + 1 = j.val ∧ j.val + 1 = r.val ∧ π l < π j ∧ π r < π j

/-- The pinnacle values in increasing order of position. -/
noncomputable def orderedPinnacleWord {n : ℕ} (π : Equiv.Perm (Fin n)) : List (Fin n) := by
  classical
  exact ((List.finRange n).filter fun j => decide (orderedPinnacleAt π j)).map π

/-- Count permutations of size n with the given ordered word of one-based labels. -/
noncomputable def orderedPinnacleCount (n : ℕ) (σ : List ℕ) : ℕ :=
  Nat.card {π : Equiv.Perm (Fin n) // (orderedPinnacleWord π).map (fun v => v.val + 1) = σ}

/-- Liang and Sagan, Question 8.6(b), with sizes starting at zero and the empty word allowed. -/
def wishpool_target_prop : Prop :=
  ∀ σ : List ℕ, σ.Nodup → (∀ a ∈ σ, 0 < a) →
    ∀ n : ℕ, 1 ≤ n → orderedPinnacleCount n σ ^ 2 ≥
      orderedPinnacleCount (n - 1) σ * orderedPinnacleCount (n + 1) σ
