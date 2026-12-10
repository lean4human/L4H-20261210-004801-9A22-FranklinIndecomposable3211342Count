import Mathlib

def Franklin3211342.isIndecomposable (p : List ℕ) : Prop :=
  ∀ i, 1 ≤ i → i < p.length → ¬ (p.take i).Perm (List.range' 1 i)

def Franklin3211342.occurs (pattern p : List ℕ) : Prop :=
  let k := pattern.foldr max 0
  ∃ x : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < k → x i < x (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ k → x i ∈ p) ∧
    (pattern.map x).Sublist p

def Franklin3211342.inversions (p : List ℕ) : ℕ :=
  ((List.range p.length).map fun i =>
    ((List.range p.length).filter fun j => decide (i < j ∧ p.getD j 0 < p.getD i 0)).length).sum

def Franklin3211342.avoiders (k : ℕ) : Set (List ℕ) :=
  {p | ∃ n, 1 ≤ n ∧ p.Perm (List.range' 1 n) ∧ Franklin3211342.isIndecomposable p ∧
    Franklin3211342.inversions p = k ∧
    ¬ Franklin3211342.occurs [3, 2, 1] p ∧
    ¬ Franklin3211342.occurs [1, 3, 4, 2] p}

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, (Franklin3211342.avoiders k).ncard = k * (k + 1) / 2 + 1
