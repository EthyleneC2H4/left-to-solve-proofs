import BayBinary
import ArkValuation

/-! Projection to the quadratic factor at 2, with enough precision to divide by 4 repeatedly. -/
namespace A366724.Bay.Binary
open Elm

def A : ℤ := 2357607738
def B : ℤ := 2102301168
def M : ℤ := 465074887
def N : ℤ := 3981441552

def fst (a : Elm ℤ) := a.x+A*a.y
def snd (a : Elm ℤ) := a.z+B*a.y
def left (x y a b : ℤ) := x*a+M*y*b
def right (x y a b : ℤ) := x*b+y*a+N*y*b

theorem image1 (a b : Elm ℤ) :
    (2:ℤ)^32 ∣ fst (a*b)-left (fst a) (snd a) (fst b) (snd b) := by
  have u : (2:ℤ)^32 ∣ 412782+215*A-A*A-M*B*B := by decide
  have v : (2:ℤ)^32 ∣ 19286314+3343*A-M*B := by decide
  have w : (2:ℤ)^32 ∣ -143622885+386894*A-M := by decide
  obtain ⟨p,f⟩ := u
  obtain ⟨q,g⟩ := v
  obtain ⟨r,h⟩ := w
  refine ⟨p*a.y*b.y+q*(a.y*b.z+a.z*b.y)+r*a.z*b.z,?_⟩
  simp only [fst,snd,mul_def,prod,left]
  linear_combination a.y*b.y*f+(a.y*b.z+a.z*b.y)*g+a.z*b.z*h

theorem image2 (a b : Elm ℤ) :
    (2:ℤ)^32 ∣ snd (a*b)-right (fst a) (snd a) (fst b) (snd b) := by
  have u : (2:ℤ)^32 ∣ 48+215*B-2*A*B-N*B*B := by decide
  have v : (2:ℤ)^32 ∣ -214+3343*B-A-N*B := by decide
  have w : (2:ℤ)^32 ∣ -3344+386894*B-N := by decide
  obtain ⟨p,f⟩ := u
  obtain ⟨q,g⟩ := v
  obtain ⟨r,h⟩ := w
  refine ⟨p*a.y*b.y+q*(a.y*b.z+a.z*b.y)+r*a.z*b.z,?_⟩
  simp only [fst,snd,mul_def,prod,right]
  linear_combination a.y*b.y*f+(a.y*b.z+a.z*b.y)*g+a.z*b.z*h

def Square (d u v : ℤ) : Prop :=
  ∃ x y : ℤ, d ∣ u-left x y x y ∧ d ∣ v-right x y x y

theorem image {a b : Elm ℤ} (e : ∃ c, a*b=c^2) :
    Square (2^32) (left (fst a) (snd a) (fst b) (snd b))
      (right (fst a) (snd a) (fst b) (snd b)) := by
  obtain ⟨c,h⟩ := e
  rw [sq] at h
  refine ⟨fst c,snd c,?_,?_⟩
  · have s := image1 a b
    rw [h] at s
    simpa only [sub_sub_sub_cancel_left] using dvd_sub (image1 c c) s
  have s := image2 a b
  rw [h] at s
  simpa only [sub_sub_sub_cancel_left] using dvd_sub (image2 c c) s

theorem parity {x y : ℤ} (h : 4 ∣ left x y x y) (k : 4 ∣ right x y x y) :
    2 ∣ x ∧ 2 ∣ y := by
  have test : ∀ u v : Fin 4, (u.val:ZMod 4)^2+465074887*v.val^2=0 →
      2*(u.val:ZMod 4)*v.val+3981441552*v.val^2=0 → u.val%2=0 ∧ v.val%2=0 := by
    decide +kernel
  have e := test ⟨(x%4).toNat,by omega⟩ ⟨(y%4).toNat,by omega⟩
  have a := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 4).mpr (by simpa using h : ((4:ℕ):ℤ) ∣ left x y x y)
  have b := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 4).mpr (by simpa using k : ((4:ℕ):ℤ) ∣ right x y x y)
  unfold left M at a
  unfold right N at b
  push_cast at a b
  simp only [← Int.cast_natCast (R:=ZMod 4),Int.toNat_of_nonneg (by omega : 0 ≤ x%4),
    Int.toNat_of_nonneg (by omega : 0 ≤ y%4)] at e
  rw [show (4:ℤ)=↑(4:ℕ) by rfl,ZMod.intCast_mod,ZMod.intCast_mod] at e
  obtain ⟨u,v⟩ := e (by linear_combination a) (by linear_combination b)
  omega

end A366724.Bay.Binary
#print axioms A366724.Bay.Binary.image
#print axioms A366724.Bay.Binary.parity
