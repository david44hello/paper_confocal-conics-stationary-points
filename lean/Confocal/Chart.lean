/-
Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0.
-/
module
public import Confocal.Factors
import Mathlib.Tactic
@[expose] public section
noncomputable section
namespace Confocal
def dx (t : ℝ) := 1+t^2
def ax (t : ℝ) := tiltCos*(1-t^2-ecc₁*dx t) + tiltSin*minor₁*(2*t) + axis₂*ecc₂*dx t
def ay (t : ℝ) := -tiltSin*(1-t^2-ecc₁*dx t) + tiltCos*minor₁*(2*t)
def nx (t : ℝ) := tiltCos*minor₁*(1-t^2) + tiltSin*(2*t)
def ny (t : ℝ) := -tiltSin*minor₁*(1-t^2) + tiltCos*(2*t)
def km (t : ℝ) := nx t * ay t - minor₂^2 * ny t * ax t
def mm (t : ℝ) := (1-minor₂^2)*nx t*ny t

theorem dx_pos (t : ℝ) : 0 < dx t := by unfold dx; positivity

theorem chart_data (t : ℝ) :
    firstPoint (chart t) = (ax t / dx t, ay t / dx t) ∧
    firstNormal (chart t) = (nx t / dx t, ny t / dx t) := by
  have hd := (dx_pos t).ne'
  change 1+t^2 ≠ 0 at hd
  constructor <;> apply Prod.ext <;>
    dsimp [firstPoint, firstNormal, chart, rotate, ax, ay, nx, ny, dx] <;>
    field_simp

theorem scale_data (t : ℝ) :
    offset (chart t) = km t/(dx t)^2 ∧ slope (chart t) = mm t/(dx t)^2 := by
  have hd := (dx_pos t).ne'
  obtain ⟨hp,hn⟩ := chart_data t
  dsimp only [offset,slope,det,secondNormal]
  rw [hp,hn]
  constructor <;> dsimp [km,mm] <;> field_simp

theorem cross_characterization (t : ℝ) :
    conic (firstPoint (chart t)) = 0 ↔ crossPoly t = 0 := by
  have hd := (dx_pos t).ne'
  have h : conic (firstPoint (chart t)) * (dx t)^2 =
      (64/1559084206474096657411849) * crossPoly t *
      (312115569515*t^2-48518400*t+819400871) := by
    rw [conic,(chart_data t).1]
    dsimp only
    field_simp
    unfold ax ay dx crossPoly axis₂ ecc₁ minor₁ ecc₂ minor₂ tiltCos tiltSin
    ring
  have pos : 0 < 312115569515*t^2-48518400*t+819400871 := by
    nlinarith [sq_nonneg (t-1/10000),sq_nonneg t]
  constructor
  · intro e
    rw [e,zero_mul] at h
    rcases mul_eq_zero.mp h.symm with eq | eq
    · exact (mul_eq_zero.mp eq).resolve_left (by norm_num)
    · exact (pos.ne' eq).elim
  · intro e
    rw [e,mul_zero,zero_mul] at h
    exact (mul_eq_zero.mp h).resolve_right (pow_ne_zero _ hd)

theorem parallel_characterization (t : ℝ) :
    parallelTest (chart t) = 0 ↔ normalPoly t = 0 := by
  have hd := (dx_pos t).ne'
  obtain ⟨hp,hn⟩ := chart_data t
  obtain ⟨hk,hm⟩ := scale_data t
  have h : parallelTest (chart t) * (dx t)^6 =
      (163831808102400/7284512177816635690878628063325539371876010497473) *
      (40000*t^2+1) * normalPoly t := by
    unfold parallelTest
    rw [hp,hn,hk,hm]
    dsimp only
    field_simp
    unfold km mm ax ay nx ny dx normalPoly axis₂ ecc₁ minor₁ ecc₂ minor₂ tiltCos tiltSin
    ring
  have pos : 0 < (163831808102400/7284512177816635690878628063325539371876010497473 : ℝ) *
      (40000*t^2+1) := by positivity
  constructor
  · intro e
    rw [e,zero_mul] at h
    exact (mul_eq_zero.mp h.symm).resolve_left pos.ne'
  · intro e
    rw [e,mul_zero] at h
    exact (mul_eq_zero.mp h).resolve_right (pow_ne_zero _ hd)

theorem slope_at_normal_root (t : ℝ) (ht : normalPoly t = 0) : slope (chart t) ≠ 0 := by
  intro h
  have eq : mm t * 332214831978286097893 = slopePoly t := by
    unfold mm nx ny slopePoly minor₁ minor₂ tiltCos tiltSin
    ring
  rw [(scale_data t).2] at h
  have hz := (div_eq_zero_iff.mp h).resolve_right (pow_ne_zero _ (dx_pos t).ne')
  exact normal_slope_disjoint t ht (by rw [← eq,hz,zero_mul])
end Confocal
