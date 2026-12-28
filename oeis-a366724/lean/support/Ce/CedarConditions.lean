import CedarRingData
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.IntervalCases

/- CedarImages -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
open Ark (reduce mod_lt read_mod)
variable {P : Base} {a : Elm ℤ} {d x y z : ℤ} {p : ℕ}

def OddU (P : Base) := P.u%2=1

theorem OddU.group (h : OddU P) : P.g=1 ∨ P.g=3 := by
  have v := P.right
  have k : IsCoprime (P.u-2890*P.v) (2:ℤ) := by
    refine ⟨1,-(P.u/2)+1445*P.v,?_⟩
    unfold OddU at h
    omega
  have t : IsCoprime (P.g:ℤ) ((2:ℤ)^8) :=
    (k.of_isCoprime_of_dvd_left v).pow_right
  have e : (P.g:ℤ) ∣ 3 := t.dvd_of_dvd_mul_left (by simpa using P.left)
  have q : P.g ∣ 3 := by exact_mod_cast e
  have l := P.pos
  have w := Nat.le_of_dvd (by decide) q
  interval_cases P.g <;> norm_num at *

def firstE (P : Base) := P.u-74*P.v
def e1 (a : Elm ℤ) := ev 74 3797 a
def e2 (a : Elm ℤ) := ev 3402 1048 a
def e3 (a : Elm ℤ) := ev 621 3347 a

theorem first_odd (h : OddU P) : firstE P%2=1 := by
  unfold OddU at h
  unfold firstE
  omega

theorem first_two (l : Linked P a) :
    (∃ i : ℤ, 256 ∣ firstE P*e1 a-i^2) ∧ (∃ j : ℤ, 256 ∣ firstE P*e2 a-j^2) := by
  have h1 : Chart 256 74 3797 := by constructor <;> decide
  have h2 : Chart 256 3402 1048 := by constructor <;> decide
  obtain ⟨i,x⟩ := h1.square l.fst
  obtain ⟨j,y⟩ := h2.square l.fst
  simp only [Base.A,ev_alpha] at x y
  refine ⟨⟨i,x⟩,j,?_⟩
  obtain ⟨r,h⟩ := y
  refine ⟨r+13*P.v*e2 a,?_⟩
  unfold firstE e2
  linear_combination h

theorem third_image (h : OddU P) (l : Linked P a) :
    ∃ i : ℤ, 2048 ∣ e3 a-i^2 := by
  have u : Chart 2048 621 3347 := by constructor <;> decide
  obtain ⟨i,b⟩ := u.square l.snd
  let K := P.u-1738*P.v
  have k : IsCoprime K (2:ℤ) := by
    refine ⟨1,-(P.u/2)+869*P.v,?_⟩
    unfold OddU at h
    unfold K
    omega
  have t : IsCoprime K 2048 := by convert k.pow_right (n:=11) using 1;norm_num
  have f : 2048 ∣ ev 621 3347 (adj P.A)-K^2 := by
    rw [Base.A,adj_alpha]
    unfold ev K
    refine ⟨2*P.u*P.v+((-278699802-2890*621+768*3347-1738^2)/2048:ℤ)*P.v^2,?_⟩
    norm_num
    ring
  have m : 2048 ∣ K^2*e3 a-i^2 := by
    convert dvd_sub b (dvd_mul_of_dvd_left f (ev 621 3347 a)) using 1 <;> try rfl
    unfold e3
    ring
  obtain ⟨x,y,v⟩ := t
  refine ⟨x*i,?_⟩
  have q : 2048 ∣ 1-x*K := ⟨y,by linarith only [v]⟩
  convert dvd_add (dvd_mul_of_dvd_left q ((1+x*K)*e3 a)) (dvd_mul_of_dvd_right m (x^2)) using 1 <;> try rfl
  ring

end
end A366724.Cedar
#print axioms A366724.Cedar.OddU.group
#print axioms A366724.Cedar.first_two
#print axioms A366724.Cedar.third_image
end

/- CedarLowBit -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
open Ark (reduce mod_lt read_mod)
variable {P : Base} {a : Elm ℤ} {d x y z : ℤ} {p : ℕ}

def pairMask (n mask x y : ℕ) :=
  (List.range n).any (fun i ↦ decide (i%2=1) &&
    mask.testBit (i*x%n) && mask.testBit (i*y%n))

theorem bit_match (hp : 0 < p) (h : (p:ℤ) ∣ x-y^2) :
    (Ark.squares p).testBit (reduce p x)=true := by
  have t := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr h
  push_cast at t
  have z : reduce p x=reduce p y*reduce p y%p := by
    have m := congrArg ZMod.val (sub_eq_zero.mp t)
    simpa only [← read_mod x hp,← read_mod y hp,pow_two,← Nat.cast_mul,
      ZMod.val_natCast,Nat.mod_eq_of_lt (mod_lt x hp)] using m
  rw [z,Ark.square_bit hp]

theorem pair_match (hp : 0 < p) (pe : (2:ℤ) ∣ p) (odd : z%2=1)
    (a : (p:ℤ) ∣ z*x-d^2) {k : ℤ} (b : (p:ℤ) ∣ z*y-k^2) :
    pairMask p (Ark.squares p) (reduce p x) (reduce p y)=true := by
  apply List.any_eq_true.mpr
  refine ⟨reduce p z,List.mem_range.mpr (mod_lt z hp),?_⟩
  have f : reduce p z%2=1 := by
    have r := Int.emod_emod_of_dvd z pe
    have l := Int.emod_nonneg z (show (p:ℤ) ≠ 0 by omega)
    unfold reduce;omega
  have g (x : ℤ) : reduce p z*reduce p x%p=reduce p (z*x) := by
    have m := congrArg ZMod.val (show (↑(reduce p z*reduce p x:ℕ):ZMod p)=↑(z*x:ℤ) by
      rw [Nat.cast_mul,read_mod z hp,read_mod x hp,Int.cast_mul])
    simpa only [← read_mod (z*x) hp,ZMod.val_natCast,Nat.mod_eq_of_lt (mod_lt _ hp)] using m
  rw [decide_eq_true f,g,g,bit_match hp a,bit_match hp b]
  rfl

def sq256 := (0x202021202020212020202120203021202020212020202130202021202030213:ℕ)
def sq2048 := (0x2020212020202120202021202030212020202120202021202020212020302120202021202020212020202120203021202020212020202130202021202030212020202120202021202020212020302120202021202020212020202120203021202020212020202120202021202030212020202120202021302020212020302130202021202020212020202120203021202020212020202120202021202030212020202120202021202020212020302120202021202020213020202120203021202020212020202120202021202030212020202120202021202020212020302130202021202020212020202120203021202020212020202130202021202030213:ℕ)

def highTest (a : Elm ℤ) :=
  pairMask 256 sq256 (reduce 256 (e1 a)) (reduce 256 (e2 a)) &&
  sq2048.testBit (reduce 2048 (e3 a))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 7000000 in
theorem high_match (h : OddU P) (l : Linked P a) : highTest a=true := by
  obtain ⟨⟨i,t⟩,j,f⟩ := first_two l
  obtain ⟨m,r⟩ := third_image h l
  rw [highTest,show sq256=Ark.squares 256 by decide +kernel,
    show sq2048=Ark.squares 2048 by decide +kernel,Bool.and_eq_true]
  exact ⟨pair_match (by decide) (by decide) (first_odd h) t f,bit_match (by decide) r⟩

end
end A366724.Cedar
#print axioms A366724.Cedar.bit_match
#print axioms A366724.Cedar.pair_match
#print axioms A366724.Cedar.high_match
end

/- CedarResidues -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
open Ark (reduce mod_lt read_mod)
variable {P : Base} {a : Elm ℤ} {d x y z : ℤ} {p : ℕ}

set_option maxRecDepth 7000 in
set_option maxHeartbeats 44000000 in
theorem compat_checked : ∀ i j : Fin 32, pairMask 32 squares32 i.val j.val=true →
    compat.testBit (i.val+32*j.val)=true := by decide +kernel

theorem low_match (h : OddU P) (l : Linked P a) :
    compat.testBit (reduce 32 (e1 a)+32*reduce 32 (e2 a))=true ∧
    squares32.testBit (reduce 32 (e3 a))=true := by
  obtain ⟨⟨i,t⟩,j,f⟩ := first_two l
  obtain ⟨m,r⟩ := third_image h l
  have u : ((32:ℕ):ℤ) ∣ 256 := by decide
  have q : ((32:ℕ):ℤ) ∣ 2048 := by decide
  have w : squares32=Ark.squares 32 := by decide +kernel
  refine ⟨compat_checked ⟨_,mod_lt _ (by decide)⟩ ⟨_,mod_lt _ (by decide)⟩ ?_,?_⟩
  · rw [w]
    exact pair_match (by decide) (by decide) (first_odd h) (u.trans t) (u.trans f)
  rw [w]
  exact bit_match (by decide) (q.trans r)

theorem match32 {x : ℤ} {t : ℕ} (h : (t:ZMod 32)=(x:ZMod 32)) :
    reduce 32 x=t%32 := by
  simpa only [← read_mod x (show 0 < 32 by decide),ZMod.val_natCast,
    Nat.mod_eq_of_lt (mod_lt x (show 0 < 32 by decide))] using congrArg ZMod.val h.symm

theorem allowed (h : OddU P) (r : Block P a) :
    ∃ j ∈ residues P.g (reduce 32 a.y) (reduce 32 a.z),
      (↑(32*P.g:ℕ):ℤ) ∣ a.x-start P.g j a.y := by
  obtain ⟨k,w⟩ := r.content.1
  obtain ⟨f,s⟩ := low_match h (link r)
  have e := congrArg (Int.castRingHom (ZMod 32)) w
  simp only [map_add,map_mul,map_ofNat,Int.coe_castRingHom,Int.cast_natCast] at e
  have w0 : (32:ZMod 32)=0 := by decide
  have u : reduce 32 (e1 a)=one P.g (reduce 32 a.z) (reduce 32 k) := by
    apply match32
    unfold e1 ev
    push_cast
    rw [read_mod k (by decide),read_mod a.z (by decide),← e]
    linear_combination (88*(a.y:ZMod 32)-118*a.z)*w0
  have v : reduce 32 (e2 a)=two P.g (reduce 32 a.z) (reduce 32 k) := by
    apply match32
    unfold e2 ev
    push_cast
    rw [read_mod k (by decide),read_mod a.z (by decide),← e]
    linear_combination (-16*(a.y:ZMod 32)-32*a.z)*w0
  have z : reduce 32 (e3 a)=third P.g (reduce 32 a.y) (reduce 32 a.z) (reduce 32 k) := by
    apply match32
    unfold e3 ev
    push_cast
    rw [read_mod k (by decide),read_mod a.z (by decide),read_mod a.y (by decide),← e]
    linear_combination (71*(a.y:ZMod 32)-104*a.z)*w0
  rw [u,v] at f
  rw [z] at s
  refine ⟨reduce 32 k,List.mem_filter.mpr ⟨List.mem_range.mpr (mod_lt _ (by decide)),
    Bool.and_eq_true_iff.mpr ⟨f,s⟩⟩,k/32,?_⟩
  unfold start reduce
  push_cast
  rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by decide))]
  have d : k%32+32*(k/32)=k := by omega
  linear_combination w-(P.g:ℤ)*d

end
end A366724.Cedar
#print axioms A366724.Cedar.compat_checked
#print axioms A366724.Cedar.low_match
#print axioms A366724.Cedar.allowed
end

/- CedarScreen -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
open Ark (reduce mod_lt read_mod)
variable {P : Base} {a : Elm ℤ} {d x y z : ℤ} {p : ℕ}

def cleanPrimes : List ℕ := [
  11,17,7,23,13,19,59,817837,733,4919,103,443,28643,37,521,426401,2551,41,67,137,7369,23152471,359,9391489,53,101,211,13417,430799,269,3858487]

def reject (g : ℕ) (a : Elm ℤ) :=
  !(highTest a && cleanPrimes.all (passes g a))

def classified (g : ℕ) : Verdict := fun x y z ↦ reject g ⟨x,y,z⟩=true

def rejects (g : ℕ) (w : Ark.Hits) := w.all fun r ↦ reject g ⟨r.1,r.2.1,r.2.2⟩

theorem read_hits {w : Ark.Hits} {g : ℕ} (t : rejects g w=true) :
    ∀ y ∈ w, classified g y.1 y.2.1 y.2.2 := List.all_eq_true.mp t

theorem clean_step {l : List ℕ} {p : ℕ} (e : Nat.Prime p) (w : Disc p)
    (f : ∀ q ∈ l, Nat.Prime q ∧ Disc q) : ∀ q ∈ p::l, Nat.Prime q ∧ Disc q := by
  intro q h
  rcases List.mem_cons.mp h with rfl|h
  · exact ⟨e,w⟩
  exact f _ h

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 35000 in
theorem clean : ∀ p ∈ cleanPrimes, Nat.Prime p ∧ Disc p := by
  unfold cleanPrimes
  refine clean_step (p:=11) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=17) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=7) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=23) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=13) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=19) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=59) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=817837) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=733) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=4919) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=103) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=443) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=28643) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=37) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=521) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=426401) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=2551) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=41) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=67) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=137) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=7369) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=23152471) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=359) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=9391489) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=53) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=101) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=211) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=13417) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=430799) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=269) (by norm_num) (by unfold Disc;decide +kernel) ?_
  refine clean_step (p:=3858487) (by norm_num) (by unfold Disc;decide +kernel) ?_
  simp

theorem necessary (h : OddU P) (l : Linked P a) : ¬classified P.g a.x a.y a.z := by
  have u : cleanPrimes.all (passes P.g a)=true := by
    apply List.all_eq_true.mpr
    intro p hp
    obtain ⟨pp,d⟩ := clean _ hp
    let _ : Fact p.Prime := ⟨pp⟩
    exact linked_passes l d
  change ¬ reject P.g a=true
  rw [reject,high_match h l,u]
  decide

end
end A366724.Cedar
#print axioms A366724.Cedar.read_hits
#print axioms A366724.Cedar.clean
#print axioms A366724.Cedar.necessary
end
