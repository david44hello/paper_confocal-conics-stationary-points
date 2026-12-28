/-
Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0.
-/
module
public import Confocal.Witness
import Mathlib.Tactic
@[expose] public section
noncomputable section
namespace Confocal
open Polynomial Set

private theorem root_finset (P : ℝ[X]) (h : P ≠ 0) :
    {t : ℝ | P.eval t = 0} = (P.roots.toFinset : Set ℝ) := by
  ext t; simp [mem_roots h,IsRoot]

/-- The eliminant has only simple real roots. This concerns algebraic
root multiplicity in one variable. -/
theorem simple_roots : (eliminant (X : ℝ[X])).roots.Nodup := by
  let P : ℝ[X] := eliminant X
  have he (t : ℝ) : P.eval t = eliminant t := by simp [P,eliminant,crossPoly,normalPoly]
  have hn : P ≠ 0 := by
    intro e; have h := he 0; rw [e,eval_zero] at h
    norm_num [eliminant,crossPoly,normalPoly] at h
  have h := twelve_roots
  simp_rw [← he] at h
  rw [root_finset _ hn,ncard_coe_finset] at h
  have hd : P.natDegree ≤ 12 := by unfold P eliminant crossPoly normalPoly; compute_degree
  apply Multiset.toFinset_card_eq_card_iff_nodup.mp
  exact Nat.le_antisymm (Multiset.toFinset_card_le _) (h ▸ (card_roots' P).trans hd)

theorem branch_counts :
    {t : ℝ | crossPoly t = 0}.ncard = 2 ∧ {t : ℝ | normalPoly t = 0}.ncard = 10 := by
  let Q : ℝ[X] := crossPoly X
  let H : ℝ[X] := normalPoly X
  have eq (t : ℝ) : Q.eval t = crossPoly t := by simp [Q,crossPoly]
  have eh (t : ℝ) : H.eval t = normalPoly t := by simp [H,normalPoly]
  have qn : Q ≠ 0 := by
    intro e; have h := eq 0; rw [e,eval_zero] at h; norm_num [crossPoly] at h
  have hn : H ≠ 0 := by
    intro e; have h := eh 0; rw [e,eval_zero] at h; norm_num [normalPoly] at h
  have u : {t : ℝ | eliminant t = 0} =
      {t : ℝ | crossPoly t = 0} ∪ {t : ℝ | normalPoly t = 0} := by ext; simp [eliminant]
  have dj : Disjoint {t : ℝ | crossPoly t = 0} {t : ℝ | normalPoly t = 0} :=
    Set.disjoint_left.mpr (fun {_} hc hn => factors_disjoint _ hc hn)
  have h := twelve_roots
  rw [u] at h
  simp_rw [← eq,← eh] at h dj ⊢
  rw [root_finset _ qn,root_finset _ hn] at h dj ⊢
  rw [ncard_union_eq dj (Finset.finite_toSet _) (Finset.finite_toSet _)] at h
  simp only [ncard_coe_finset] at h ⊢
  have dq : Q.natDegree ≤ 2 := by unfold Q crossPoly; compute_degree
  have dh : H.natDegree ≤ 10 := by unfold H normalPoly; compute_degree
  have bq := (Multiset.toFinset_card_le _).trans ((card_roots' Q).trans dq)
  have bh := (Multiset.toFinset_card_le _).trans ((card_roots' H).trans dh)
  omega
end Confocal
