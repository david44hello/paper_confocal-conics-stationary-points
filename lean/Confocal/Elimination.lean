/-
Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0.
-/
module
public import Confocal.Geometry
import Mathlib.Tactic
@[expose] public section
noncomputable section
namespace Confocal
def conic (p : Plane) : ℝ := minor₂^2*p.1^2 + p.2^2 - (axis₂*minor₂)^2
def along (z : Plane) (q : ℝ) : Plane :=
  ((firstPoint z).1 + q*(firstNormal z).1, (firstPoint z).2 + q*(firstNormal z).2)
def offset (z : Plane) : ℝ := det (firstNormal z) (secondNormal (firstPoint z))
def slope (z : Plane) : ℝ := (1-minor₂^2)*(firstNormal z).1*(firstNormal z).2
def parallelTest (z : Plane) : ℝ :=
  let m := slope z
  let k := offset z
  minor₂^2*(m*(firstPoint z).1-k*(firstNormal z).1)^2 +
    (m*(firstPoint z).2-k*(firstNormal z).2)^2 - (axis₂*minor₂*m)^2

theorem stationary_along_iff (z : Plane) (q : ℝ) (hz : z.1^2+z.2^2=1) :
    Stationary z (along z q) ↔ conic (along z q) = 0 ∧
      q * (offset z + slope z * q) = 0 := by
  unfold Stationary conic
  rw [and_iff_right hz, sub_eq_zero]
  apply and_congr_right
  intro _
  simp only [along, det, secondNormal, Prod.fst_sub, Prod.snd_sub, offset, slope]
  constructor
  · rintro ⟨_, h⟩
    linear_combination h
  · intro h
    constructor
    · ring
    · linear_combination h

theorem normal_nonzero (z : Plane) (hz : z.1^2+z.2^2=1) :
    (firstNormal z).1 ≠ 0 ∨ (firstNormal z).2 ≠ 0 := by
  by_contra! h
  rcases h with ⟨h,j⟩
  norm_num [firstNormal,rotate,tiltCos,tiltSin,minor₁] at h j
  have hx : z.1 = 0 := by linarith
  have hy : z.2 = 0 := by linarith
  simp [hx, hy] at hz

theorem stationary_has_normal (z p : Plane) (hp : Stationary z p) :
    ∃ q : ℝ, p = along z q := by
  have h := hp.2.2.1
  simp only [det, Prod.fst_sub, Prod.snd_sub] at h
  rcases normal_nonzero z hp.1 with hx | hy
  · refine ⟨(p.1-(firstPoint z).1)/(firstNormal z).1, Prod.ext ?_ ?_⟩
    · dsimp [along]; field_simp; ring
    · dsimp [along]; field_simp; linear_combination -h
  · refine ⟨(p.2-(firstPoint z).2)/(firstNormal z).2, Prod.ext ?_ ?_⟩
    · dsimp [along]; field_simp; linear_combination h
    · dsimp [along]; field_simp; ring

theorem parallel_identity (z : Plane) (q : ℝ) (hq : offset z + slope z * q = 0) :
    parallelTest z = (slope z)^2 * conic (along z q) := by
  have h : offset z = -(slope z * q) := by linarith
  unfold parallelTest
  rw [h]
  simp only [along, conic]
  ring

def chart (t : ℝ) : Plane := ((1-t^2)/(1+t^2), 2*t/(1+t^2))

theorem chart_unit (t : ℝ) : (chart t).1^2+(chart t).2^2=1 := by
  have h : 0 < 1+t^2 := by positivity
  dsimp [chart]
  field_simp
  ring

theorem chart_inverse (t : ℝ) : (chart t).2/(1+(chart t).1) = t := by
  have h : 0 < 1+t^2 := by positivity
  dsimp [chart]
  field_simp
  nlinarith

theorem chart_covers (z : Plane) (hz : z.1^2+z.2^2=1) :
    z = (-1,0) ∨ ∃ t : ℝ, z = chart t := by
  by_cases h : z.1 = -1
  · exact Or.inl (Prod.ext h (by dsimp; nlinarith))
  · right
    have hn : 1+z.1 ≠ 0 := by intro e; apply h; linarith
    have hp : 0 < 1+(z.2/(1+z.1))^2 := by positivity
    refine ⟨z.2/(1+z.1), Prod.ext ?_ ?_⟩ <;> dsimp [chart] <;>
      field_simp <;> first | linear_combination z.1 * hz + hz | linear_combination z.2 * hz

theorem pole_excluded (p : Plane) : ¬Stationary (-1,0) p := by
  intro hp
  obtain ⟨q,rfl⟩ := stationary_has_normal _ _ hp
  obtain ⟨hc,hq⟩ := (stationary_along_iff _ _ hp.1).mp hp
  rcases mul_eq_zero.mp hq with rfl | h
  · norm_num [conic,along,firstPoint,firstNormal,rotate,axis₂,ecc₁,ecc₂,
      minor₁,minor₂,tiltCos,tiltSin] at hc
  · have he := parallel_identity _ _ h
    rw [hc,mul_zero] at he
    norm_num [parallelTest,slope,offset,det,secondNormal,firstPoint,firstNormal,rotate,
      axis₂,ecc₁,ecc₂,minor₁,minor₂,tiltCos,tiltSin] at he
end Confocal
