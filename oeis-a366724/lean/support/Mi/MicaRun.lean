import MicaAdd
namespace A366724.Briar.Mica
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section
variable {a b p : Bin} {P Q R : W.Point}

theorem same_scale (s x y : ℚ) :
    same s (s*x) (s*y)=s^4*same 1 x y := by unfold same;ring

theorem double_scale (s x : ℚ) :
    plus s (s*x)-minus s (s*x)=s^4*mid x x := by unfold plus minus mid;ring

theorem twice (h : Has a (V P)) : Has (dub a) (V (P+P)) := by
  have z := (law P P).2
  rw [sub_self,null,add_zero] at z
  apply dub_bound h (sign _).1
  rw [same_scale,double_scale,mul_left_comm,z]

theorem add (e : 0 < p.lo) (f : Has p (V P)) (h : Has a (V Q))
    (k : Has b (V R)) (d : R-Q=P) : Has (link p a b) (V (Q+R)) := by
  have z := (law Q R).1
  rw [← neg_sub R Q,d,reflect] at z
  apply link_bound e f h k
  rw [same_scale]
  generalize (S:ℚ)=s
  linear_combination s^6*z

def At (w : Pair) (P : W.Point) (n : ℕ) :=
  Has w.1 (V (n • P)) ∧ Has w.2 (V ((n+1) • P))

theorem steps (e : 0 < p.lo) (v : Has p (V P)) (k n : ℕ) (h : n < 2^k) :
    At (run p k n) P n := by
  induction k generalizing n with
  | zero =>
    have t : n=0 := by norm_num at h;omega
    rw [t,run,At,zero_nsmul,null,zero_add,one_nsmul]
    refine ⟨?_,v⟩
    change ((0:ℕ):ℚ) ≤ S*0 ∧ (S:ℚ)*0 ≤ (0:ℕ)
    rw [mul_zero,Nat.cast_zero]
    exact ⟨le_rfl,le_rfl⟩
  | succ k ih =>
    rw [pow_succ] at h
    have t := ih (n/2) (by omega)
    have g := add e v t.1 t.2 (by rw [succ_nsmul,add_sub_cancel_left])
    rw [run,hop,At]
    split
    · next x =>
      have u : n%2=1 := of_decide_eq_true x
      exact ⟨by simpa only [← add_nsmul,show n/2+(n/2+1)=n by omega] using g,
        by simpa only [← add_nsmul,show (n/2+1)+(n/2+1)=n+1 by omega] using twice t.2⟩
    next x =>
      have u : ¬n%2=1 := fun y ↦ x (decide_eq_true y)
      exact ⟨by simpa only [← add_nsmul,show n/2+n/2=n by omega] using twice t.1,
        by simpa only [← add_nsmul,show n/2+(n/2+1)=n+1 by omega] using g⟩

theorem small_time (v : Has p (V P)) (u : near p=true) :
    100*4^1280*V (times • P)<1 := by
  obtain ⟨g,t⟩ := of_decide_eq_true u
  have f : S*V (times • P) ≤ (result p).hi := (steps g v 1291 times adequate).1.2
  have e : 100*(4:ℚ)^1280*(result p).hi < (S:ℚ) := by exact_mod_cast t
  have r : (0:ℚ) ≤ 100*4^1280 := mul_nonneg (by norm_num) (pow_nonneg (by norm_num) _)
  apply lt_of_mul_lt_mul_left _ pos.le
  rw [mul_left_comm,mul_one]
  exact (mul_le_mul_of_nonneg_left f r).trans_lt e

theorem large_time (v : Has p (V P)) (u : far p=true) :
    1 < 4*V (times • P) := by
  obtain ⟨g,t⟩ := of_decide_eq_true u
  have f : ((result p).lo:ℚ) ≤ S*V (times • P) := (steps g v 1291 times adequate).1.1
  have e : (S:ℚ) < 4*((result p).lo:ℚ) := by exact_mod_cast t
  apply lt_of_mul_lt_mul_left _ pos.le
  rw [mul_one,mul_left_comm]
  exact e.trans_le (mul_le_mul_of_nonneg_left f (by norm_num))

end
end A366724.Briar.Mica
#print axioms A366724.Briar.Mica.steps
#print axioms A366724.Briar.Mica.small_time
#print axioms A366724.Briar.Mica.large_time
