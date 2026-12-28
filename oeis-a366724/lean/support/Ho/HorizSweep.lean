import HorizCases
namespace A366724.Horizontal
abbrev State := Range × Cells
def options (q : Sector) (i : ℤ) :=
  ((List.range 129).map fun n : ℕ ↦ (n:ℤ)-64).filter fun s ↦
    retain (tighten q i s (initialRange q) [(0,0)])

def explore (q : Sector) : State → List ℤ → List State
  | x,[] => [x]
  | x,i::js => (options q i).flatMap fun s ↦
    let v := tighten q i s x.1 x.2
    if retain v then explore q (v,(i,s)::x.2) js else []

def seeds (q : Sector) := explore q (initialRange q,[(0,0)]) [-1,1]
def endings (q : Sector) (x : State) := (explore q x [-2,2]).map Prod.snd

variable {q : Sector} {k d A B X : ℤ} {t z : Func}
def Live (k d A B X : ℤ) (t z : Func) (x : State) : Prop :=
  allows x.1 (theta B d) ∧ actual k d A B X 0 t z x.2

theorem advance (p : Within q k d) (js : List ℤ) (x : State)
    (base : allows (initialRange q) (theta B d)) (og : evaluate k d A B 0 0 (t 0))
    (good : Live k d A B X t z x)
    (avail : ∀ j ∈ js, ∃ s, |s| ≤ 64 ∧ hit k d A B X 0 j s (t j) (z j)) :
    ∃ y ∈ explore q x js, Live k d A B X t z y := by
  induction js generalizing x with
  | nil => exact ⟨x,by simp [explore],good⟩
  | cons i js ih =>
    obtain ⟨s,s0,ok⟩ := avail i (by simp)
    have e : s ∈ options q i := by
      have a := abs_le.mp s0
      have g := tight (l:=[(0,0)]) p base ok.1
        (by intro y h;rcases List.mem_singleton.mp h with rfl;exact ⟨_,og⟩)
      rw [options,List.mem_filter,List.mem_map]
      exact ⟨⟨(s+64).toNat,List.mem_range.mpr (by omega),by omega⟩,decide_eq_true (g.1.trans g.2)⟩
    let v := tighten q i s x.1 x.2
    have g : allows v (theta B d) := tight p good.1 ok.1
      (fun y hy ↦ ⟨t y.1,(good.2 y hy).1⟩)
    have a : Live k d A B X t z (v,(i,s)::x.2) := by
      refine ⟨g,?_⟩
      intro w h
      change w ∈ (i,s)::x.2 at h
      rcases List.mem_cons.mp h with rfl|tail
      · exact ok
      exact good.2 w tail
    obtain ⟨y,mem,new⟩ := ih _ a (fun j h ↦ avail j (List.mem_cons_of_mem _ h))
    refine ⟨y,?_,new⟩
    rw [explore,List.mem_flatMap]
    refine ⟨s,e,?_⟩
    change y ∈ if retain v then explore q (v,(i,s)::x.2) js else []
    rwa [if_pos (show retain v=true from decide_eq_true (g.1.trans g.2))]

theorem locate (p : Within q k d) (lo : 24*(q.lo:ℤ)*k^2 ≤ 10000*B) (hi : 10000*B ≤ 24*(q.hi:ℤ)*k^2)
    (orig : hit k d A B X 0 0 0 (t 0) (z 0))
    (all : ∀ i : ℤ, |i| ≤ 2 → ∃ s, |s| ≤ 64 ∧ hit k d A B X 0 i s (t i) (z i)) :
    ∃ b ∈ seeds q, ∃ l ∈ endings q b, actual k d A B X 0 t z l := by
  have start : Live k d A B X t z (initialRange q,[(0,0)]) := by
    refine ⟨start_range p lo hi,?_⟩
    intro w h
    change w ∈ [(0,0)] at h
    rw [List.mem_singleton] at h
    subst w
    exact orig
  obtain ⟨b,m,g⟩ := advance p [-1,1] _ start.1 orig.1 start
    (fun i h ↦ all i (by simp at h;rw [abs_le];omega))
  obtain ⟨y,n,u⟩ := advance p [-2,2] _ start.1 orig.1 g
    (fun i h ↦ all i (by simp at h;rw [abs_le];omega))
  exact ⟨b,m,y.2,List.mem_map.mpr ⟨y,n,rfl⟩,u.2⟩

end A366724.Horizontal
#print axioms A366724.Horizontal.locate
