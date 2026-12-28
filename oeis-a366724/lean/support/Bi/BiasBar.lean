import ChordStage
namespace A366724.Bias
open Seven (heading)

def level (k : ℕ) := 4*(k:ℤ)^3 + 18*(k:ℤ)^2-2*k+66

theorem increment {k : ℕ} (p : 560 ≤ k) :
    12*(k:ℤ)^2 ≤ level (k+1)-level k ∧
    10*(level (k+1)-level k) ≤ 121*((k:ℤ)+1)^2 := by
  have t : (560:ℤ) ≤ k := by omega
  have v := mul_le_mul_of_nonneg_right t (Int.natCast_nonneg k)
  unfold level
  push_cast
  constructor <;> linarith only [t,v,sq_nonneg (k:ℤ)]

theorem growth {j k : ℕ} (a : 560 ≤ j) (b : j ≤ k) :
    12*((k:ℤ)-j)*(j:ℤ)^2 ≤ level k-level j := by
  induction k,b using Nat.le_induction with
  | base => simp
  | succ k jk ih =>
    have z := pow_le_pow_left₀ (Int.natCast_nonneg j) (show (j:ℤ) ≤ k by omega) 2
    rw [Nat.cast_succ]
    linarith only [ih,z,(increment (by omega : 560 ≤ k)).1]

theorem seek {j k : ℕ} {L H w : ℤ} (a : 560 ≤ j) (jk : j ≤ k)
    (lh : 0 ≤ L) (hh : 121 ≤ H)
    (left : 10*level j-H*j^2 ≤ w) (right : w ≤ 10*level k+L*k^2) :
    ∃ y : ℕ, j ≤ y ∧ y ≤ k ∧ -L*y^2 ≤ 10*level y-w ∧ 10*level y-w ≤ H*y^2 := by
  induction k,jk using Nat.le_induction with
  | base => exact ⟨j,le_rfl,le_rfl,by linarith only [right],by linarith only [left]⟩
  | succ k jk ih =>
    rcases le_or_gt w (10*level k+L*k^2) with l|l
    · obtain ⟨y,a,b,h⟩ := ih l
      exact ⟨y,a,by omega,h⟩
    refine ⟨k+1,by omega,le_rfl,by linarith only [right],?_⟩
    rw [Nat.cast_succ]
    have g := (increment (by omega : 560 ≤ k)).2
    linarith only [g,l,mul_le_mul_of_nonneg_right hh (sq_nonneg ((k:ℤ)+1)),
      mul_nonneg lh (sq_nonneg (k:ℤ))]

theorem choose_bar {j k m L H : ℕ} (a : 560 ≤ j) (jk : j ≤ k)
    (hh : 121 ≤ H) (mp : 1 ≤ m)
    (len : 240*m ≤ (120*(k-j)+L+H)*j^2) :
    ∃ y n : ℕ, j ≤ y ∧ y ≤ k ∧
      -(L:ℤ)*y^2 ≤ 10*heading y n m ∧ 10*heading y n m ≤ H*(y:ℤ)^2 := by
  let M : ℤ := 10*level k+L*(k:ℤ)^2
  have u : (560:ℤ) ≤ k := by omega
  have f := mul_le_mul_of_nonneg_right u (Int.natCast_nonneg k)
  have kp : 0 ≤ M := by
    unfold M level
    linarith only [f,u,show 0 ≤ (k:ℤ)^3 by positivity,
      show 0 ≤ (L:ℤ)*k^2 by positivity]
  have sm : 0 < 240*(m:ℤ) := by positivity
  let n := (M/(240*m)).toNat
  have ne : (n:ℤ)=M/(240*m) := Int.toNat_of_nonneg (Int.ediv_nonneg kp sm.le)
  have er : 0 ≤ M-240*m*(n:ℤ) ∧ M-240*m*(n:ℤ)<240*m := by
    rw [ne,← Int.emod_def]
    exact ⟨Int.emod_nonneg _ sm.ne',Int.emod_lt_of_pos _ sm⟩
  have big : 240*(m:ℤ) ≤ (120*((k:ℤ)-j)+L+H)*(j:ℤ)^2 := by
    have t := Int.ofNat_le.mpr len
    push_cast [Nat.cast_sub jk] at t
    exact t
  have h := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (Int.natCast_nonneg j)
    (show (j:ℤ) ≤ k by omega) 2) (Int.natCast_nonneg L)
  have g := growth a jk
  unfold M at er
  obtain ⟨y,y0,yk,w,z⟩ := seek (w:=240*(m:ℤ)*n) (H:=H) a jk (Int.natCast_nonneg L)
    (by omega) (by linarith only [big,h,g,er.2]) (by linarith only [er.1])
  refine ⟨y,n,y0,yk,?_⟩
  unfold level at w z
  unfold heading
  constructor <;> linarith only [w,z]

end A366724.Bias
#print axioms A366724.Bias.choose_bar
