import ChordReach
import ArcBin68
import ArcBin70
import ArcBin72
import ArcBin74
import ArcBin76
import ArcBin78
namespace A366724.Chord

theorem stop {k b : ℤ} (kp : 560 ≤ k) (bp : headingOK k b) (vis : Window k b) : False := by
  obtain ⟨d,r,token,h,g⟩ := vis
  have one (q : Sector) (s : Complete q (seeds q)) (l : 68 ≤ q.l) (lh : q.l < q.h)
      (u : q.h ≤ 80) (a : q.l*k ≤ 100*d) (c : 100*d ≤ q.h*k) : False :=
    exclude ⟨l,lh,u,kp,a,c⟩ s kp h bp token g
  obtain ⟨le,he⟩ := h
  rcases le_or_gt (100*d) (70*k) with h68|r68
  · exact one arc68 done68 (by decide) (by decide) (by decide)
      (by change 68*k ≤ 100*d; omega) h68
  rcases le_or_gt (100*d) (72*k) with h70|r70
  · exact one arc70 done70 (by decide) (by decide) (by decide)
      (by change 70*k ≤ 100*d; omega) h70
  rcases le_or_gt (100*d) (74*k) with h72|r72
  · exact one arc72 done72 (by decide) (by decide) (by decide)
      (by change 72*k ≤ 100*d; omega) h72
  rcases le_or_gt (100*d) (76*k) with h74|r74
  · exact one arc74 done74 (by decide) (by decide) (by decide)
      (by change 74*k ≤ 100*d; omega) h74
  rcases le_or_gt (100*d) (78*k) with h76|r76
  · exact one arc76 done76 (by decide) (by decide) (by decide)
      (by change 76*k ≤ 100*d; omega) h76
  exact one arc78 done78 (by decide) (by decide) (by decide)
      (by change 78*k ≤ 100*d; omega) he

theorem short_span {v x m K : ℕ} {u : ℕ → ℕ}
    (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (near : K ≤ 16*v) (lo : 600 ≤ K) (hi : K < 25000) :
    K ≤ u 0+17 := by
  by_contra! big
  obtain ⟨a,b,h,g,r⟩ := Rotation.required hv hm p e near lo hi (by omega)
  exact stop h g r
end A366724.Chord
#check @A366724.Chord.short_span
#print axioms A366724.Chord.stop
#print axioms A366724.Chord.short_span
