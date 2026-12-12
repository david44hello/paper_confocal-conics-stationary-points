/-
Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0.
-/
module
public import Confocal.Chart
public import Confocal.Count
import Mathlib.Tactic
@[expose] public section
noncomputable section
namespace Confocal
open Set

def chordParameter (t : ℝ) : ℝ :=
  if crossPoly t = 0 then 0 else -offset (chart t) / slope (chart t)

def witnessPair (t : ℝ) : Plane × Plane := (chart t, along (chart t) (chordParameter t))

theorem witness_stationary (t : ℝ) (ht : eliminant t = 0) :
    Stationary (witnessPair t).1 (witnessPair t).2 := by
  apply (stationary_along_iff _ _ (chart_unit t)).mpr
  by_cases hc : crossPoly t = 0
  · simp only [chordParameter,ite_eq_left hc,zero_mul,and_true]
    simpa [along] using (cross_characterization t).mpr hc
  · have hn := (mul_eq_zero.mp ht).resolve_left hc
    have hm := slope_at_normal_root t hn
    simp only [chordParameter,ite_eq_right hc]
    have eq : offset (chart t) + slope (chart t) * (-offset (chart t) / slope (chart t)) = 0 := by
      field_simp; ring
    have e := parallel_identity _ _ eq
    rw [(parallel_characterization t).mpr hn] at e
    exact ⟨(mul_eq_zero.mp e.symm).resolve_left (pow_ne_zero _ hm), by rw [eq,mul_zero]⟩

theorem witness_complete (z p : Plane) (h : Stationary z p) :
    ∃ t : ℝ, eliminant t = 0 ∧ witnessPair t = (z,p) := by
  obtain hp | ⟨t,rfl⟩ := chart_covers z h.1
  · exact (pole_excluded _ (hp ▸ h)).elim
  obtain ⟨q,rfl⟩ := stationary_has_normal _ _ h
  obtain ⟨he, hq⟩ := (stationary_along_iff _ _ h.1).mp h
  rcases mul_eq_zero.mp hq with rfl | e
  · have hc := (cross_characterization t).mp (by simpa [along] using he)
    exact ⟨t,by simp [eliminant,hc],by simp [witnessPair,chordParameter,hc]⟩
  · have hp := parallel_identity _ _ e
    rw [he,mul_zero] at hp
    have hn := (parallel_characterization t).mp hp
    have hc : crossPoly t ≠ 0 := fun eq => factors_disjoint t eq hn
    have hm := slope_at_normal_root t hn
    have eq : -offset (chart t)/slope (chart t) = q := by
      apply (div_eq_iff hm).mpr
      linarith [mul_comm q (slope (chart t))]
    exact ⟨t,by simp [eliminant,hn],by simp [witnessPair,chordParameter,hc,eq]⟩

/-- The ellipses in the explicit rational example in Theorem 1.1 have exactly
twelve distinct real stationary pairs on the product of the two whole orbits. -/
theorem twelve_stationary :
    {x : Plane × Plane | Stationary x.1 x.2}.ncard = 12 := by
  have hi : Function.Injective witnessPair := by
    intro s t eq
    exact (chart_inverse s).symm.trans ((congrArg
      (fun p : Plane × Plane => p.1.2 / (1+p.1.1)) eq).trans (chart_inverse t))
  have he : witnessPair '' {t : ℝ | eliminant t = 0} =
      {x : Plane × Plane | Stationary x.1 x.2} := by
    ext ⟨z,p⟩
    constructor
    · rintro ⟨t,ht,h⟩
      exact h ▸ witness_stationary t ht
    · exact witness_complete z p
  rw [← he,Set.ncard_image_of_injective _ hi,twelve_roots]
end Confocal
