import RowanRingData
import Mathlib.Tactic.IntervalCases

/- RowanOdd -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
open Ark (reduce mod_lt read_mod)
variable {P : Base} {a : Elm ℤ} {d x y z : ℤ} {p : ℕ}

def OddU (P : Base) := P.u%2=1

theorem OddU.group (h : OddU P) : P.g=1 ∨ P.g=3 := by
  have v := P.right
  have k : IsCoprime (P.u+2918*P.v) (2:ℤ) := by
    refine ⟨1,-(P.u/2)-1459*P.v,?_⟩
    unfold OddU at h
    omega
  have t : IsCoprime (P.g:ℤ) ((2:ℤ)^4) :=
    (k.of_isCoprime_of_dvd_left v).pow_right
  have e : (P.g:ℤ) ∣ 3 := t.dvd_of_dvd_mul_left (by simpa using P.left)
  have q : P.g ∣ 3 := by exact_mod_cast e
  have l := P.pos
  have w := Nat.le_of_dvd (by decide) q
  interval_cases P.g <;> norm_num at *

def e3 (a : Elm ℤ) := ev 13 25 a

theorem third_image (h : OddU P) (l : Linked P a) :
    ∃ i : ℤ, 32 ∣ e3 a-i^2 := by
  have u : Chart 32 13 25 := by constructor <;> decide
  obtain ⟨i,b⟩ := u.square l.snd
  let K := P.u-10*P.v
  have k : IsCoprime K (2:ℤ) := by
    refine ⟨1,-(P.u/2)+5*P.v,?_⟩
    unfold OddU at h
    unfold K
    omega
  have t : IsCoprime K 32 := by convert k.pow_right (n:=5) using 1;norm_num
  have f : 32 ∣ ev 13 25 (adj P.A)-K^2 := by
    rw [Base.A,adj_alpha]
    unfold ev K
    refine ⟨P.u*P.v-541258*P.v^2,?_⟩
    ring
  have m : 32 ∣ K^2*e3 a-i^2 := by
    convert dvd_sub b (dvd_mul_of_dvd_left f (ev 13 25 a)) using 1 <;> try rfl
    unfold e3
    ring
  obtain ⟨x,y,v⟩ := t
  refine ⟨x*i,?_⟩
  have q : 32 ∣ 1-x*K := ⟨y,by linarith only [v]⟩
  convert dvd_add (dvd_mul_of_dvd_left q ((1+x*K)*e3 a)) (dvd_mul_of_dvd_right m (x^2)) using 1 <;> try rfl
  ring


theorem bit_match (hp : 0 < p) (h : (p:ℤ) ∣ x-y^2) :
    (Ark.squares p).testBit (reduce p x)=true := by
  have t := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr h
  push_cast at t
  have z : reduce p x=reduce p y*reduce p y%p := by
    have m := congrArg ZMod.val (sub_eq_zero.mp t)
    simpa only [← read_mod x hp,← read_mod y hp,pow_two,← Nat.cast_mul,
      ZMod.val_natCast,Nat.mod_eq_of_lt (mod_lt x hp)] using m
  rw [z,Ark.square_bit hp]

end
end A366724.Rowan
#print axioms A366724.Rowan.OddU.group
#print axioms A366724.Rowan.third_image
#print axioms A366724.Rowan.bit_match
end

/- RowanRam -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
open Ark (reduce mod_lt read_mod)
variable {P : Base} {a : Elm ℤ} {d x y z : ℤ} {p : ℕ}

def ram (a : Elm ℤ) := a.x+10*a.y

def s₁ (x y : ℤ) := x^2+14*y^2
def s₂ (x y : ℤ) := 2*x*y+6*y^2

theorem mul1 (a b : Elm ℤ) :
    16 ∣ ram (a*b)-(ram a*ram b+14*a.z*b.z) := by
  refine ⟨2171550*a.y*b.y + 977868*(a.y*b.z+a.z*b.y)+8214659264*a.z*b.z,?_⟩
  simp only [ram,Elm.mul_def,Elm.prod]
  ring

theorem mul2 (a b : Elm ℤ) :
    16 ∣ (a*b).z-(ram a*b.z+ram b*a.z+6*a.z*b.z) := by
  refine ⟨3*a.y*b.y-183*(a.y*b.z+a.z*b.y)-11513*a.z*b.z,?_⟩
  simp only [ram,Elm.mul_def,Elm.prod]
  ring

theorem recover (e : 16 ∣ y*x-z) (r : 16 ∣ 1-d*y) :
    16 ∣ x-d*z := by
  convert dvd_add (dvd_mul_of_dvd_right e d) (dvd_mul_of_dvd_right r x) using 1 <;> try rfl
  ring

theorem ram_image (h : OddU P) (l : Linked P a) :
    ∃ k i j : ℤ, k%2=1 ∧ 16 ∣ ram a-k*s₁ i j ∧ 16 ∣ a.z-k*s₂ i j := by
  have p : IsCoprime (ram P.A) (2:ℤ) := by
    refine ⟨1,-(P.u/2)+5*P.v,?_⟩
    unfold OddU at h
    simp only [ram,Base.A,alpha]
    omega
  have t : IsCoprime (ram P.A) 16 := by convert p.pow_right (n:=4) using 1;norm_num
  obtain ⟨k,u,v⟩ := t
  have r : 16 ∣ 1-k*ram P.A := ⟨u,by linarith only [v]⟩
  obtain ⟨b,f⟩ := l.fst
  rw [pow_two] at f
  refine ⟨k,ram b,b.z,?_,recover ?_ r,recover ?_ r⟩
  · by_contra q
    have w : 2 ∣ k := by omega
    have y := dvd_mul_of_dvd_left w (ram P.A)
    omega
  · have w := dvd_sub (mul1 b b) (mul1 P.A a)
    rw [← f] at w
    rw [show P.A.z=0 from rfl] at w
    convert w using 1 <;> try rfl
    unfold s₁;ring
  have w := dvd_sub (mul2 b b) (mul2 P.A a)
  rw [← f] at w
  rw [show P.A.z=0 from rfl] at w
  convert w using 1 <;> try rfl
  unfold s₂;ring

end
end A366724.Rowan
#print axioms A366724.Rowan.mul1
#print axioms A366724.Rowan.mul2
#print axioms A366724.Rowan.ram_image
end

/- RowanFilter -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
open Ark (reduce mod_lt read_mod)
variable {P : Base} {a : Elm ℤ} {d x y z : ℤ} {p : ℕ}

theorem match32 {x : ℤ} {t : ℕ} (h : (t:ZMod 32)=(x:ZMod 32)) :
    reduce 32 x=t%32 := by
  simpa only [← read_mod x (show 0 < 32 by decide),ZMod.val_natCast,
    Nat.mod_eq_of_lt (mod_lt x (show 0 < 32 by decide))] using congrArg ZMod.val h.symm


theorem match16 {x : ℤ} {t : ℕ} (h : (t:ZMod 16)=(x:ZMod 16)) :
    reduce 16 x=t%16 := by
  simpa only [← read_mod x (show 0 < 16 by decide),ZMod.val_natCast,
    Nat.mod_eq_of_lt (mod_lt x (show 0 < 16 by decide))] using congrArg ZMod.val h.symm


set_option maxHeartbeats 52000000 in
set_option maxRecDepth 16000 in
theorem table : ∀ x y z : Fin 16, z.val%2=1 →
    compat.testBit ((z.val*(x.val^2+14*y.val^2))%16+
      16*((z.val*(2*x.val*y.val+6*y.val^2))%16))=true := by decide +kernel

theorem low_match (h : OddU P) (l : Linked P a) :
    compat.testBit (reduce 16 (ram a)+16*reduce 16 a.z)=true ∧
    squares32.testBit (reduce 32 (e3 a))=true := by
  obtain ⟨k,i,j,m,g,t⟩ := ram_image h l
  obtain ⟨s,w⟩ := third_image h l
  have i₀ : 0 < (16:ℕ) := by decide
  have u : reduce 16 k%2=1 := by unfold reduce;omega
  have p : reduce 16 (ram a) =
      (reduce 16 k*((reduce 16 i)^2+14*(reduce 16 j)^2))%16 := by
    apply match16
    have e := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 16).mpr g
    rw [Int.cast_sub,sub_eq_zero] at e
    rw [e,s₁]
    push_cast
    rw [read_mod k i₀,read_mod i i₀,read_mod j i₀]
  have q : reduce 16 a.z =
      (reduce 16 k*(2*reduce 16 i*reduce 16 j+6*(reduce 16 j)^2))%16 := by
    apply match16
    have e := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 16).mpr t
    rw [Int.cast_sub,sub_eq_zero] at e
    rw [e,s₂]
    push_cast
    rw [read_mod k i₀,read_mod i i₀,read_mod j i₀]
  rw [p,q,show squares32=Ark.squares 32 by decide +kernel]
  exact ⟨table ⟨_,mod_lt i i₀⟩ ⟨_,mod_lt j i₀⟩ ⟨_,mod_lt k i₀⟩ u,bit_match (by decide) w⟩

theorem allowed (h : OddU P) (r : Block P a) :
    ∃ j ∈ residues P.g (reduce 32 a.y) (reduce 32 a.z),
      (↑(32*P.g:ℕ):ℤ) ∣ a.x-start P.g j a.y := by
  obtain ⟨k,w⟩ := r.content.1
  obtain ⟨f,s⟩ := low_match h (link r)
  have e := congrArg (Int.castRingHom (ZMod 32)) w
  simp only [map_sub,map_mul,map_ofNat,Int.coe_castRingHom,Int.cast_natCast] at e
  have w0 : (32:ZMod 32)=0 := by decide
  have u : reduce 16 (ram a)=first P.g (reduce 32 k) := by
    have y : reduce 32 k%16=reduce 16 k := by unfold reduce;omega
    unfold first
    rw [Nat.mul_mod, y, ← Nat.mod_eq_of_lt (mod_lt k (by decide : 0 < 16)), ← Nat.mul_mod]
    apply match16
    have d := congrArg (Int.castRingHom (ZMod 16)) w
    simp only [map_sub,map_mul,map_ofNat,Int.coe_castRingHom,Int.cast_natCast] at d
    unfold ram
    push_cast
    rw [read_mod k (by decide),← d]
    have g : (16:ZMod 16)=0 := by decide
    linear_combination (-183*(a.y:ZMod 16))*g
  have m : reduce 32 a.z%16=reduce 16 a.z := by unfold reduce;omega
  have z : reduce 32 (e3 a)=third P.g (reduce 32 a.y) (reduce 32 a.z) (reduce 32 k) := by
    apply match32
    unfold e3 ev
    push_cast
    rw [read_mod k (by decide),read_mod a.z (by decide),read_mod a.y (by decide),← e]
    linear_combination (-91*(a.y:ZMod 32))*w0
  rw [u,← m] at f
  rw [z] at s
  refine ⟨reduce 32 k,List.mem_filter.mpr ⟨List.mem_range.mpr (mod_lt _ (by decide)),
    Bool.and_eq_true_iff.mpr ⟨f,s⟩⟩,k/32,?_⟩
  unfold start reduce
  push_cast
  rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by decide))]
  have d : k%32+32*(k/32)=k := by omega
  linear_combination w-(P.g:ℤ)*d

end
end A366724.Rowan
#print axioms A366724.Rowan.table
#print axioms A366724.Rowan.low_match
#print axioms A366724.Rowan.allowed
end
