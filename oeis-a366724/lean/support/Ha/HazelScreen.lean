import RowanGeometry
import HazelSieve

/- HazelHigh -/
section
namespace A366724.Rowan.Hazel
open Finset 
noncomputable section

open Elm
open Ark (reduce mod_lt read_mod)
variable {P : Base} {a d : Elm ℤ}

def Last (P : Base) := (P.u-2*P.v)%8=0 ∧ P.v%8=1

theorem Last.factor (h : Last P) : 8 ∣ P.g := by
  have q : (8:ℤ) ∣ P.u+2918*P.v := by
    obtain ⟨w,_⟩ := h
    omega
  exact Int.dvd_gcd (by decide) q

theorem Last.group (h : Last P) : P.g=8 ∨ P.g=16 ∨ P.g=24 ∨ P.g=48 := by
  have e : P.g ∣ 48 := by exact_mod_cast P.left
  have f := h.factor
  have a := P.pos
  have b := Nat.le_of_dvd (by decide) e
  have k : P.g=8 ∨ P.g=16 ∨ P.g=24 ∨ P.g=32 ∨ P.g=40 ∨ P.g=48 := by omega
  rcases k with g|g|g|g|g|g <;> rw [g] at e ⊢ <;> norm_num at *

theorem lift {M : ℤ} (p : M%8=5) (n : ℕ) : ∃ t : ℤ, 16*2^n ∣ M*t^2-5 := by
  have f {m t : ℤ} (w : 8*m ∣ M*t^2-5) : ∃ i : ℤ, 16*m ∣ M*i^2-5 := by
    obtain ⟨k,h⟩ := w
    refine ⟨t*(1-4*m*k),-2*k+m*k^2+8*m^2*k^3,?_⟩
    linear_combination (1-4*m*k)^2*h
  induction n with
  | zero => rw [pow_zero];exact f (t:=1) (by norm_num;omega)
  | succ n ih =>
    obtain ⟨t,h⟩ := ih
    apply f (t:=t)
    rw [pow_succ,show 8*((2:ℤ)^n*2)=16*2^n by ring]
    exact h

def ele (a : Elm ℤ) := ev 5005 7801 a

theorem square5 (h : Last P) (k : Linked P a) :
    ∃ i : ℤ, 8192 ∣ 5*ele a-i^2 := by
  have q : Chart 8192 5005 7801 := by constructor <;> decide
  obtain ⟨x,e⟩ := q.square k.fst
  have t : ele P.A%8=5 := by
    obtain ⟨f,g⟩ := h
    rw [ele,Base.A,ev_alpha]
    omega
  obtain ⟨r,s⟩ := lift t 9
  change 8192 ∣ ele P.A*r^2-5 at s
  refine ⟨x*r,?_⟩
  change 8192 ∣ ele P.A*ele a-x^2 at e
  rw [show 5*ele a-(x*r)^2=(ele P.A*ele a-x^2)*r^2-(ele P.A*r^2-5)*ele a by ring]
  exact dvd_sub (dvd_mul_of_dvd_left e (r^2)) (dvd_mul_of_dvd_left s (ele a))

def highBits := (0x2020212020202120202021202030212020202120202021202020212020302120202021202020212020202120203021202020212020202130202021202030212020202120202021202020212020302120202021202020212020202120203021202020212020202120202021202030212020202120202021302020212020302120202021202020212020202120203021202020212020202120202021202030212020202120202021202020212020302120202021202020213020202120203021202020212020202120202021202030212020202120202021202020212020302130202021202020212020202120203021202020212020202130202021202030212020202120202021202020212020302120202021202020212020202120203021202020212020202120202021202030212020202120202021302020212020302120202021202020212020202120203021202020212020202120202021202030212020202120202021202020212020302120202021202020213020202120203021202020212020202120202021202030212020202120202021202020212020302120202021202020212020202120203021202020212020202130202021202030212020202120202021202020212020302120202021202020212020202120203021302020212020202120202021202030212020202120202021302020212020302130202021202020212020202120203021202020212020202120202021202030212020202120202021202020212020302120202021202020213020202120203021202020212020202120202021202030212020202120202021202020212020302120202021202020212020202120203021202020212020202130202021202030212020202120202021202020212020302120202021202020212020202120203021202020212020202120202021202030212020202120202021302020212020302120202021202020212020202120203021202020212020202120202021202030213020202120202021202020212020302120202021202020213020202120203021202020212020202120202021202030212020202120202021202020212020302120202021202020212020202120203021202020212020202130202021202030212020202120202021202020212020302120202021202020212020202120203021202020212020202120202021202030212020202120202021302020212020302130202021202020212020202120203021202020212020202120202021202030212020202120202021202020212020302120202021202020213020202120203021202020212020202120202021202030212020202120202021202020212020302130202021202020212020202120203021202020212020202130202021202030213:ℕ)

set_option maxRecDepth 40000 in
set_option maxHeartbeats 29000000 in
theorem persisted : highBits = Ark.squares 8192 := by decide +kernel

theorem high_match (h : Last P) (k : Linked P a) :
    highBits.testBit (reduce 8192 (5*ele a))=true := by
  obtain ⟨i,t⟩ := square5 h k
  rw [persisted]
  exact bit_match (by decide) t

end
end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.Last.group
#print axioms A366724.Rowan.Hazel.square5
#print axioms A366724.Rowan.Hazel.high_match
end

/- HazelList -/
section
namespace A366724.Rowan.Hazel
open Finset 
noncomputable section

open Elm
open Ark (reduce mod_lt read_mod)
variable {P : Base} {a d : Elm ℤ}

theorem small_square (h : Last P) (k : Linked P a) :
    squares32.testBit (reduce 32 (5*ele a))=true := by
  rw [show squares32=Ark.squares 32 by decide +kernel]
  obtain ⟨t,f⟩ := square5 h k
  exact bit_match (by decide) ((show (32:ℤ) ∣ 8192 by decide).trans f)

theorem factors (h : Last P) :
    0 < step P.g ∧ 32 ∣ step P.g*P.g := by
  rcases h.group with e|e|e|e <;> rw [e] <;> decide

theorem allowed (h : Last P) (r : Block P a) :
    ∃ j ∈ list P.g (reduce 32 a.y) (reduce 32 a.z),
      (↑(step P.g*P.g:ℕ):ℤ) ∣ a.x-start P.g j a.y := by
  obtain ⟨k,w⟩ := r.content.1
  obtain ⟨p,g⟩ := factors h
  let j := reduce (step P.g) k
  have t : (↑(step P.g*P.g:ℕ):ℤ) ∣ a.x-start P.g j a.y := by
    refine ⟨k/(step P.g:ℤ),?_⟩
    unfold j start reduce
    push_cast
    rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast p.ne'))]
    have d := Int.emod_add_mul_ediv k (step P.g:ℤ)
    linear_combination w-(P.g:ℤ)*d
  have u : (32:ℤ) ∣ a.x-start P.g j a.y := (show (32:ℤ) ∣ (↑(step P.g*P.g:ℕ):ℤ)
    by exact_mod_cast g).trans t
  have e := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 32).mpr u
  unfold start at e
  push_cast at e
  rw [sub_eq_zero] at e
  have e₁ : reduce 32 (5*ele a)=
      (5*(P.g*j+19*reduce 32 a.y+25*reduce 32 a.z))%32 := by
    apply match32
    unfold ele ev
    push_cast
    rw [read_mod a.y (by decide),read_mod a.z (by decide),e]
    have w0 : (32:ZMod 32)=0 := by decide
    linear_combination (-1235*(a.y:ZMod 32)-1215*(a.z:ZMod 32))*w0
  refine ⟨j,List.mem_filter.mpr ⟨List.mem_range.mpr (mod_lt _ p),?_⟩,t⟩
  unfold permit
  rw [← e₁]
  exact small_square h (link r)

theorem enter (h : Last P) {e : Sky} {H : ℕ} (t : Tiny e H a) (r : Block P a)
    (y : P.A*a=d^2) (n : d ≠ 0) (v : ¬(a.y=0 ∧ a.z=0)) :
    Inside P.g H a.x a.y a.z := by
  obtain ⟨l,u⟩ := frame t
  obtain ⟨yb,zb⟩ := frame_bounds l u
  exact ⟨v,allowed h r,r.content.2,yb,zb,⟨l,u⟩,norm_square y n⟩

end
end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.small_square
#print axioms A366724.Rowan.Hazel.allowed
#print axioms A366724.Rowan.Hazel.enter
end

/- HazelCases -/
section
namespace A366724.Rowan.Hazel
open Finset 
noncomputable section

open Elm
open Ark (reduce mod_lt read_mod)
variable {P : Base} {a d : Elm ℤ}

def accept (g : ℕ) (a : Elm ℤ) :=
  ContentOk g a && highBits.testBit (reduce 8192 (5*ele a))

def classified (g : ℕ) : Verdict := fun x y z ↦ accept g ⟨x,y,z⟩=false
def rejects (g : ℕ) (w : Ark.Hits) := w.all fun r ↦ !(accept g ⟨r.1,r.2.1,r.2.2⟩)

theorem read_hits {w : Ark.Hits} {g : ℕ} (t : rejects g w=true) :
    ∀ y ∈ w, classified g y.1 y.2.1 y.2.2 := by
  intro y m
  have e := List.all_eq_true.mp t y m
  simpa only [Bool.not_eq_true',classified] using e

theorem necessary (h : Last P) (l : Linked P a) :
    ¬classified P.g a.x a.y a.z := by
  change ¬ accept P.g a=false
  rw [accept,legitimate l,high_match h l]
  decide

def Exhausted := Covered 8 19920000 (classified 8) ∧ Covered 16 31620000 (classified 16) ∧
  Covered 24 41430000 (classified 24) ∧ Covered 48 65770000 (classified 48)

theorem heights (h : Last P) (f : Exhausted) :
    ∃ H, Height P H ∧ Covered P.g H (classified P.g) := by
  rcases h.group with e|e|e|e
  · exact ⟨19920000,⟨by decide,by rw [e];decide⟩,by rw [e];exact f.1⟩
  · exact ⟨31620000,⟨by decide,by rw [e];decide⟩,by rw [e];exact f.2.1⟩
  · exact ⟨41430000,⟨by decide,by rw [e];decide⟩,by rw [e];exact f.2.2.1⟩
  exact ⟨65770000,⟨by decide,by rw [e];decide⟩,by rw [e];exact f.2.2.2⟩

theorem collapse (f : Exhausted) (h : Last P) (p : 0<P.u) :
    ∃ b : Elm ℤ, b ≠ 0 ∧ ∃ t : ℤ, P.A*emb t=b^2 := by
  obtain ⟨H,v,z⟩ := heights h f
  obtain ⟨a,d,r,y,n,e,t⟩ := representative v p
  have w : a.y=0 ∧ a.z=0 := by
    by_contra q
    exact necessary h (link r) (z _ _ _ (enter h t r y n q))
  have u : emb a.x=a := Elm.ext rfl w.1.symm w.2.symm
  exact ⟨d,n,a.x,by rw [u];exact y⟩

end
end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.read_hits
#print axioms A366724.Rowan.Hazel.necessary
#print axioms A366724.Rowan.Hazel.heights
#print axioms A366724.Rowan.Hazel.collapse
end
