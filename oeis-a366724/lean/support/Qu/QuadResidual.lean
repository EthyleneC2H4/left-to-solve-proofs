import QuadInterp

namespace A366724.Planes

def line (D a b c t : ℤ) := slice 1 D a b c 1 t 0 t

def normal {R : Type} [CommRing R] (D t : R) : Fourth R :=
  ⟨2*D^4,0,2*D^4*(6*t^2-58),0,0⟩

theorem standard {R : Type} [CommRing R] (D t : R) :
    slice 1 D (-D) (2*D) 0 1 t 0 t=normal D t := by
  simp only [slice,together,along,quartic,hessian,gradient,normal]
  congr 1 <;> ring

structure Near (n : ℕ) (D a b c : ℤ) : Prop where
  hd : P n ∣ a+D
  hv : P n ∣ b-2*D
  hc : P n ∣ c

variable {n : ℕ} {A D a b c t : ℤ}

theorem zpow : (A : ZMod (13^n))=0 ↔ P n ∣ A := by
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd,Nat.cast_pow,Nat.cast_ofNat]

theorem Near.normal_form (e : Near n D a b c) (t : ℤ) :
    promote (fun x : ℤ ↦ (x:ZMod (13^n))) (line D a b c t)=
      normal (D:ZMod (13^n)) t := by
  have x := zpow.mpr e.hd
  have y := zpow.mpr e.hv
  have z := zpow.mpr e.hc
  rw [Int.cast_add,add_eq_zero_iff_eq_neg] at x
  rw [Int.cast_sub,sub_eq_zero,Int.cast_mul,Int.cast_ofNat] at y
  rw [line,map_slice,x,y,z]
  push_cast
  exact standard _ _

structure Good (n : ℕ) (t : ℤ) (h : Fourth ℤ) : Prop where
  unit : (h.a:F) ≠ 0
  small : P n ∣ h.b
  middle : (h.c:F)=h.a*(factor t:F)
  low : P n ∣ h.d
  base : P n ∣ h.e

theorem Near.standard_at (e : Near n D a b c) (hn : 1 ≤ n)
    (dp : (D:F) ≠ 0) (t : ℤ) : Good n t (line D a b c t) := by
  have w := e.normal_form t
  have f : Near 1 D a b c :=
    ⟨(vanished _).mp (part hn e.hd),(vanished _).mp (part hn e.hv),
      (vanished _).mp (part hn e.hc)⟩
  have g : promote (fun k : ℤ ↦ (k:F)) (line D a b c t)=normal (D:F) t :=
    f.normal_form t
  have l : ((line D a b c t).a:F)=2*D^4 := congrArg Fourth.a g
  refine ⟨?_,zpow.mp (congrArg Fourth.b w),?_,
    zpow.mp (congrArg Fourth.d w),zpow.mp (congrArg Fourth.e w)⟩
  · rw [l]
    exact mul_ne_zero (by decide) (pow_ne_zero _ dp)
  have m := congrArg Fourth.c g
  rw [l,factor]
  push_cast
  exact m

end A366724.Planes
#print axioms A366724.Planes.Near.standard_at
