import DellFlow
import Mathlib.NumberTheory.LucasPrimality
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.NormNum.PowMod

/- LinnBase -/
section
namespace A366724.Linn
open Finset 
noncomputable section

def rem (a p : ℕ) : ℕ → ℕ → ℕ
  | 0,_ => 1%p
  | k+1,n => ((rem a p k (n/2))^2*a^(n%2))%p

theorem rem_eq (a p k n : ℕ) (l : n < 2^k) : rem a p k n=a^n%p := by
  induction k generalizing n with
  | zero =>
    rw [show n=0 by simp at l;omega,rem,pow_zero]
  | succ k ih =>
    rw [pow_succ] at l
    rw [rem,ih _ (by omega)]
    have g := ((Nat.mod_modEq (a^(n/2)) p).pow 2).mul_right (a^(n%2))
    rw [← pow_mul,← pow_add,show n/2*2+n%2=n by omega] at g
    exact g

theorem power {p a n : ℕ} (s : 1 < p) :
    (a:ZMod p)^n=1 ↔ a^n%p=1 := by
  rw [← Nat.cast_pow,← Nat.cast_one (R:=ZMod p),ZMod.natCast_eq_natCast_iff]
  exact show a^n%p=1%p ↔ _ from by rw [Nat.mod_eq_of_lt s]

theorem not_power {p a n : ℕ} (s : 1 < p) (e : a^n%p ≠ 1) : (a:ZMod p)^n ≠ 1 :=
  mt (power s).mp e


def mask : ℕ := 0x28008200020a00000828208a00200000800008800a08a08800020220008028800200a00008220008028200000820808020220800228008000820808220800200a00800a00828228020800808000028a20200020000208000a00028028008800a08820828000000800a28000020220208008820028800000200028020000208800820020220008808028000000a08220008008020208200808000220808220008000a20a00200800220200a00828808228820808a00800200220200028008000020a08808020000800000220808008220008208008220a20800208828200000a00220820228000808a00020208800000800020200a20a00028008028a00208020008028020808a20808200000a00028000208200200a28820008000808008020028820000820820200a00200a20000028820000200828228220008808808220800808008008228a00800828808228800200800020208200000000828008a20a08a00008020020a08220020208200808028000020820208228800020a00a00828028220020808208800208220200808800008a20008a20008028a00a00200800220220808820808020200808220028208a00800a20828208020a08200820000a00208808808008a20208828028020220208820808228020800228800200a20a08208028228800800a28028208820a00a08800228a20208828828208a20a08a28ac

def trial (p a : ℕ) : ℕ → Bool
  | 0 => true
  | j+1 => decide (p%(a+j) ≠ 0) && trial p a j

def Range (p a b : ℕ) := ∀ i, a ≤ i → i < b → ¬ i ∣ p
variable {p a n b c : ℕ}

theorem from_trial (h : trial p a n=true) : Range p a (a+n) := by
  intro i y z e
  induction n with
  | zero => omega
  | succ n ih =>
    rw [trial,Bool.and_eq_true,decide_eq_true_eq] at h
    have u : i ≠ a+n := fun k ↦ h.1 (Nat.mod_eq_zero_of_dvd (k ▸ e))
    exact ih h.2 (by omega)

theorem certify (h : Range p 2 b) (f : b=p.sqrt+1) (s : 2 ≤ p) : p.Prime :=
  Nat.prime_def_le_sqrt.mpr ⟨s,fun j a e ↦ h j a (by omega)⟩

def fast (p : ℕ) := !(mask.testBit p) || (decide (2 ≤ p) && trial p 2 (p.sqrt-1))
def block : ℕ → Bool
  | 0 => true
  | n+1 => fast n && block n

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 30000 in
theorem full : block 4096=true := by decide +kernel

theorem checked {i n : ℕ} (h : block n=true) (v : i<n) : fast i=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [block,Bool.and_eq_true] at h
    rcases Nat.lt_succ_iff.mp v |>.eq_or_lt with w|w
    · rw [w];exact h.1
    exact ih h.2 w

theorem table (i : Fin 4096) (e : mask.testBit i.val=true) : i.val.Prime := by
  have j := checked full i.isLt
  simp only [fast,e,Bool.not_true,Bool.false_or,Bool.and_eq_true,decide_eq_true_eq] at j
  have c := Nat.sqrt_le_sqrt j.1
  have w : 1 ≤ i.val.sqrt := (by decide +kernel : 1 ≤ Nat.sqrt 2).trans c
  exact certify (from_trial j.2) (by omega) j.1

def unpack : ℕ → ℕ → List ℕ
  | 0,_ => []
  | n+1,x => if x=0 then [] else
    let k := x%8192
    let t := x >>> 13
    (t%(1 <<< k)) :: unpack n (t >>> k)

def pn (x : ℕ) := (x >>> 6)%72057594037927936
def pe (x : ℕ) := x%64+1
def witness (x : ℕ) := (x >>> 62)%256
def factors (x : ℕ) := unpack 56 (x >>> 70)
def product : List ℕ → ℕ
  | [] => 1
  | x::xs => pn x ^ pe x * product xs

variable {p q w k a t n m : ℕ} {L : List ℕ}

theorem value (p : ℕ) : pn p < 2^56 := Nat.mod_lt _ (by decide)

theorem find (u : q.Prime) (d : q ∣ product L) (z : ∀ p ∈ L, (pn p).Prime) :
    ∃ p ∈ L, q=pn p := by
  induction L with
  | nil =>
    rw [product] at d
    exact (u.ne_one (Nat.dvd_one.mp d)).elim
  | cons x xs ih =>
    rw [product,u.dvd_mul] at d
    rcases d with d|d
    · exact ⟨x,List.mem_cons_self,(Nat.prime_dvd_prime_iff_eq u (z x List.mem_cons_self)).mp
        (u.dvd_of_dvd_pow d)⟩
    obtain ⟨p,l,e⟩ := ih d (fun p m ↦ z p (List.mem_cons_of_mem _ m))
    exact ⟨p,List.mem_cons_of_mem _ l,e⟩

def valid : ℕ → ℕ → Bool
  | 0, x => decide (pn x < 4096) && mask.testBit (pn x)
  | k+1,x =>
    let p := pn x
    if p < 4096 then mask.testBit p else
      let a := witness x
      let l := factors x
      decide (product l=p-1) && decide (rem a p 56 (p-1)=1) &&
        l.all fun j ↦ valid k j && decide (rem a p 56 ((p-1)/pn j)≠1)

end
end A366724.Linn
#print axioms A366724.Linn.rem_eq
#print axioms A366724.Linn.table
#print axioms A366724.Linn.find
end

/- LinnPrime -/
section
namespace A366724.Linn
open Finset 
noncomputable section

variable {p q w k a t n m : ℕ} {L : List ℕ}

theorem sound (v : valid k w=true) : (pn w).Prime := by
  induction k generalizing w with
  | zero =>
    rw [valid,Bool.and_eq_true,decide_eq_true_eq] at v
    exact table ⟨_,v.1⟩ v.2
  | succ k ih =>
    rw [valid] at v
    by_cases s : pn w < 4096
    · simp only [if_pos s] at v
      exact table ⟨_,s⟩ v
    simp only [if_neg s,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at v
    have g : 1 < pn w := by omega
    have y := value w
    have z : pn w-1 < 2^56 := by omega
    apply lucas_primality _ ((witness w:ℕ):ZMod (pn w))
    · exact (power g).mpr ((rem_eq _ _ _ _ z).symm.trans v.1.2)
    intro q u d
    rw [← v.1.1] at d
    obtain ⟨j,e,rfl⟩ := Linn.find u d (fun i m ↦ ih (v.2 i m).1)
    apply not_power g
    rw [← rem_eq _ _ 56 _ (lt_of_le_of_lt (Nat.div_le_self _ _) z)]
    exact (v.2 j e).2

def check (n data : ℕ) :=
  let l := unpack 56 data
  decide (product l=n) && l.all (valid 40)

def powers (p k : ℕ) := (List.range (k+1)).map fun i ↦ p^i

def divs : List ℕ → List ℕ
  | [] => [1]
  | f::t =>
    let tail := divs t
    (powers (pn f) (pe f)).flatMap fun a ↦ tail.map fun b ↦ a*b

theorem single (s : p.Prime) (e : a ∣ p^k*m) :
    ∃ i ≤ k, ∃ b : ℕ, b ∣ m ∧ a=p^i*b := by
  induction k generalizing a with
  | zero =>
    rw [pow_zero,one_mul] at e
    exact ⟨0,le_rfl,a,e,by rw [pow_zero,one_mul]⟩
  | succ k ih =>
    rw [pow_succ',mul_assoc] at e
    by_cases g : p ∣ a
    · obtain ⟨u,rfl⟩ := g
      obtain ⟨i,h,b,d,rfl⟩ := ih (Nat.dvd_of_mul_dvd_mul_left s.pos e)
      exact ⟨i+1,by omega,b,d,by rw [pow_succ',mul_assoc]⟩
    have h := (s.coprime_iff_not_dvd.mpr g).symm.dvd_of_dvd_mul_left e
    obtain ⟨i,h,b,d,q⟩ := ih h
    exact ⟨i,by omega,b,d,q⟩

theorem covers (e : a ∣ product L) (h : ∀ w ∈ L, (pn w).Prime) : a ∈ divs L := by
  induction L generalizing a with
  | nil => simp only [product,Nat.dvd_one] at e;simp [e,divs]
  | cons w t ih =>
    rw [product] at e
    obtain ⟨i,l,b,d,rfl⟩ := single (h w List.mem_cons_self) e
    have c : pn w^i ∈ powers (pn w) (pe w) :=
      List.mem_map.mpr ⟨i,List.mem_range.mpr (by omega),rfl⟩
    exact List.mem_flatMap.mpr ⟨_,c,List.mem_map.mpr
      ⟨b,ih d (fun w m ↦ h w (List.mem_cons_of_mem _ m)),rfl⟩⟩

theorem picks (v : check n w=true) (e : a ∣ n) : a ∈ divs (unpack 56 w) := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at v
  rw [← v.1] at e
  exact covers e (fun i m ↦ sound (v.2 i m))

end
end A366724.Linn
#print axioms A366724.Linn.sound
#print axioms A366724.Linn.single
#print axioms A366724.Linn.covers
#print axioms A366724.Linn.picks
end

/- LinnRoster -/
section
namespace A366724.Linn
open Finset 
noncomputable section

open Dell
variable {v j i r s n m w : ℕ} {a b c d : ℤ}

structure Piece where
  a : ℤ
  b : ℤ

def Piece.mass (t : Piece) := (t.b^2-29*t.a^2).natAbs

def cell (v j r : ℕ) : Piece := ⟨gain j r,offset j r ((v:ℤ)-j)⟩

def items (v : ℕ) : List Piece :=
  (List.range v).flatMap fun j ↦ (List.range (j+1)).map (cell v (j+1))

theorem here (l : 1 ≤ j) (u : j ≤ v) (w : r<j) : cell v j r ∈ items v := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j≠0)
  exact List.mem_flatMap.mpr ⟨k,List.mem_range.mpr (by omega),
    List.mem_map.mpr ⟨r,List.mem_range.mpr w,rfl⟩⟩

def good (v : ℕ) (t : Piece) (w : ℕ) :=
  !(eligible v t.mass) || check t.mass w

def expand (v : ℕ) (t : Piece) (w : ℕ) : List Key :=
  if eligible v t.mass then
    ((divs (unpack 56 w)).filter (eligible v)).map fun r ↦ ⟨r,t.a,t.b⟩
  else []

def valid_list (v : ℕ) : List Piece → List ℕ → Bool
  | [],[] => true
  | t::ts,w::ws => good v t w && valid_list v ts ws
  | _,_ => false

def pool (v : ℕ) : List Piece → List ℕ → List Key
  | t::ts,w::ws => expand v t w ++ pool v ts ws
  | _,_ => []

def packed (u : List ℕ) := u.flatMap (unpack 64)

def pass (v : ℕ) (u : List ℕ) := valid_list v (items v) (packed u)
def sort (v : ℕ) (u : List ℕ) := verified v (pool v (items v) (packed u))

theorem enough (e : eligible v r=true) (t : r ≤ n) : eligible v n=true := by
  apply decide_eq_true
  refine (of_decide_eq_true e).trans ?_
  have h : 0 ≤ fee3 v := by unfold fee3;positivity
  gcongr

theorem cover {t : Piece} (p : good v t w=true) (n : t.mass≠0)
    (d : r ∣ t.mass) (e : eligible v r=true) : Key.mk r t.a t.b ∈ expand v t w := by
  have z := enough e (Nat.le_of_dvd (Nat.pos_of_ne_zero n) d)
  simp only [good,z,Bool.not_true,Bool.false_or] at p
  rw [expand,if_pos z]
  exact List.mem_map.mpr ⟨r,List.mem_filter.mpr ⟨picks p d,e⟩,rfl⟩

theorem included {t : Piece} {L : List Piece} {u : List ℕ}
    (h : valid_list v L u=true) (m : t ∈ L) (n : t.mass≠0) (d : r ∣ t.mass)
    (e : eligible v r=true) : Key.mk r t.a t.b ∈ pool v L u := by
  induction L generalizing u with
  | nil => simp at m
  | cons l ls ih =>
    cases u with
    | nil => simp [valid_list] at h
    | cons x xs =>
      rw [valid_list,Bool.and_eq_true] at h
      rw [pool,List.mem_append]
      rcases List.mem_cons.mp m with rfl|g
      · exact Or.inl (cover h.1 n d e)
      exact Or.inr (ih h.2 g)

def Verified (v : ℕ) := ∃ u, pass v u=true ∧ sort v u=true

theorem protects (h : Verified v) {U V : Piece} (i : U ∈ items v) (j : V ∈ items v)
    (p : U.mass≠0) (q : V.mass≠0) (c : s ∣ U.mass) (d : r ∣ V.mass)
    (es : eligible v s=true) (er : eligible v r=true) :
    safe v ⟨s,U.a,U.b⟩ ⟨r,V.a,V.b⟩ := by
  obtain ⟨u,ok,t⟩ := h
  exact covered t (included ok i p c es) (included ok j q d er)

end
end A366724.Linn
#print axioms A366724.Linn.here
#print axioms A366724.Linn.enough
#print axioms A366724.Linn.cover
#print axioms A366724.Linn.included
#print axioms A366724.Linn.protects
end
