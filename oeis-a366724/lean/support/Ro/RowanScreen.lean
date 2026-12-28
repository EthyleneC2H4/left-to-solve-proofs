import RowanAllowed

/- RowanRam64 -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {a b d : Elm ℤ} {x y z t : ℚ}

def s₃ (d : Elm ℤ) := d.x+42*d.y
def s₄ (d : Elm ℤ) := d.z+48*d.y

theorem third64 (d : Elm ℤ) : 64 ∣ s₃ (d^2)-(s₃ d^2+46*s₄ d^2) := by
  refine ⟨542665*d.y^2 + 673066*d.y*d.z + 2048209663*d.z^2,?_⟩
  rw [pow_two d];simp only [s₃,s₄,Elm.mul_def,Elm.prod];ring

theorem fourth64 (d : Elm ℤ) : 64 ∣ s₄ (d^2)-(2*s₃ d*s₄ d+6*s₄ d^2) := by
  refine ⟨1911*d.y^2+276200*d.y*d.z-8185607*d.z^2,?_⟩
  rw [pow_two d];simp only [s₃,s₄,Elm.mul_def,Elm.prod];ring

set_option maxHeartbeats 12000000 in
theorem test64 : ∀ i j : Fin 64, let t : ZMod 64 := i.val; let s : ZMod 64 := j.val;
    t^2+46*s^2=32 → 2*t*s+6*s^2≠0 := by decide +kernel

set_option maxHeartbeats 6000000 in
theorem test32 : ∀ i j : Fin 32, let t : ZMod 32 := i.val; let s : ZMod 32 := j.val;
    t^2+46*s^2=16 → 2*t*s+6*s^2≠16 := by decide +kernel

theorem modcheck {n : ℕ} {m k : ℤ} (z : (n:ℤ) ∣ 64)
    (e : (n:ℤ) ∣ s₃ (d^2)-m) (f : (n:ℤ) ∣ s₄ (d^2)-k) :
    let t : ZMod n := s₃ d
    let s : ZMod n := s₄ d
    t^2+46*s^2=(m:ZMod n) ∧
      2*t*s+6*s^2=(k:ZMod n) := by
  have w := (ZMod.intCast_zmod_eq_zero_iff_dvd _ n).mpr
    (dvd_sub e (z.trans (third64 d)))
  have r := (ZMod.intCast_zmod_eq_zero_iff_dvd _ n).mpr
    (dvd_sub f (z.trans (fourth64 d)))
  rw [sub_sub_sub_cancel_left] at w r
  rw [Int.cast_sub,sub_eq_zero] at w r
  simp only [Int.cast_add,Int.cast_pow,Int.cast_mul,Int.cast_ofNat] at w r
  exact ⟨w,r⟩

end
end A366724.Rowan
#print axioms A366724.Rowan.third64
#print axioms A366724.Rowan.fourth64
#print axioms A366724.Rowan.test64
#print axioms A366724.Rowan.test32
#print axioms A366724.Rowan.modcheck
end

/- RowanEdge -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {a b d : Elm ℤ} {x y z t : ℚ}

def E₁ : Elm ℤ := ⟨883552,96,0⟩
def E₂ : Elm ℤ := ⟨3956674,-469,0⟩

theorem discard1 (h : OddU P) (e : P.A*E₁=d^2) : False := by
  have g : P.u=1+2*(P.u/2) := by unfold OddU at h;omega
  have r : 64 ∣ s₃ (d^2)-32 := by
    rw [← e]
    refine ⟨13868*P.u-52837293*P.v+P.u/2,?_⟩
    simp only [s₃,E₁,Base.A,alpha,Elm.mul_def,Elm.prod]
    linear_combination 32*g
  have t : 64 ∣ s₄ (d^2)-0 := by
    rw [← e]
    refine ⟨72*P.u-872904*P.v,?_⟩
    simp only [s₄,E₁,Base.A,alpha,Elm.mul_def,Elm.prod]
    ring
  have k := modcheck (n:=64) (by decide) r t
  have z (i j : ZMod 64) : i^2+46*j^2=32 → 2*i*j+6*j^2≠0 := by
    simpa only [ZMod.natCast_zmod_val] using test64 ⟨_,i.val_lt⟩ ⟨_,j.val_lt⟩
  simp only [Int.cast_ofNat,Int.cast_zero] at k
  exact z _ _ k.1 k.2

theorem discard2 (h : OddU P) (e : P.A*E₂=d^2) : False := by
  have g : P.u=1+2*(P.u/2) := by unfold OddU at h;omega
  have r : 32 ∣ s₃ (d^2)-16 := by
    rw [← e]
    refine ⟨123030*P.u+505405817*P.v+P.u/2,?_⟩
    simp only [s₃,E₂,Base.A,alpha,Elm.mul_def,Elm.prod]
    linear_combination 16*g
  have t : 32 ∣ s₄ (d^2)-16 := by
    rw [← e]
    refine ⟨-704*P.u-3880791*P.v+P.u/2,?_⟩
    simp only [s₄,E₂,Base.A,alpha,Elm.mul_def,Elm.prod]
    linear_combination 16*g
  have k := modcheck (n:=32) (by decide) r t
  have z (i j : ZMod 32) : i^2+46*j^2=16 → 2*i*j+6*j^2≠16 := by
    simpa only [ZMod.natCast_zmod_val] using test32 ⟨_,i.val_lt⟩ ⟨_,j.val_lt⟩
  simp only [Int.cast_ofNat] at k
  exact z _ _ k.1 k.2

end
end A366724.Rowan
#print axioms A366724.Rowan.discard1
#print axioms A366724.Rowan.discard2
end

/- RowanVerdict -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {a b d : Elm ℤ} {x y z t : ℚ}

def key (a : Elm ℤ) : ℤ := (a.y.natAbs.sqrt:ℤ)
def origin := alpha (10438:ℤ) 1
def reject (g : ℕ) (a : Elm ℤ) := decide
  (ContentOk g a=false ∨ a=E₁ ∨ a=E₂ ∨ a=emb (key a^2)*origin)
def classified (g : ℕ) : Verdict := fun x y z ↦ reject g ⟨x,y,z⟩=true
def rejects (g : ℕ) (w : Ark.Hits) := w.all fun r ↦ reject g ⟨r.1,r.2.1,r.2.2⟩

theorem read_hits {w : Ark.Hits} {g : ℕ} (t : rejects g w=true) :
    ∀ y ∈ w, classified g y.1 y.2.1 y.2.2 := List.all_eq_true.mp t

theorem necessary (h : OddU P) (l : Linked P a) (c : classified P.g a.x a.y a.z) :
    a=emb (key a^2)*origin := by
  change reject P.g a=true at c
  rcases of_decide_eq_true c with u|rfl|rfl|u
  · rw [legitimate l] at u
    contradiction
  · obtain ⟨b,d⟩ := l.fst
    exact (discard1 h d).elim
  · obtain ⟨b,d⟩ := l.fst
    exact (discard2 h d).elim
  exact u

end
end A366724.Rowan
#print axioms A366724.Rowan.read_hits
#print axioms A366724.Rowan.necessary
end
