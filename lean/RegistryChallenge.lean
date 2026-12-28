/-
Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0.
-/
module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Set.Card
@[expose] public section
namespace Confocal
noncomputable section
abbrev Plane := ℝ × ℝ
def ecc₁ : ℝ := 39999 / 40001
def minor₁ : ℝ := 400 / 40001
def ecc₂ : ℝ := 399 / 401
def minor₂ : ℝ := 40 / 401
def axis₂ : ℝ := 21 * ecc₁ / (20 * ecc₂)
def tiltCos : ℝ := 4095 / 4097
def tiltSin : ℝ := 128 / 4097

/-- Rotate into the principal-axis frame of the second ellipse. -/
def rotate (x y : ℝ) : Plane :=
  (tiltCos*x + tiltSin*y, -tiltSin*x + tiltCos*y)

/-- With the focus as origin, the first orbit is (cos u - e₁, β₁ sin u).
Here both points are expressed relative to the second ellipse's center. -/
def firstPoint (z : Plane) : Plane :=
  let r := rotate (z.1 - ecc₁) (minor₁*z.2)
  (r.1 + axis₂*ecc₂, r.2)

def firstNormal (z : Plane) : Plane := rotate (minor₁*z.1) z.2
def secondNormal (p : Plane) : Plane := (minor₂^2*p.1, p.2)
def det (a b : Plane) : ℝ := a.1*b.2 - a.2*b.1

/-- The first entry is the cosine/sine of the first eccentric anomaly.
The second is a point on the other ellipse. A stationary chord is
orthogonal to both tangents, including the zero chord at an intersection. -/
def Stationary (z p : Plane) : Prop :=
  z.1^2 + z.2^2 = 1 ∧ minor₂^2*p.1^2 + p.2^2 = (axis₂*minor₂)^2 ∧
  det (p - firstPoint z) (firstNormal z) = 0 ∧
  det (p - firstPoint z) (secondNormal p) = 0

/-- The ellipses in the explicit rational example in Theorem 1.1 have exactly
twelve distinct real stationary pairs on the product of the two whole orbits. -/
theorem twelve_stationary :
    {x : Plane × Plane | Stationary x.1 x.2}.ncard = 12 := by
  sorry
end
end Confocal
