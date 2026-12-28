import PrefixArc
namespace A366724.Restore
open Local RowTest
variable {k j s L B y D m p : ℕ} {rev : Bool}

def SampleRun (k m : ℕ) (rev : Bool) (B L : ℕ) :=
  ∀ z, B ≤ z → z ≤ L → z ≡ B [MOD m] → Pass k (orient k rev z)

theorem mark_inside (g : SampleRun k m rev B L) (bot : B ≤ y) (hj : 2 ≤ j) (jk : j < k)
    (h : y ≡ B [MOD m]) (a : Local.span k j ≤ y)
    (b : y ≤ Local.span k (j+1)) (c : Local.span k (j+1) ≤ L) :
    Seen k rev j y :=
  ⟨hj,jk,a,b,g y bot (b.trans c) h⟩

theorem fly (g : SampleRun k m rev B L) (bot : B ≤ y) (md : m ∣ D) (hp : 1 ≤ p)
    (hj : 2 ≤ j) (jk : j+3*p < k) (eq : y ≡ B [MOD m])
    (h : y ≤ Local.span k (j+1)) (last : Local.span k (j+3*p) ≤ y+3*D)
    (room : Local.span k (j+3*p+1) ≤ L)
    (pace : ∀ i, j ≤ i → i ≤ j+2*p+1 → Local.span k i+D ≤ Local.span k (i+p))
    (l : lock k rev j p) : False := by
  have b0 := pace j le_rfl (by omega)
  have b1 := pace (j+p) (by omega) (by omega)
  have b2 := pace (j+2*p) (by omega) (by omega)
  have c0 := pace (j+1) (by omega) (by omega)
  have c1 := pace (j+p+1) (by omega) (by omega)
  have c2 := pace (j+2*p+1) (by omega) le_rfl
  rw [show j+p+p=j+2*p by omega] at b1
  rw [show j+2*p+p=j+3*p by omega] at b2
  rw [show j+1+p=j+p+1 by omega] at c0
  rw [show j+p+1+p=j+2*p+1 by omega] at c1
  rw [show j+2*p+1+p=j+3*p+1 by omega] at c2
  have cp (i : ℕ) (a : i ≤ j+3*p) : Local.span k (i+1) ≤ L :=
    (Local.span_mono k (by omega : i+1 ≤ j+3*p+1)).trans room
  have a := mark_inside g bot hj (by omega) eq (by omega) h (cp _ (by omega))
  have b := mark_inside g (by omega) (show 2 ≤ j+p by omega) (by omega) (keep md eq 1)
    (by omega) (by omega) (cp _ (by omega))
  have c := mark_inside g (by omega) (show 2 ≤ j+2*p by omega) (by omega) (keep md eq 2)
    (by omega) (by omega) (cp _ (by omega))
  have d := mark_inside g (by omega) (show 2 ≤ j+3*p by omega) jk (keep md eq 3) last (by omega) room
  exact quad hp (by omega) (by omega) a b c d l

theorem catch_seven (g : SampleRun k m rev B L) (bot : B ≤ y) (md : m ∣ D) (hp : 1 ≤ p)
    (hs : 2 ≤ s) (sk : s+6*p < k) (eq : y ≡ B [MOD m])
    (a : Local.span k s ≤ y) (b : y ≤ Local.span k (s+1))
    (room : Local.span k (s+6*p+1) ≤ L)
    (pace : ∀ i, s ≤ i → i ≤ s+5*p+1 → Local.span k i+D ≤ Local.span k (i+p))
    (close : Local.span k (s+6*p-1) ≤ Local.span k s+6*D)
    (left : lock k rev s p) (right : lock k rev (s+3*p-1) p) : False := by
  rcases le_or_gt (Local.span k (s+3*p)) (y+3*D) with d|d
  · refine fly g bot md hp hs (by omega) eq b d ?_ (fun i ai bi ↦ pace i ai (by omega)) left
    exact (Local.span_mono k (by omega : s+3*p+1 ≤ s+6*p+1)).trans room
  let t := s+3*p-1
  have e : t+3*p=s+6*p-1 := by unfold t;omega
  have f : t+1=s+3*p := by unfold t;omega
  have ht : s ≤ t := by unfold t;omega
  refine fly g (by omega) md hp (show 2 ≤ t by omega) (by omega) (keep md eq 3) ?_ ?_ ?_
    (fun i ai bi ↦ pace i (by omega) (by omega)) right
  · rw [f]; omega
  · rw [e]; omega
  · exact (Local.span_mono k (by omega : t+3*p+1 ≤ s+6*p+1)).trans room
end A366724.Restore
#print axioms A366724.Restore.catch_seven
