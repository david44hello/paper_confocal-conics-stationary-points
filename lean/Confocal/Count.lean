/-
Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0.
-/
module
public import Confocal.Factors
public import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic
@[expose] public section
noncomputable section
namespace Confocal
open Polynomial Set

def eliminant {R : Type*} [Ring R] (t : R) : R := crossPoly t * normalPoly t

def cuts : Fin 13 → ℚ :=
  ![-300,-100,-10,-4,-1,-1/10,157/1000000,1/100,1,2,10,100,3000000]

theorem ordered_cuts : StrictMono cuts := by
  apply Fin.strictMono_iff_lt_succ.mpr
  decide +kernel

theorem alternating_signs : ∀ i : Fin 12,
    eliminant (cuts i.castSucc) * eliminant (cuts i.succ) < 0 := by
  decide +kernel

theorem isolating_root (i : Fin 12) :
    ∃ t : ℝ, ((cuts i.castSucc : ℝ) < t ∧ t < (cuts i.succ : ℝ)) ∧ eliminant t = 0 := by
  have lift_eval (r : ℚ) : ((eliminant r : ℚ) : ℝ) = eliminant (r : ℝ) := by
    simp [eliminant,crossPoly,normalPoly]
  have hsign : eliminant (cuts i.castSucc : ℝ) * eliminant (cuts i.succ : ℝ) < 0 := by
    rw [← lift_eval,← lift_eval]; exact_mod_cast alternating_signs i
  have hab : (cuts i.castSucc : ℝ) ≤ (cuts i.succ : ℝ) := by
    exact_mod_cast (ordered_cuts (Fin.castSucc_lt_succ (i := i))).le
  have hc : Continuous (eliminant : ℝ → ℝ) := by unfold eliminant crossPoly normalPoly; fun_prop
  rcases mul_neg_iff.mp hsign with h | h
  · exact intermediate_value_Ioo' hab hc.continuousOn ⟨h.2,h.1⟩
  · exact intermediate_value_Ioo hab hc.continuousOn ⟨h.1,h.2⟩

theorem twelve_roots : {t : ℝ | eliminant t = 0}.ncard = 12 := by
  classical
  let P : ℝ[X] := eliminant X
  have he (t : ℝ) : P.eval t = eliminant t := by
    simp [P,eliminant,crossPoly,normalPoly]
  have hn : P ≠ 0 := by
    intro e
    have h := he 0
    rw [e,eval_zero] at h
    norm_num [eliminant,crossPoly,normalPoly] at h
  have hd : P.natDegree ≤ 12 := by unfold P eliminant crossPoly normalPoly; compute_degree
  have hs : {t : ℝ | eliminant t = 0} = (P.roots.toFinset : Set ℝ) := by
    ext t
    simp [Polynomial.mem_roots hn, Polynomial.IsRoot, he]
  rw [hs, Set.ncard_coe_finset]
  apply Nat.le_antisymm ((Multiset.toFinset_card_le _).trans ((card_roots' P).trans hd))
  choose f hf using isolating_root
  have hm : StrictMono f := by
    intro i j hij
    have h : i.succ ≤ j.castSucc := Nat.succ_le_of_lt hij
    exact (hf i).1.2.trans_le ((by exact_mod_cast ordered_cuts.monotone h :
      (cuts i.succ : ℝ) ≤ (cuts j.castSucc : ℝ)).trans (hf j).1.1.le)
  calc
    12 = (Finset.univ.image f).card := by rw [Finset.card_image_of_injective _ hm.injective]; simp
    _ ≤ P.roots.toFinset.card := by
      apply Finset.card_le_card
      intro t ht
      obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp ht
      simpa [Polynomial.mem_roots hn, Polynomial.IsRoot, he] using (hf i).2
end Confocal
