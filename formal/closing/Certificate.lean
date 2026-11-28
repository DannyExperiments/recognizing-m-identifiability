import Mathlib.Data.Finset.Card
namespace ExactMatchingCut
open Finset
/-- Identify paths of the fixed matching by their distinct centers. L and R
are the centers whose left and right endpoints are retained. T is the set of
all common parents of the cut sides, which can include unused centers. -/
theorem retained_centers {α : Type*} [DecidableEq α] (paths L R T : Finset α) (h : α)
    (hl : L ⊆ paths) (hr : R ⊆ paths) (hc : L ∩ R ⊆ T)
    (cut : (T.erase h).card + paths.card < L.card + R.card) :
    L ∩ R = T ∧ h ∈ L ∩ R := by
  have hu : L ∪ R ⊆ paths := Finset.union_subset hl hr
  have hU := Finset.card_le_card hu
  have hI := Finset.card_le_card hc
  have hLR := Finset.card_union_add_card_inter L R
  by_cases hh : h ∈ T
  · have he := Finset.card_erase_add_one hh
    have eq : L ∩ R = T := Finset.eq_of_subset_of_card_le hc (by omega)
    exact ⟨eq,eq.symm ▸ hh⟩
  · rw [Finset.erase_eq_of_notMem hh] at cut
    omega
end ExactMatchingCut
#print axioms ExactMatchingCut.retained_centers
