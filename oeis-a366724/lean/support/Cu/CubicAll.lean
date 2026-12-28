import CubicPhase
import SampleAll

namespace A366724.Jet
variable {K S v x m : ℕ} {u : ℕ → ℕ}

theorem window (hv : 2 ≤ v) (sv : v ≤ 4) (hm : 1 ≤ m) (h : Cross.path v x m u)
    (endp : K=u (v+1)) (width : K+2=u 0+S) (wide : 10^233*S < K) :
    Window K S m (384*(x+1)+576*m) := by
  have kp := (Step2048.distant hv hm h).2
  have a := Cross.path_mono h (Nat.zero_le (v+1)) le_rfl
  have l := (Trio.any_box hv (h 0 (by omega))).1
  have z := (Trio.any_box hv (h (v+1) le_rfl)).2
  rw [zero_mul,add_zero] at l
  rw [← endp] at z
  have s := Span.amount hv hm h endp
  rw [show K+2-u 0=S by omega] at s
  have b := Nat.mul_le_mul_right S (by decide +kernel : (2:ℕ)^36 ≤ 10^233)
  exact build hv sv (by omega) (by omega) hm width wide rfl l z
    ((Sample.all hv hm h endp width).tighter (b.trans_lt wide)) s

theorem height (hv : 2 ≤ v) (hm : 1 ≤ m) (h : Cross.path v x m u)
    (endp : K=u (v+1)) (width : K+2=u 0+S) :
    K^14 ≤ (10^31*S)^17 := by
  have kp := (Step2048.distant hv hm h).2
  have s := Cross.path_mono h (Nat.zero_le (v+1)) le_rfl
  rcases le_or_gt K (10^233*S) with small|far
  · exact basic (by omega) (Sample.all hv hm h endp width).base small
  have b := Nat.mul_le_mul_right S (by decide +kernel : (4096:ℕ) ≤ 10^233)
  rcases lt_or_ge 4 v with large|vl
  · have w := Span.close hv hm h
    rw [← endp,show K+2-u 0=S by omega] at w
    exact many large (b.trans_lt far) w
  have vk : v < u 0 := by omega
  obtain ⟨j,c⟩ := samples hv vl h vk endp
  have r := (window hv vl hm h endp width far).conflict c far
  exact r.le.trans (Nat.pow_le_pow_left
    (Nat.mul_le_mul_right S (by decide : (10:ℕ)^17 ≤ 10^31)) 17)

theorem result (hv : 2 ≤ v) (hm : 1 ≤ m) (h : Cross.path v x m u) :
    u (v+1)^14 ≤ (10^31*(u (v+1)+2-u 0))^17 := by
  have := Cross.path_mono h (Nat.zero_le (v+1)) le_rfl
  exact height hv hm h rfl (by omega)

theorem stride (hv : 2 ≤ v) (hm : 1 ≤ m) (h : Cross.path v x m u) (endp : K=u (v+1)) :
    K^65 < (120*10^31*(v+1)*m)^17 := by
  have w := result hv hm h
  rw [← endp] at w
  have p := Nat.mul_le_mul_left ((K^3)^17) w
  rw [← mul_pow,← pow_mul,← pow_add] at p
  exact p.trans_lt (Nat.pow_lt_pow_left
    (by linarith only [Span.amount hv hm h endp]) (by decide))

end A366724.Jet
#check @A366724.Jet.result
#check @A366724.Jet.stride
#print axioms A366724.Jet.result
#print axioms A366724.Jet.stride

