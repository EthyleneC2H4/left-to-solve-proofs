import EndsFrame
namespace A366724.LastFour.Frame
variable {r d b t n : ℕ} (w : Frame r d b t)
include w

theorem earlier (dr : d ≤ r) (h : early r d n=true) : n < b := by
  by_contra! l
  have a := w.lo
  rw [early,Bool.or_eq_true,decide_eq_true_eq] at h
  exact h.elim (by omega) (fun q ↦ w.bottom le_rfl dr ((ordered w.dp dr a l).1 q))

theorem later (dr : d ≤ r) (hp : lower r ≤ n) (h : late r d n=true) : b < n := by
  by_contra! l
  have a := w.hi
  rw [late,Bool.or_eq_true,decide_eq_true_eq] at h
  rcases h with h|h
  · omega
  exact w.top le_rfl ((ordered w.dp dr hp l).2 h)

theorem not_site (dr : d ≤ r) : site r d ≠ true := by
  intro s
  let k := hint r d
  have g : lower r ≤ k+1 := by
    have h := w.lo.trans w.hi
    dsimp only [k,hint]
    omega
  change (early r d k && late r d (k+1) ||
    early r d (k-3) && late r d (k+4) &&
      every (fun i ↦ point r d (k-2+i)) 6)=true at s
  simp only [Bool.or_eq_true,Bool.and_eq_true] at s
  rcases s with ⟨a,c⟩|⟨⟨a,c⟩,f⟩
  · have j := w.earlier dr a
    have z := w.later dr g c
    omega
  have j := w.earlier dr a
  have z := w.later dr (by omega : lower r ≤ k+4) c
  have y := every_spec (i:=b-(k-2)) f (by omega)
  rw [Nat.add_sub_of_le (by omega : k-2 ≤ b)] at y
  exact w.exclude dr y

theorem contradiction (ok : check r=true) : False := by
  let i := bisect (fun d ↦ left r d (upper r)) 13 0 r
  let j := bisect (fun d ↦ !right r d (lower r)) 13 0 r+1
  change (decide (i ≤ r ∧ 0 < j ∧ j ≤ r) && (decide (i=0) || left r i (upper r)) &&
    right r j (lower r) && every (fun k ↦ site r (i+1+k)) (j-(i+1)))=true at ok
  simp only [Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨⟨ir,jp,jr⟩,a⟩,h⟩,f⟩ := ok
  have dp := w.dp
  have lo : i < d := by
    by_contra! z
    have q := (ordered (dp.trans z) ir w.lo w.hi).1
    exact a.elim (by omega) (fun x ↦ w.bottom z ir (q x))
  have hi : d < j := by
    by_contra! z
    exact w.top z ((ordered jp jr le_rfl w.lo).2 h)
  have y := every_spec (i:=d-(i+1)) f (by omega)
  rw [Nat.add_sub_of_le lo] at y
  exact w.not_site (hi.le.trans jr) y

end A366724.LastFour.Frame
#print axioms A366724.LastFour.Frame.not_site
#print axioms A366724.LastFour.Frame.contradiction
