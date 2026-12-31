import LarchEngine
namespace A366724.Dahlia
open Ample Cairn Chart Glyph Larch
variable {a b c d m n p k i x w : ℕ}

def primeCheck (p : ℕ) := decide (2≤p ∧ p<16384) &&
  (List.range 126).all fun i ↦ p%(i+2) != 0 || p<(i+2)^2

theorem primeCheck_ok (h : primeCheck p=true) : p.Prime ∧ p<16384 := by
  obtain ⟨z,s⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨q,l⟩ := of_decide_eq_true z
  refine ⟨?_,l⟩
  by_contra v
  have a := Nat.minFac_sq_le_self (by omega) v
  have k := (Nat.minFac_prime (show p ≠ 1 by omega)).two_le
  have y : p.minFac < 128 := by nlinarith
  have r := List.all_eq_true.mp s (p.minFac-2) (List.mem_range.mpr (by omega))
  rw [Nat.sub_add_cancel k,Nat.mod_eq_zero_of_dvd (Nat.minFac_dvd p)] at r
  simp [not_lt.mpr a] at r

def pool (w d p : ℕ) :=
  (((options p (read4 w)).filter (root p)).flatMap fun i ↦
    (List.range (d/p+1)).map fun j ↦ i+p*j).filter (root d)

theorem contain (e : primeCheck p=true) (u : p ∣ d) (q : cert w p=true)
    (t : x<d) (v : R (x:ℤ)%d=0) : x ∈ pool w d p := by
  obtain ⟨pp,lt⟩ := primeCheck_ok e
  have g := (Int.ofNat_dvd.mpr u).trans (Int.dvd_of_emod_eq_zero v)
  have y : R (↑(x%p:ℕ):ℤ)%p=0 := by
    rw [← (Fjord.modR (Fjord.cm x p)).eq]
    exact Int.emod_eq_zero_of_dvd g
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr g
  unfold R at z
  push_cast at z
  have h := fermat pp lt (x:=x) z (read4 (w>>>56)) (read4 w) q
  refine List.mem_filter.mpr ⟨List.mem_flatMap.mpr ⟨x%p,
    List.mem_filter.mpr ⟨h,yes_root y⟩,
    List.mem_map.mpr ⟨x/p,List.mem_range.mpr ?_,Nat.mod_add_div x p⟩⟩,yes_root v⟩
  exact Nat.lt_succ_of_le (Nat.div_le_div_right t.le)

theorem present (e : primeCheck p=true) (u : p ∣ d) (q : cert w p=true)
    (o : Odd d) (p₀ : d%3≠0) (e₁ : k ∈ ks)
    (b₀ : 10 ≤ b) {z : ℕ} (f : R (b:ℤ)=24*k*d*z^2) :
    (pool w d p).any (fit d k)=true := by
  have dp : 0 < d := by omega
  have v := Fjord.cm b d
  have h : R (↑(b%d:ℕ):ℤ)%d=0 := by
    rw [← (Fjord.modR v).eq,f]
    exact Int.emod_eq_zero_of_dvd (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  refine List.any_eq_true.mpr ⟨b%d,contain e u q (Nat.mod_lt _ dp) h,?_⟩
  unfold fit
  rw [← Chart.complete _ (key o p₀) _ e₁]
  exact bne_iff_ne.mpr (visible o e₁ (by exact_mod_cast b₀) f v)

def alive : List ℕ := [11963,11971,11982,11983,12009,12022,12053,12134,12257,12271,12302,12363,12398,12467,12487,12491,12523,12534,12566,12602,12611,12679,12682,12698,12741,12787,12799,12869,12907,12923,12927,12941,12989,13003,13126,13193,13263,13307,13322,13361,13371,13381,13506,13526,13534,13546,13547,13623,13646,13679,13687,13721,13763,13787,13821,13829,13837,13843,13873,13903,13907,13933,13979,14011,14107,14131,14143,14203,14299,14318,14331,14383,14414,14669,14687,14717,14734,14753,14779,14889,14923,14942,15011,15031,15079,15113,15161,15243,15251,15287]
def pairPass (w d p k : ℕ) :=
  (pool w d p).any (fit d k) && (pool w d p).any (fit d (2*k))

def okay (w n : ℕ) :=
  let p := w%16384
  let k := n.gcd 6
  let d := n/k
  (decide (2≤p ∧ p^2∣n)) || alive.contains n ||
    (primeCheck p && decide (p∣d) && cert (w>>>14) p && !(pairPass (w>>>14) d p k))

theorem permits (l : 10 ≤ b) {z : ℕ} (h : Jade.hit b c m)
    (e : m=z^2*n) (u : Squarefree n) (v : okay w n=true) : n ∈ alive := by
  let k := n.gcd 6
  have hk : k ∣ 6 := Nat.gcd_dvd_right _ _
  have kp := Nat.pos_of_dvd_of_pos hk (by decide)
  have y : k ∈ ks ∧ 2*k ∈ ks := by
    have f : ∀ x : Fin 7, x.val ∣ 6 → x.val ∈ ks ∧ 2*x.val ∈ ks := by decide
    exact f ⟨k,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) hk)⟩ hk
  let d := n/k
  have eq : n=k*d := (Nat.mul_div_cancel' (Nat.gcd_dvd_left n 6)).symm
  have z' (p : ℕ) (t : p ∣ 6) (j : p ∣ d) : p=1 := by
    have y : p ∣ k := Nat.dvd_gcd (show p ∣ n by rw [eq];exact dvd_mul_of_dvd_right j _) t
    exact Nat.isUnit_iff.mp (u _ (show p*p ∣ n by rw [eq];exact mul_dvd_mul y j))
  have m₂ := z' 2 (by decide)
  have m₃ := z' 3 (by decide)
  have o := Nat.odd_iff.mpr (show d%2=1 by omega)
  have t : d%3 ≠ 0 := by omega
  unfold okay at v
  dsimp only at v
  rcases Bool.or_eq_true_iff.mp v with r|r
  · rcases Bool.or_eq_true_iff.mp r with s|s
    · obtain ⟨x,g⟩ := of_decide_eq_true s
      rw [sq] at g
      have := Nat.isUnit_iff.mp (u _ g)
      omega
    exact List.contains_iff_mem.mp s
  obtain ⟨g,s⟩ := Bool.and_eq_true_iff.mp r
  obtain ⟨g,q⟩ := Bool.and_eq_true_iff.mp g
  obtain ⟨g,v⟩ := Bool.and_eq_true_iff.mp g
  have bc := h.2.1
  have i := h.2.2.1
  have j := h.2.2.2
  rw [e,eq] at i j
  push_cast at i j
  have a : pairPass (w>>>14) d (w%16384) k=true := Bool.and_eq_true_iff.mpr
    ⟨present (z:=z) g (of_decide_eq_true v) q o t y.1 l (by rw [i];ring),
     present (b:=c) (z:=z) g (of_decide_eq_true v) q o t y.2 (by omega) (by rw [j];push_cast;ring)⟩
  exact (show False from by rw [show pairPass (w>>>14) (n/n.gcd 6) (w%16384) (n.gcd 6)=true from a] at s; contradiction).elim

def slice (A : ℕ → ℕ) (m n : ℕ) :=
  (List.range n).all (fun i ↦ okay (A (m+i)) (m+i))

def Done (A : ℕ → ℕ) (m : ℕ) := ∀ i : ℕ, 11963 ≤ i → i < m → okay (A i) i=true

theorem start (A : ℕ → ℕ) : Done A 11963 := by intro x h;omega

theorem advance {A : ℕ → ℕ} (a n : ℕ) (p : Done A a) (q : slice A a n=true) :
    Done A (a+n) := by
  intro i l v
  rcases lt_or_ge i a with t|t
  · exact p i l t
  have h := List.all_eq_true.mp q (i-a) (List.mem_range.mpr (by omega))
  rwa [Nat.add_sub_of_le t] at h

end A366724.Dahlia
#print axioms A366724.Dahlia.primeCheck_ok
#print axioms A366724.Dahlia.contain
#print axioms A366724.Dahlia.present
#print axioms A366724.Dahlia.permits
#print axioms A366724.Dahlia.advance

