import FlexCheck
namespace A366724.Flex
open Nine

def seed (q : Part) := cells q ⟨-15000,13000⟩ [(0,0)] [-1,1]

def sectionRows (q : Part) (x y : ℤ) : List (List ℤ) :=
  let b := tighten q ⟨-15000,13000⟩ (-1) x [(0,0)]
  let c := tighten q b 1 y [(-1,x),(0,0)]
  (cells q c [(1,y),(-1,x),(0,0)] [-2,2,-3,3,-4,4]).map (fun l ↦ x::y::l)

variable {q : Part} {p : List ℤ}

theorem split_table (h : p ∈ table q) :
    ∃ x y : ℤ, [x,y] ∈ seed q ∧ p ∈ sectionRows q x y := by
  unfold table sites at h
  rw [cells,List.mem_flatMap] at h
  obtain ⟨x,hx,r⟩ := h
  dsimp only at r
  split at r
  case isFalse => simp at r
  rename_i cx
  obtain ⟨l,hl,rfl⟩ := List.mem_map.mp r
  rw [cells,List.mem_flatMap] at hl
  obtain ⟨y,hy,v⟩ := hl
  dsimp only at v
  split at v
  case isFalse => simp at v
  rename_i cy
  obtain ⟨z,hz,rfl⟩ := List.mem_map.mp v
  refine ⟨x,y,?_,List.mem_map.mpr ⟨_,hz,rfl⟩⟩
  unfold seed
  rw [cells,List.mem_flatMap]
  refine ⟨x,hx,?_⟩
  dsimp only
  rw [if_pos cx,List.mem_map]
  refine ⟨[y],?_,rfl⟩
  rw [cells,List.mem_flatMap]
  refine ⟨y,hy,?_⟩
  dsimp only
  rw [if_pos cy]
  simp [cells]

def Deck (q : Part) (pairs : List (List ℤ)) : Prop :=
  ∀ x y : ℤ, [x,y] ∈ pairs → ∃ n, scan q n (sectionRows q x y)

theorem emptyDeck (q : Part) : Deck q [] := by intro x y h;contradiction

theorem nextDeck {L : List (List ℤ)} {x y : ℤ} {n : ℕ}
    (ok : scan q n (sectionRows q x y)) (rest : Deck q L) : Deck q ([x,y]::L) := by
  intro a b hx
  rcases List.mem_cons.mp hx with h|h
  · simp only [List.cons.injEq,and_true] at h
    obtain ⟨rfl,rfl⟩ := h
    exact ⟨n,ok⟩
  exact rest a b h

theorem extract {s : ℤ → ℤ} (proof : Deck q (seed q)) (h : sites.map s ∈ table q) :
    ∃ w, Ready q w (tab s) := by
  obtain ⟨x,y,h1,h2⟩ := split_table h
  obtain ⟨n,hn⟩ := proof x y h1
  obtain ⟨v,hv⟩ := sound hn h2
  let w := read (v%18446744073709551616)
  change verify q w (tab s)=true at hv
  let : Decidable (Ready q w (tab s)) := by unfold Ready Check;infer_instance
  unfold verify at hv
  rw [decide_eq_true_eq] at hv
  exact ⟨w,hv⟩
end A366724.Flex
#print axioms A366724.Flex.extract
