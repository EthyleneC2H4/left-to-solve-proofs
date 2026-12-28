import Seven
namespace A366724.Return
open Local RowTest
variable {k i m y x z p j L H v J D s : ℕ}

def On (x m y : ℕ) := ∃ r : ℕ, y=x+r*m
def Ray (k x m L : ℕ) := ∀ y, On x m y → y ≤ L → Pass k y

theorem more (md : m ∣ D) (eq : On x m y) (i : ℕ) : On x m (y+i*D) := by
  obtain ⟨r,e⟩ := eq
  obtain ⟨t,h⟩ := md
  exact ⟨r+i*t,by rw [e,h];ring⟩

theorem mark (g : Ray k x m L) (hj : 2 ≤ j) (jk : j < k)
    (h : On x m y) (a : Local.span k j ≤ y)
    (b : y ≤ Local.span k (j+1)) (c : Local.span k (j+1) ≤ L) :
    Seen k false j y := ⟨hj,jk,a,b,g y h (b.trans c)⟩

theorem flight (g : Ray k x m L) (md : m ∣ D) (hp : 1 ≤ p)
    (hj : 2 ≤ j) (jk : j+3*p < k) (eq : On x m y)
    (h : y ≤ Local.span k (j+1)) (last : Local.span k (j+3*p) ≤ y+3*D)
    (room : Local.span k (j+3*p+1) ≤ L)
    (pace : ∀ i, j ≤ i → i ≤ j+2*p+1 → Local.span k i+D ≤ Local.span k (i+p))
    (l : lock k false j p) : False := by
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
  have b := mark g (show 2 ≤ j+p by omega) (by omega) (more md eq 1)
    (by omega) (by omega) (cp _ (by omega))
  have c := mark g (show 2 ≤ j+2*p by omega) (by omega) (more md eq 2)
    (by omega) (by omega) (cp _ (by omega))
  have d := mark g (show 2 ≤ j+3*p by omega) jk (more md eq 3) last (by omega) room
  exact quad hp (by omega) (by omega) a b c d l

theorem seven (g : Ray k x m L) (md : m ∣ D) (hp : 1 ≤ p)
    (hs : 2 ≤ s) (sk : s+6*p < k) (eq : On x m y)
    (a : Local.span k s ≤ y) (b : y ≤ Local.span k (s+1))
    (room : Local.span k (s+6*p+1) ≤ L)
    (pace : ∀ i, s ≤ i → i ≤ s+5*p+1 → Local.span k i+D ≤ Local.span k (i+p))
    (close : Local.span k (s+6*p-1) ≤ Local.span k s+6*D)
    (left : lock k false s p) (right : lock k false (s+3*p-1) p) : False := by
  rcases le_or_gt (Local.span k (s+3*p)) (y+3*D) with d|d
  · refine flight g md hp hs (by omega) eq b d ?_ (fun i ai bi ↦ pace i ai (by omega)) left
    exact (Local.span_mono k (by omega : s+3*p+1 ≤ s+6*p+1)).trans room
  let t := s+3*p-1
  have e : t+3*p=s+6*p-1 := by unfold t;omega
  have f : t+1=s+3*p := by unfold t;omega
  have ht : s ≤ t := by unfold t;omega
  refine flight g md hp (show 2 ≤ t by omega) (by omega) (more md eq 3) ?_ ?_ ?_
    (fun i ai bi ↦ pace i (by omega) (by omega)) right
  · rw [f]; omega
  · rw [e]; omega
  · exact (Local.span_mono k (by omega : t+3*p+1 ≤ s+6*p+1)).trans room

def Strip (k m H J : ℕ) : Prop :=
  ∀ j, H+4 ≤ j → j ≤ J → ∃ y, Local.span k j ≤ y ∧ y ≤ Local.span k j+m ∧
    Ray k y m (Local.span k J)

theorem strip_of (hv : 2 ≤ v) (vk : v ≤ k) (hj : J ≤ k)
    (t : Orbit.Samples v m (start k+Local.span k (H+3)) (start k+Local.span k J)) :
    Strip k m H J := by
  intro j low high
  have a : Local.span k (H+3)+k ≤ Local.span k j := by
    have z : k ≤ (H+3)*(k+1-(H+3)) := by
      have h := Nat.mul_le_mul_right (H+2) (show H+3 ≤ k by omega)
      have w := congrArg (fun y : ℕ ↦ (H+3)*y) (Nat.sub_add_cancel (by omega : H+3 ≤ k+1))
      linarith only [h,w]
    have b := Local.span_mono k (show H+3+1 ≤ j by omega)
    rw [span_step] at b
    omega
  obtain ⟨z,hz,u,old⟩ := t (start k+Local.span k j-(k-v)) (by omega)
  let y := z+(k-v)-start k
  have e : z+(k-v) = start k+y := by unfold y;omega
  refine ⟨y,by omega,by omega,?_⟩
  rintro w ⟨i,rfl⟩ cap
  exact pass_of hv vk (old i (by omega)) (by omega)

end A366724.Return
#print axioms A366724.Return.seven
#print axioms A366724.Return.strip_of
