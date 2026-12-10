/-
Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0.
-/
module
public import Confocal.Geometry
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic
@[expose] public section
noncomputable section
namespace Confocal
open Real
def anomaly (u : ℝ) : Plane := (cos u,sin u)
def secondPoint (v : ℝ) : Plane := (axis₂*cos v,axis₂*minor₂*sin v)
def distanceSq (u v : ℝ) : ℝ :=
  ((secondPoint v).1-(firstPoint (anomaly u)).1)^2 +
  ((secondPoint v).2-(firstPoint (anomaly u)).2)^2

theorem orbit_parameters :
    ecc₁^2+minor₁^2=1 ∧ ecc₂^2+minor₂^2=1 ∧ tiltCos^2+tiltSin^2=1 ∧
    0 < minor₁ ∧ 0 < minor₂ ∧ 0 < axis₂ ∧ axis₂*ecc₂/ecc₁=21/20 := by
  norm_num [ecc₁,ecc₂,minor₁,minor₂,tiltCos,tiltSin,axis₂]

theorem first_partial (u v : ℝ) :
    HasDerivAt (fun x => distanceSq x v)
      (2*det (secondPoint v-firstPoint (anomaly u)) (firstNormal (anomaly u))) u := by
  have c := Real.hasDerivAt_cos u
  have s := Real.hasDerivAt_sin u
  have px := ((((c.sub_const ecc₁).const_mul tiltCos).add
    ((s.const_mul minor₁).const_mul tiltSin)).add_const (axis₂*ecc₂))
  have py := (((c.sub_const ecc₁).const_mul (-tiltSin)).add
    ((s.const_mul minor₁).const_mul tiltCos))
  convert ((px.const_sub (secondPoint v).1).pow 2).add
    ((py.const_sub (secondPoint v).2).pow 2) using 1
  · funext x; rfl
  · dsimp [det,firstPoint,firstNormal,rotate,anomaly,secondPoint]; ring

theorem second_partial (u v : ℝ) :
    HasDerivAt (distanceSq u)
      (-2/minor₂*det (secondPoint v-firstPoint (anomaly u)) (secondNormal (secondPoint v))) v := by
  have px := ((Real.hasDerivAt_cos v).const_mul axis₂).sub_const (firstPoint (anomaly u)).1
  have py := ((Real.hasDerivAt_sin v).const_mul (axis₂*minor₂)).sub_const (firstPoint (anomaly u)).2
  convert (px.pow 2).add (py.pow 2) using 1
  · funext x; rfl
  · dsimp [det,secondPoint,secondNormal]
    unfold minor₂
    ring

theorem stationary_iff_partials (u v : ℝ) :
    Stationary (anomaly u) (secondPoint v) ↔
      deriv (fun x => distanceSq x v) u = 0 ∧ deriv (distanceSq u) v = 0 := by
  rw [(first_partial u v).deriv,(second_partial u v).deriv]
  unfold Stationary
  have h₁ : (anomaly u).1^2+(anomaly u).2^2=1 := by
    simp [anomaly]
  have h₂ : minor₂^2*(secondPoint v).1^2+(secondPoint v).2^2=(axis₂*minor₂)^2 := by
    dsimp [secondPoint]
    linear_combination (axis₂*minor₂)^2 * Real.sin_sq_add_cos_sq v
  rw [and_iff_right h₁,and_iff_right h₂]
  simp [minor₂]
end Confocal
