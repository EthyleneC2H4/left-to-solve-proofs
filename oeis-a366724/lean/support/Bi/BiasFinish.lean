import BiasSlot
import BiasWindow
import BiasM68
import BiasM69
import BiasM70
import BiasP69
import BiasP70

namespace A366724.Bias
open Seven (Token cost heading)
variable {K A v x m k n : ℕ} {g : Bool}

theorem no_side {k b d r : ℤ} (kp : 590 ≤ k) (bp : headingOK k b) (c : Token k d r)
    (h : band g k (cost k d r)) (p : Chord.visits k b d r)
    (lo : low g*k^2 ≤ 10*b) (hi : 10*b ≤ high g*k^2) : False := by
  obtain ⟨dc,dh,l⟩ := center kp c h
  have ld := dc.1
  have one (q : Chord.Sector) (s : Complete g q (seeds g q)) (h0 : 68 ≤ q.l)
      (ht : q.l < q.h) (r0 : q.h ≤ 71)
      (a : q.l*k ≤ 100*d) (w : 100*d ≤ q.h*k) : False :=
    exclude ⟨h0,ht,by omega,by omega,a,w⟩ r0 s lo hi (by omega) dc bp c p
  cases g
  · rcases le_or_gt (100*d) (69*k) with t|t
    · exact one arcM68 doneM68 (by decide) (by decide) (by decide) ld t
    rcases le_or_gt (100*d) (70*k) with u|u
    · exact one arcM69 doneM69 (by decide) (by decide) (by decide) t.le u
    exact one arcM70 doneM70 (by decide) (by decide) (by decide) u.le dh
  · rcases le_or_gt (100*d) (70*k) with t|t
    · exact one arcP69 doneP69 (by decide) (by decide) (by decide) (l rfl) t
    exact one arcP70 doneP70 (by decide) (by decide) (by decide) t.le dh

theorem stop (big : 590 ≤ k) (vk : v+3 ≤ k)
    (sm : 24000*m ≤ (3185-bottom g)*(k:ℤ)^3)
    (l : low g*(k:ℤ)^2 ≤ 10*heading k n m) (h : 10*heading k n m ≤ high g*(k:ℤ)^2)
    (left : x < Local.start (k-3)) (right : k+3 < K)
    (hm : 1 ≤ m) (p : ∀ j : ℕ, x+j*m < Local.start K → Local.pos v (x+j*m)) : False := by
  have bp : headingOK k (heading k n m) := by
    unfold headingOK
    cases g <;> norm_num [low,high] at l h <;> rw [abs_le] <;>
      constructor <;> linarith only [l,h,sq_nonneg (k:ℤ)]
  obtain ⟨d,r,c,z,t⟩ := feasible big vk sm bp left right hm p
  exact no_side (by omega) bp c z t l h

end A366724.Bias

namespace A366724.Narrowing
open Seven (heading)
variable {v x m K : ℕ} {u : ℕ → ℕ}

theorem eight_span (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (near : K ≤ 16*v) (lo : 600 ≤ K) (hi : K < 25000) :
    K ≤ u 0+8 := by
  have d := brief hv hm p e near lo hi
  by_contra! many
  obtain ⟨k,n,a,c,h,j,f,g⟩ := d.bar (by omega)
  have top := d.short
  have left := Local.as_pos (p 0 (by omega))
  have right := (Local.as_pos (p _ le_rfl)).2.2.1
  rw [zero_mul,add_zero] at left
  rw [← e] at right
  have vk : v+3 ≤ k := by have := left.2.1;omega
  have l : x < Local.start (k-3) := left.2.2.2.trans_le (Local.start_mono (by omega))
  have pts (t : ℕ) (u0 : x+t*m < Local.start K) : Local.pos v (x+t*m) := by
    have y : t ≤ v+1 := Nat.le_of_mul_le_mul_right (by omega : t*m ≤ (v+1)*m) hm
    exact (Local.as_pos (p _ y)).1
  rcases lt_or_ge (heading k n m) 0 with z|z
  · have w := g z
    refine Bias.stop (g:=false) (n:=n) (by omega) vk ?_ ?_ ?_ l (by omega) hm pts
    · norm_num [Bias.bottom]
      exact_mod_cast d.lower a w
    · change (-140:ℤ)*(k:ℤ)^2 ≤ _
      exact h
    · norm_num [Bias.high]
      linarith only [z]
  rcases le_or_gt (10*heading k n m) (121*(k:ℤ)^2) with y|y
  · have v0 : Chord.headingOK k (heading k n m) := ⟨z,y⟩
    exact Chord.stop (by omega) v0
      (Chord.feasible (by omega) vk (d.mid a) v0 l (by omega) hm pts)
  have w := f y
  refine Bias.stop (g:=true) (n:=n) (by omega) vk ?_ y.le j l (by omega) hm pts
  norm_num [Bias.bottom]
  exact_mod_cast d.upper a w

end A366724.Narrowing
#check @A366724.Narrowing.eight_span
#print axioms A366724.Bias.stop
#print axioms A366724.Narrowing.eight_span
