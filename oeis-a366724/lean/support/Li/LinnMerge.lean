import LinnCore

namespace A366724.Linn
open Finset 
noncomputable section

open Dell
variable {v j i r s n m w : ℕ} {a b c d : ℤ}

variable {x y : Key} {A B : List Key}

def meld : ℕ → List Key → List Key → List Key
  | 0, a,b => a++b
  | _+1,[],b => b
  | _+1,a,[] => a
  | k+1,x::a,y::b =>
    if sortBy x y then x::meld k a (y::b)
    else y::meld k (x::a) b

theorem member (k : ℕ) : x ∈ meld k A B ↔ x ∈ A ∨ x ∈ B := by
  induction k generalizing A B with
  | zero => simp only [meld,List.mem_append]
  | succ k ih =>
    cases A with
    | nil => simp [meld]
    | cons p a =>
      cases B with
      | nil => simp [meld]
      | cons q b =>
        rw [meld]
        split <;> simp only [List.mem_cons,ih] <;> tauto

def pairwise : List (List Key) → List (List Key)
  | [] => []
  | [x] => [x]
  | x::y::xs => meld 65536 x y :: pairwise xs

theorem paired {L : List (List Key)} (h : x ∈ L.flatten) : x ∈ (pairwise L).flatten := by
  induction L using pairwise.induct with
  | case1 => exact h
  | case2 => exact h
  | case3 a b t ih =>
    rw [pairwise,List.flatten_cons,List.mem_append,member]
    simp only [List.flatten_cons,List.mem_append] at h
    exact h.elim (fun l ↦ .inl (.inl l)) fun u ↦ u.elim (fun l ↦ .inl (.inr l)) fun q ↦ .inr (ih q)

def stack : ℕ → List (List Key) → List Key
  | 0,L => L.flatten
  | k+1,L => stack k (pairwise L)

def order (L : List Key) := stack 16 (L.map fun t ↦ [t])

theorem pres {L : List (List Key)} (h : x ∈ L.flatten) (k : ℕ) : x ∈ stack k L := by
  induction k generalizing L with
  | zero => exact h
  | succ k ih => exact ih (paired h)

theorem ordered (h : x ∈ A) : x ∈ order A := by
  apply pres
  exact List.mem_flatten.mpr ⟨[x],List.mem_map.mpr ⟨x,h,rfl⟩,List.mem_cons_self⟩

def chain (x : Key) : List Key → Bool
  | [] => true
  | y::ys => sortBy x y && chain y ys

def check_order : List Key → Bool
  | [] => true
  | x::xs => chain x xs

theorem is_chain (h : chain x A=true) :
    (x::A).Pairwise (fun p q ↦ sortBy p q=true) := by
  induction A generalizing x with
  | nil => simp
  | cons p t ih =>
    rw [chain,Bool.and_eq_true] at h
    have g := ih h.2
    refine List.pairwise_cons.mpr ⟨?_,g⟩
    intro i m
    rcases List.mem_cons.mp m with rfl|l
    · exact h.1
    exact asc _ _ _ h.1 ((List.pairwise_cons.mp g).1 i l)

theorem is_ordered (h : check_order A=true) : A.Pairwise (fun p q ↦ sortBy p q=true) := by
  cases A with
  | nil => simp
  | cons x xs => exact is_chain h

def scan (v : ℕ) (u : List ℕ) :=
  let L := order (pool v (items v) (packed u))
  check_order L && sweep v L

theorem via {L : List ℕ} (w : scan v L=true) (h : pass v L=true) {U V : Piece}
    (i : U ∈ items v) (j : V ∈ items v) (p : U.mass≠0) (q : V.mass≠0)
    (c : s ∣ U.mass) (d : r ∣ V.mass) (es : eligible v s=true) (er : eligible v r=true) :
    safe v ⟨s,U.a,U.b⟩ ⟨r,V.a,V.b⟩ := by
  simp only [scan,Bool.and_eq_true] at w
  have u := w
  exact sweep_ok u.2 (is_ordered u.1)
    (ordered (included h i p c es)) (ordered (included h j q d er))

def Approved (v : ℕ) := ∃ u, pass v u=true ∧ scan v u=true

end
end A366724.Linn
#print axioms A366724.Linn.member
#print axioms A366724.Linn.paired
#print axioms A366724.Linn.ordered
#print axioms A366724.Linn.via
