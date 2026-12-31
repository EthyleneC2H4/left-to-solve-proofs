import MapleCore
namespace A366724.Dahlia
open Ample Glyph Chart Fjord Maple
open Joint Cairn
variable {a b c d k g h i j m n p w r s t z : ℕ}

def anchors : List Site := [⟨-7,17,1,305,5⟩,⟨-5,19,-1,91,18⟩,⟨4,17,1,305,16⟩,
  ⟨-4,7,-3,247,6⟩,⟨3,7,1,247,5⟩,⟨-2,13,-1,133,7⟩,⟨6,23,3,551,12⟩]
set_option maxRecDepth 12000 in
set_option maxHeartbeats 1500000 in
theorem valid : ∀ t ∈ anchors, ∀ k ∈ ks, Spec t k := by decide +kernel

theorem admissible (l : 10 ≤ b) (f : Jade.hit b c w) (e : w=z^2*(k*d))
    (o : Odd d) (a : k ∈ Cairn.units)
    (m : c-b=r*i^2) (w₁ : (g:ℤ)=arc b c) (q : g=s*j^2) :
    anchors.all (extra d k r s (b%d,b%576) (c%d,c%576))=true := by
  have bc := f.2.1
  have h : k ∈ ks ∧ 2*k ∈ ks := by
    simp only [Cairn.units,List.mem_cons,List.not_mem_nil,or_false] at a
    rcases a with rfl|rfl|rfl|rfl <;> decide
  have x : R (b:ℤ)=24*k*d*z^2 := by rw [f.2.2.1,e];push_cast;ring
  have y : R (c:ℤ)=24*(↑(2*k:ℕ))*d*z^2 := by rw [f.2.2.2,e];push_cast;ring
  apply List.all_eq_true.mpr
  intro t v
  have z₁ := valid t v _ h.1
  have pp := z₁.2.1.pos
  by_cases p : t.p ∣ d
  · exact Bool.or_eq_true_iff.mpr (.inl (beq_iff_eq.mpr (Nat.mod_eq_zero_of_dvd p)))
  refine Bool.or_eq_true_iff.mpr (.inr
    (List.any_eq_true.mpr ⟨b%t.p,List.mem_range.mpr (Nat.mod_lt _ pp),List.any_eq_true.mpr
      ⟨c%t.p,List.mem_range.mpr (Nat.mod_lt _ pp),Bool.and_eq_true_iff.mpr
        ⟨Bool.and_eq_true_iff.mpr ⟨path_ok pp f e m w₁ q,
          bne_iff_ne.mpr (side z₁ o p x l (cm _ _))⟩,
        bne_iff_ne.mpr (side (valid t v _ h.2) o p y (by omega) (cm _ _))⟩⟩⟩))


def tighter (d k : ℕ) (p q : ℕ × ℕ) (l : ℕ) : Bool :=
  let r := (delta d p.1 q.1).gcd d*l
  let s := 48*k*d/r
  decide (0 < l ∧ l ∣ 12*k) &&
    signs d p.1 q.1 r s &&
    lattice 288 r s p.2 q.2 &&
    refineAt d k r s q.1 p.2 q.2 &&
    anchors.all (extra d k r s p q)

def probe (d k : ℕ) : Bool :=
  (pts d k).any fun p ↦ (pts d (2*k)).any fun q ↦
    (List.range (12*k+1)).any (tighter d k p q)

theorem screen (cache : Chart.Cache) (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*(k*d)) (u : k ∈ units) (o : Odd d) (p : d%3≠0) :
    probe d k=true := by
  have kp : 0 < k := by simp only [units,List.mem_cons,List.not_mem_nil,or_false] at u;omega
  obtain ⟨g,y,gg,t⟩ := extract h
  obtain ⟨a,i,j,a₁,a₂,f₁,f₂⟩ := select kp o gg e t
  have bc := h.2.1
  have t₁ : k ∈ ks ∧ 2*k ∈ ks := by
    simp only [units,List.mem_cons,List.not_mem_nil,or_false] at u
    rcases u with rfl|rfl|rfl|rfl <;> decide
  have m := h.2.2.1
  have n := h.2.2.2
  rw [e] at m n
  push_cast at m n
  have left := ticket (z:=z) cache o p t₁.1 l (by rw [m];ring)
  have right := ticket (b:=c) (z:=z) cache o p t₁.2 (by omega) (by rw [n];push_cast;ring)
  refine List.any_eq_true.mpr ⟨_,left,List.any_eq_true.mpr ⟨_,right,List.any_eq_true.mpr
    ⟨a,List.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_of_dvd (by positivity) a₁)),?_⟩⟩⟩
  have dp : 0 < d := by have := Nat.odd_iff.mp o;omega
  unfold tighter
  dsimp only
  rw [(shift bc dp).gcd_eq]
  have v : (b:ℤ) ≡ (b%576:ℕ) [ZMOD (288:ℕ)] :=
    (cm b 576).of_dvd (by norm_num)
  have w : (c:ℤ) ≡ (c%576:ℕ) [ZMOD (288:ℕ)] :=
    (cm c 576).of_dvd (by norm_num)
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨Bool.and_eq_true_iff.mpr ⟨decide_eq_true ⟨a₂,a₁⟩,sign_pass o bc f₁ y f₂⟩,
    lattice_pass (Or.inl rfl) v w h f₁ y f₂⟩,refine_pass h e f₁ y f₂⟩,admissible l h e o u f₁ y f₂⟩


def reject (n : ℕ) := decide (n ∣ 6) || !(probe (n/n.gcd 6) (n.gcd 6))

theorem extend_list {xs : List ℕ} (h : reject n=true) (t : xs.all reject=true) :
    (n::xs).all reject=true := by rw [List.all_cons,h,t];rfl

theorem ruled_out (cache : Chart.Cache) (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) (a : reject n=true) : False := by
  let k := n.gcd 6
  have hk : k ∣ 6 := Nat.gcd_dvd_right _ _
  have kp := Nat.pos_of_dvd_of_pos hk (by decide)
  have v : k ∈ units := by
    have f : ∀ x : Fin 7, x.val ∣ 6 → x.val ∈ units := by decide
    exact f ⟨k,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) hk)⟩ hk
  let d := n/k
  have eq : n=k*d := (Nat.mul_div_cancel' (Nat.gcd_dvd_left n 6)).symm
  have z' (p : ℕ) (t : p ∣ 6) (j : p ∣ d) : p=1 := by
    have y : p ∣ k := Nat.dvd_gcd (show p ∣ n by rw [eq];exact dvd_mul_of_dvd_right j _) t
    exact Nat.isUnit_iff.mp (u _ (show p*p ∣ n by rw [eq];exact mul_dvd_mul y j))
  have m := z' 2 (by decide)
  have f := z' 3 (by decide)
  have e' : w=z^2*(k*d) := by rw [← eq,e]
  have r := screen cache l h e' v (Nat.odd_iff.mpr (by omega)) (by omega)
  change (decide (n ∣ 6) || !(probe d k))=true at a
  rw [decide_eq_false (Jade.outside h e),r] at a
  contradiction

end A366724.Dahlia
#print axioms A366724.Dahlia.valid
#print axioms A366724.Dahlia.admissible
#print axioms A366724.Dahlia.screen
#print axioms A366724.Dahlia.extend_list
#print axioms A366724.Dahlia.ruled_out
