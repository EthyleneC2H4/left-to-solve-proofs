import CycleProject
import OrbitBand

namespace A366724.Bay.Cycle
abbrev Cases := List (ℤ × ℤ)

def Tracks (v : Goal) (n : ℕ) (d : ℤ) (l : Cases) : Prop :=
  ∀ x m i j : ℤ, ∀ e : plane x m=0, ∀ s : 6 ≤ m,
    Orbit.point e s=MW.word i j → v.Fits n x m → (i%d,j%d) ∈ l

def lifts (d k : ℤ) (l : Family) (S T : Cases) :=
  decide (0 < d ∧ 0 < k) && periodic l (k*d) &&
    S.all (fun z ↦ full (basis k) (fun u w ↦
      let a := z.1+d*u
      let b := z.2+d*w
      !(l.all (fun t ↦ t.ok a b)) || T.contains (a,b)))

variable {v : Goal} {n : ℕ} {d k : ℤ} {S T : Cases} {l : Family}

theorem unit (v : Goal) (n : ℕ) : Tracks v n 1 [(0,0)] := by
  intro x m i j _ _ _ _
  simp

theorem decompose (a : ℤ) (b : 0 < d) (c : 0 < k) :
    ∃ u : ℤ, 0 ≤ u ∧ u < k ∧ a%d+d*u=a%(k*d) := by
  have dp := mul_pos c b
  exact ⟨(a%(k*d))/d,Int.ediv_nonneg (Int.emod_nonneg _ dp.ne') b.le,
    (Int.ediv_lt_iff_lt_mul b).mpr (Int.emod_lt_of_pos a dp),by
      have h := Int.emod_add_mul_ediv (a%(k*d)) d
      rwa [Int.emod_emod_of_dvd _ (dvd_mul_left _ _)] at h⟩

theorem Tracks.step (q : Tracks v n d S) (c : Complete v n l)
    (g : lifts d k l S T=true) : Tracks v n (k*d) T := by
  intro x m i j e s w h
  simp only [lifts,Bool.and_eq_true,decide_eq_true_eq] at g
  obtain ⟨⟨⟨a,b⟩,period⟩,g⟩ := g
  have r := List.all_eq_true.mp g (i%d,j%d) (q x m i j e s w h)
  obtain ⟨z,u,y,t⟩ := decompose i a b
  obtain ⟨z',u',y',t'⟩ := decompose j a b
  have p := full_spec r u y u' y'
  have v0 := localize period c e s w h
  simp only [t,t',v0,Bool.not_true,Bool.false_or,List.contains_iff_mem] at p
  exact p

theorem Tracks.end_game (q : Tracks v n d []) {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) :
    ¬ v.Fits n x m := by
  intro u
  obtain ⟨i,j,w⟩ := Orbit.word_of e s
  exact List.not_mem_nil (q _ _ i j e s w u)

end A366724.Bay.Cycle
#print axioms A366724.Bay.Cycle.Tracks.step
#print axioms A366724.Bay.Cycle.Tracks.end_game
