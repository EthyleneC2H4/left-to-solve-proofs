import ChartModel
import JadeWitness

/- CairnWheel -/
section
namespace A366724.Cairn
open Finset 
noncomputable section

open Glyph Chart Ample
variable {a b c d g h k m n r s z w : ℕ}

def units : List ℕ := [1,2,3,6]

def root (d b : ℕ) : Bool :=
  decide (b*(b^2*(b+2)+82)%d=(13*b^2+96)%d)

def cheap (d : ℕ) : Bool :=
  decide (d%2=1 ∧ d%3≠0) && (List.range 51).all (fun i ↦ d%(i+2)^2 != 0)

def roots (d : ℕ) := (List.range d).filter (root d)
def fit (d k b : ℕ) := saved (d%24) k &&& column d b != 0
def ask (d k : ℕ) := (roots d).any (fit d k)
def both (d k : ℕ) := ask d k && ask d (2*k)

theorem cheap_yes (o : Odd d) (v : d%3≠0) (p : Squarefree d) : cheap d=true := by
  apply Bool.and_eq_true_iff.mpr
  refine ⟨decide_eq_true ⟨Nat.odd_iff.mp o,v⟩,List.all_eq_true.mpr ?_⟩
  intro i _
  apply bne_iff_ne.mpr
  intro m
  have l : (i+2)*(i+2) ∣ d := by rw [← sq];exact Nat.dvd_of_mod_eq_zero m
  have t := Nat.isUnit_iff.mp (p _ l)
  omega

theorem yes_root (e : R (b:ℤ)%d=0) : root d b=true := by
  unfold root
  apply decide_eq_true
  apply Nat.modEq_iff_dvd.mpr
  have s := Int.dvd_of_emod_eq_zero e
  unfold R at s
  push_cast
  rw [show (13*(b:ℤ)^2+96) - (b:ℤ)*(b^2*(b+2)+82) =
    -((b:ℤ)^4+2*b^3-13*b^2+82*b-96) by ring]
  exact dvd_neg.mpr s

end
end A366724.Cairn
#print axioms A366724.Cairn.cheap_yes
#print axioms A366724.Cairn.yes_root
end

/- CairnTest -/
section
namespace A366724.Cairn
open Finset 
noncomputable section

open Glyph Chart Ample
variable {a b c d g h k m n r s z w : ℕ}

def keep : List ℕ := [1,2,17,101,202,237,239,307,471,527,557,589,614,859,877,883,901,907,947,967,1027,1033,1043,1054,1114,1178,1201,1267,1293,1333,1343,1403,1417,1671,1717,1747,1751,1766,1802,1823,1867,1901,1963,2071,2086,2111,2207,2221,2251,2329,2333,2371,2383,2402,2617,2666,2686]

def limit (d k : ℕ) : Bool :=
  (2730 < d*k) || !(both d k) || (keep.contains (d*k))

def line (d : ℕ) := !(cheap d) || units.all (limit d)

def band (m n : ℕ) := (List.range n).all (fun i ↦ line (m+i))

set_option maxRecDepth 24000 in
set_option maxHeartbeats 2000000 in
theorem tiny : band 0 32=true := by decide +kernel

end
end A366724.Cairn
#print axioms A366724.Cairn.tiny
end

/- CairnRound -/
section
namespace A366724.Cairn
open Finset 
noncomputable section

open Glyph Chart Ample
variable {a b c d g h k m n r s z w : ℕ}

set_option maxRecDepth 24000 in
set_option maxHeartbeats 2700000 in
theorem midsize : band 1000 32=true := by decide +kernel

theorem part (w : Squarefree n) :
    ∃ k d, k ∈ units ∧ n=k*d ∧ Squarefree d ∧ Odd d ∧ d%3≠0 := by
  let k := n.gcd 6
  have hk : k ∣ 6 := Nat.gcd_dvd_right _ _
  have u := Nat.le_of_dvd (by decide) hk
  have v : k ∈ units := by
    have f : ∀ x : Fin 7, x.val ∣ 6 → x.val ∈ units := by decide
    exact f ⟨k,by omega⟩ hk
  obtain ⟨d,e⟩ := (show k ∣ n from Nat.gcd_dvd_left n 6)
  have z (p : ℕ) (t : p ∣ 6) (j : p ∣ d) : p=1 := by
    have l : p ∣ k := Nat.dvd_gcd (show p ∣ n by rw [e];exact dvd_mul_of_dvd_right j _) t
    exact Nat.isUnit_iff.mp (w _ (show p*p ∣ n by rw [e];exact mul_dvd_mul l j))
  have m := z 2 (by decide)
  have f := z 3 (by decide)
  exact ⟨k,d,v,e,w.squarefree_of_dvd (by rw [e];exact dvd_mul_left _ _),
    Nat.odd_iff.mpr (by omega),by omega⟩

end
end A366724.Cairn
#print axioms A366724.Cairn.midsize
#print axioms A366724.Cairn.part
end

/- CairnApply -/
section
namespace A366724.Cairn
open Finset 
noncomputable section

open Glyph Chart Ample
variable {a b c d g h k m n r s z w : ℕ}

def Known (n : ℕ) := ∀ i ≤ n, line i=true

theorem selected (q : Chart.Cache) (o : Odd d) (p : d%3≠0) (j : k ∈ ks)
    (l : 10 ≤ b) (e : R (b:ℤ)=24*k*d*z^2) : ask d k=true := by
  have h := Chart.must q o p j (by exact_mod_cast l : (10:ℤ) ≤ b) e
  obtain ⟨y,t,f⟩ := List.any_eq_true.mp h
  obtain ⟨a,w⟩ := Bool.and_eq_true_iff.mp f
  exact List.any_eq_true.mpr ⟨y,List.mem_filter.mpr
    ⟨t,yes_root (of_decide_eq_true a)⟩,bne_iff_ne.mpr (of_decide_eq_true w)⟩

theorem couple (q : Chart.Cache) (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*(k*d)) (u : k ∈ units) (o : Odd d) (p : d%3≠0) : both d k=true := by
  obtain ⟨_,bc,r,t⟩ := h
  have i : k ∈ ks ∧ 2*k ∈ ks := by
    simp only [units,List.mem_cons,List.not_mem_nil,or_false] at u
    rcases u with rfl|rfl|rfl|rfl <;> decide
  rw [e] at r t
  push_cast at r t
  apply Bool.and_eq_true_iff.mpr
  refine ⟨selected (z:=z) q o p i.1 l ?_,selected (z:=z) (b:=c) q o p i.2 (by omega) ?_⟩
  · rw [r];ring
  rw [t]
  push_cast
  ring

theorem screen (q : Chart.Cache) (t : Known 2730) (l : 10 ≤ b)
    (h : Jade.hit b c w) (e : w=z^2*n) (u : Squarefree n) (v : n ≤ 2730) :
    n ∈ keep := by
  obtain ⟨k,d,m,r,s,o,p⟩ := part u
  subst n
  have a := couple q l h e m o p
  have f : 0 < k := by
    simp only [units,List.mem_cons,List.not_mem_nil,or_false] at m;omega
  have y := t d ((Nat.le_mul_of_pos_left _ f).trans v)
  rw [line,cheap_yes o p s,Bool.not_true,Bool.false_or] at y
  have g := List.all_eq_true.mp y k m
  rw [limit,a,mul_comm d k,decide_eq_false (not_lt.mpr v)] at g
  simpa using g

end
end A366724.Cairn
#print axioms A366724.Cairn.selected
#print axioms A366724.Cairn.couple
#print axioms A366724.Cairn.screen
end

/- CairnSlices -/
section
namespace A366724.Cairn
open Finset 
noncomputable section

open Glyph Chart Ample
variable {a b c d g h k m n r s z w : ℕ}

def To (n : ℕ) := ∀ m < n, line m=true

theorem first : To 0 := by intro m h;omega

theorem step (a n : ℕ) (p : To a) (q : band a n=true) : To (a+n) := by
  intro i v
  rcases lt_or_ge i a with t|t
  · exact p i t
  have w := List.all_eq_true.mp q (i-a) (List.mem_range.mpr (by omega))
  rwa [Nat.add_sub_of_le t] at w

end
end A366724.Cairn
#print axioms A366724.Cairn.first
#print axioms A366724.Cairn.step
end
