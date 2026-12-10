import Mathlib

def GreathouseA359506Target.HasZeroXorSequence (n m : ℕ) : Prop :=
  ∃ bs : List ℕ,
    bs.Pairwise (· < ·) ∧
      bs ≠ [] ∧
      bs.headD 0 = n ∧
      bs.getLastD 0 = m ∧
      List.foldr (fun a b => a ^^^ b) 0 bs = 0

def GreathouseA359506Target.IsLeastEnder (n m : ℕ) : Prop :=
  GreathouseA359506Target.HasZeroXorSequence n m ∧
    ∀ m' : ℕ, GreathouseA359506Target.HasZeroXorSequence n m' → m ≤ m'

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∃ m : ℕ,
    GreathouseA359506Target.IsLeastEnder n m ∧ 3 * m ≤ 5 * (n + 1)
