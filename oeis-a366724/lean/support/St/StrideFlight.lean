import StrideBound
import ShallowRows
namespace A366724.Step
open RowTest Local
variable {k j y p m s L : ℕ}
theorem flight_mark (g : Grid k m false L)
    (hj : 2 ≤ j) (jk : j+3*p < k) (eq : y ≡ L [MOD m])
    (h : y ≤ Local.span k (j+1)) (last : Local.span k (j+3*p) ≤ y+3*m)
    (room : Local.span k (j+3*p+1) ≤ L)
    (pace : ∀ i, j ≤ i → i ≤ j+2*p+1 → Local.span k i+m ≤ Local.span k (i+p)) : Marked k j p y m := by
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
  have a := mark g hj (by omega) eq (by omega) h (cp _ (by omega))
  have b := mark g (show 2 ≤ j+p by omega) (by omega) (keep (dvd_refl m) eq 1)
    (by omega) (by omega) (cp _ (by omega))
  have c := mark g (show 2 ≤ j+2*p by omega) (by omega) (keep (dvd_refl m) eq 2)
    (by omega) (by omega) (cp _ (by omega))
  have d := mark g (show 2 ≤ j+3*p by omega) jk (keep (dvd_refl m) eq 3) last (by omega) room
  intro i hi
  have ra := sample a
  have rb := sample b
  have rc := sample c
  have rd := sample d
  simp only [orient,RowTest.row,Bool.false_eq_true,↓reduceIte] at ra rb rc rd
  interval_cases i
  · simpa only [zero_mul,add_zero] using ra
  · simpa only [one_mul] using rb
  · exact rc
  · exact rd

theorem seven_mark (g : Grid k m false L) (hp : 3 ≤ p)
    (hs : 2 ≤ s) (sk : s+6*p < k) (eq : y ≡ L [MOD m])
    (a : Local.span k s ≤ y) (b : y ≤ Local.span k (s+1))
    (room : Local.span k (s+6*p+1) ≤ L)
    (pace : ∀ i, s ≤ i → i ≤ s+5*p+1 → Local.span k i+m ≤ Local.span k (i+p))
    (close : Local.span k (s+6*p-1) ≤ Local.span k s+6*m)
    (left : 2*(s+6*p) ≤ k) (flag : p%3 ≠ 0 ∨ (5 ≤ p ∧ k ≤ 3*s) ∨ 2*k ≤ 5*s) :
    k < 6*p*(p.gcd (6*m))^2 := by
  rcases le_or_gt (Local.span k (s+3*p)) (y+3*m) with d|d
  · refine stride (flight_mark g hs (by omega) eq b d ?_ (fun i ai bi ↦ pace i ai (by omega))) hs hp (by omega) flag
    exact (Local.span_mono k (by omega : s+3*p+1 ≤ s+6*p+1)).trans room
  let t := s+3*p-1
  have e : t+3*p=s+6*p-1 := by unfold t;omega
  have f : t+1=s+3*p := by unfold t;omega
  have ht : s ≤ t := by unfold t;omega
  refine stride (flight_mark g (show 2 ≤ t by omega) (by omega) (keep (dvd_refl m) eq 3) ?_ ?_ ?_
    (fun i ai bi ↦ pace i (by omega) (by omega))) (by omega) hp (by omega) (by omega)
  · rw [f]; omega
  · rw [e]; omega
  · exact (Local.span_mono k (by omega : t+3*p+1 ≤ s+6*p+1)).trans room

end A366724.Step
#print axioms A366724.Step.seven_mark
