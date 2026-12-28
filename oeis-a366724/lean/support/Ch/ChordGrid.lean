import ChordStage
namespace A366724.Chord
open Local
open Seven (value heading Token cost change motion)
variable {K k v x m n : ℕ}

theorem choose (_big : 560 ≤ k) (small : 2400*m ≤ 51*k^3) (hm : 1 ≤ m) (x v : ℕ) :
    ∃ y : ℤ, (m:ℤ) ∣ y-x ∧ band k (value k v y) := by
  let a := 357*(k:ℤ)^3-100*value k v x
  let q := a/(2400*m)
  have pos : 0 < 2400*(m:ℤ) := by positivity
  have small1 : 2400*(m:ℤ) ≤ 51*(k:ℤ)^3 := by exact_mod_cast small
  have p : 0 ≤ a-2400*(m:ℤ)*q ∧ a-2400*(m:ℤ)*q < 2400*m := by
    unfold q
    rw [← Int.emod_def]
    exact ⟨Int.emod_nonneg _ pos.ne',Int.emod_lt_of_pos _ pos⟩
  refine ⟨(x:ℤ)-m*q,⟨-q,by ring⟩,?_⟩
  have y : value k v ((x:ℤ)-m*q) = value k v x + 24*m*q := by unfold value;ring
  unfold a at p
  rw [y]
  constructor <;> linarith only [p.1,p.2,small1]

def Window (k b : ℤ) : Prop :=
  ∃ d r, Token k d r ∧ ratio k d ∧ visits k b d r

theorem feasible (big : 560 ≤ k) (vk : v+3 ≤ k)
    (sm : 2400*m ≤ 51*k^3) (be : headingOK k (heading k n m))
    (left : x < start (k-3)) (right : k+3 < K)
    (hm : 1 ≤ m) (p : ∀ j : ℕ, x+j*m < start K → pos v (x+j*m)) :
    Window k (heading k n m) := by
  obtain ⟨y,md,z⟩ := choose big sm hm x v
  have hits (i : ℤ) (w : |i| ≤ 3) :
      ∃ d t, Token (k+i) d t ∧ cost (k+i) d t = value k v y+change k (heading k n m) i := by
    have ix := abs_le.mp w
    let j := ((k:ℤ)+i).toNat
    have e : (j:ℤ)=k+i := by unfold j;omega
    obtain ⟨fl,fu⟩ := remains big z be w
    have h := motion e y n m v
    rw [← h,← e] at fl fu
    rw [← h,← e]
    refine select_hit (m:=m) (K:=K) (by omega) (by omega)
      (left.trans_le (start_mono (by omega))) (by omega) p ?_ fl fu
    rw [show y+i*n*m-x=(y-x)+i*n*m by ring]
    exact dvd_add md (dvd_mul_left _ _)
  obtain ⟨d,t,ht,eq⟩ := hits 0 (by decide)
  simp [change] at ht eq
  refine ⟨d,t,ht,center (by exact_mod_cast big : (560:ℤ) ≤ k) ht (by rwa [eq]),?_⟩
  intro i wi
  rw [eq]
  exact hits i wi

theorem transverse (big : 560 ≤ k) (vk : v+3 ≤ k)
    (nm : 8 ≤ n) (lo : Arc.rate k ≤ n*m) (hi : n*m ≤ Arc.rate (k+1))
    (left : x < start (k-3)) (right : k+4 < K)
    (hm : 1 ≤ m) (p : ∀ j : ℕ, x+j*m < start K → pos v (x+j*m)) :
    ∃ a b : ℤ, 560 ≤ a ∧ headingOK a b ∧ Window a b := by
  obtain ⟨j,l,u,bt⟩ := choose_center big lo hi
  have step := (pace big hi nm).trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left l 3))
  exact ⟨j,heading j n m,by omega,bt,feasible (K:=K) (x:=x) (k:=j) (v:=v) (by omega)
    (by omega) step bt (left.trans_le (start_mono (by omega))) (by omega) hm p⟩

end A366724.Chord
#print axioms A366724.Chord.transverse
