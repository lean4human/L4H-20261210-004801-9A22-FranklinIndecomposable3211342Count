-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Combinatorics.IndecomposableInversion.FranklinInversion

open D5.S3.Combinatorics
open D5.S3.Combinatorics.IndecomposableInversion

private theorem franklin_occurs_iff (pattern p : List ℕ) :
    Nonnesting.NonnestingDefs.Occurs pattern p ↔ Franklin3211342.occurs pattern p := by
  unfold Nonnesting.NonnestingDefs.Occurs ArrowWilfDefs.Contains
    Nonnesting.NonnestingDefs.letters Franklin3211342.occurs
  constructor
  · rintro ⟨values, increasing, mem, sublist, _⟩
    exact ⟨values, increasing, mem, sublist⟩
  · rintro ⟨values, increasing, mem, sublist⟩
    refine ⟨values, increasing, mem, sublist, ?_⟩
    intro arrow hArrow
    simp at hArrow

private theorem franklin_avoiders_eq (k : ℕ) :
    FranklinInversionDefs.avoiders k = Franklin3211342.avoiders k := by
  apply Set.ext
  intro p
  simp only [FranklinInversionDefs.avoiders, Franklin3211342.avoiders, Set.mem_setOf_eq,
    FranklinInversionDefs.Indecomposable, Franklin3211342.isIndecomposable,
    FranklinInversionDefs.inv, Franklin3211342.inversions, franklin_occurs_iff]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [FranklinInversionDefs.claim, wishpool_target_prop, franklin_avoiders_eq]
    using FranklinInversion.result
