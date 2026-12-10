import Mathlib

def Franklin3211342.isIndecomposable (p : List ℕ) : Prop :=
  ∀ cut : ℕ, 0 < cut → cut < p.length →
    ∃ i : ℕ, i < cut ∧ ∃ j : ℕ, cut ≤ j ∧ j < p.length ∧
      p.getD i 0 > p.getD j 0

def Franklin3211342.occurs (pattern p : List ℕ) : Prop :=
  let ranks := pattern.foldr max 0
  ∃ value : ℕ → ℕ,
    (∀ r : ℕ, 1 ≤ r → r < ranks → value r < value (r + 1)) ∧
    (∀ r : ℕ, 1 ≤ r → r ≤ ranks → value r ∈ p) ∧
    (pattern.map value).Sublist p

def Franklin3211342.inversions (p : List ℕ) : ℕ :=
  (p.enum.flatMap (fun x =>
    (p.drop (x.1 + 1)).filter (fun y => y < x.2))).length

def Franklin3211342.avoiders (k : ℕ) : Set (List ℕ) :=
  {p |
    p.Perm (List.range' 1 p.length) ∧
    Franklin3211342.isIndecomposable p ∧
    Franklin3211342.inversions p = k ∧
    ¬ Franklin3211342.occurs [3, 2, 1] p ∧
    ¬ Franklin3211342.occurs [1, 3, 4, 2] p}

def wishpool_target_prop : Prop :=
  ∀ k : ℕ,
    (Franklin3211342.avoiders k).ncard = k * (k + 1) / 2 + 1
