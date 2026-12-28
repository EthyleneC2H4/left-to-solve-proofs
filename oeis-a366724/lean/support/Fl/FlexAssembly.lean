import FlexFit

namespace A366724.Flex
open Nine
variable {k d a b c g r : ℤ} {w : Eight} {s z t e : ℤ → ℤ}

theorem project {q : Part} (ok : Ready q w (tab s))
    (hit : ∀ i, |i| ≤ 4 →
      24*d^2*z i = a*i+b*i^2+c*s i+g*(i*s i) -
       4*d*k*(i^3+3*(s i)^2)+6*k^2*(i^2*s i)+e i) :
    24*d^2*dot w z = -4*d*k*U w (tab s)+6*k^2*V w (tab s)+dot w e := by
  obtain ⟨h1,h2,h3,h4,_⟩ := ok
  have x1 := hit (-1) (by decide)
  have x2 := hit 1 (by decide)
  have x3 := hit (-2) (by decide)
  have x4 := hit 2 (by decide)
  have x5 := hit (-3) (by decide)
  have x6 := hit 3 (by decide)
  have x7 := hit (-4) (by decide)
  have x8 := hit 4 (by decide)
  unfold U V
  simp only [dot,moment,eval8,tab] at h1 h2 h3 h4 ⊢
  linear_combination w.a*x1+w.b*x2+w.c*x3+w.d*x4+w.e*x5+w.f*x6+w.g*x7+w.h*x8
    +a*h1+b*h2+c*h3+g*h4



theorem forbid {q : Part} (p : Chain k b d r s t) (x : Spot q k d) (h : Deck q (seed q)) :
    False := by
  obtain ⟨w,ok⟩ := Flex.extract h (p.shapes x)
  let W i := t i-r
  let E i := Seven.tailX k d i (s i) (t i)
  have pr := project (z:=W) (e:=E) ok (fun i r ↦ Seven.projected (p.hits i r))
  obtain ⟨_,_,_,_,l,u⟩ := ok
  have w0 := fee (s:=s) x w (fun _ ip ↦ p.ceiling ip)
  have w1 := fee (s:=s) x (neg w) (fun _ ip ↦ p.ceiling ip)
  rw [mirror] at w1
  exact contradiction x l (charge_pos _ _ _) w0 u (charge_pos _ _ _) w1 pr

def Hit (k b d r : ℤ) := ∀ i : ℤ, |i| ≤ 4 → ∃ u v, Seven.Token (k+i) u v ∧
  Seven.cost (k+i) u v=Seven.cost k d r + Seven.change k b i

theorem assemble (kp : 22000 ≤ k) (bp : 0 ≤ b ∧ 10*b ≤ 121*k^2)
    (core : Seven.Token k d r) (near : Flex.Zone k (Seven.cost k d r))
    (pts : Hit k b d r) : ∃ s t, Chain k b d r s t := by
  have all (i : ℤ) : ∃ x y : ℤ, (i=0 → x=0) ∧
      (|i| ≤ 4 → Seven.Token (k+i) (d+x) y ∧
        Seven.cost (k+i) (d+x) y=Seven.cost k d r + Seven.change k b i) := by
    by_cases a : i=0
    · subst i
      exact ⟨0,r,fun _ ↦ rfl,fun _ ↦ by simpa [Seven.change] using core⟩
    by_cases g : |i| ≤ 4
    · obtain ⟨u,v,t,c⟩ := pts i g
      exact ⟨u-d,v,fun h ↦ (a h).elim,fun _ ↦ by rw [show d+(u-d)=u by ring];exact ⟨t,c⟩⟩
    exact ⟨0,0,fun _ ↦ rfl,fun h ↦ (g h).elim⟩
  choose s t ht using all
  exact ⟨s,t,kp,centered kp core near,bp,core,(ht 0).1 rfl,fun i h ↦ ((ht i).2 h).1,
    fun i h ↦ ((ht i).2 h).2⟩

end A366724.Flex
#print axioms A366724.Flex.assemble
#print axioms A366724.Flex.forbid
