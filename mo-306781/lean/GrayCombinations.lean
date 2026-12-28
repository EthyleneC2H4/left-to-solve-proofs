import Mathlib

/-!
# Gray codes for fixed-size subsets (Left to Solve, mo-306781)

A word of length n represents a subset of an ordered n-element ground set by its
membership bits. The reflected construction below lists words of prescribed weight.
Source question: https://mathoverflow.net/questions/306781/gray-code-for-combinations
Construction: D. T. Tang and C. N. Liu, Distance-2 Cyclic Chaining of Constant-Weight
Codes (1973). Lean formalization prepared with Codex.
-/

namespace GrayCombinations

abbrev Word := List Bool

/-- List the words with z zeros and k ones in reflected order. -/
def listing : ℕ → ℕ → List Word
  | 0, k => [List.replicate k true]
  | z + 1, 0 => [List.replicate (z + 1) false]
  | z + 1, k + 1 =>
    (listing z (k + 1)).map (false :: ·) ++ (listing (z + 1) k).reverse.map (true :: ·)

/-- On words of equal length this counts the coordinates at which the words differ. -/
def distance : Word → Word → ℕ
  | [], v => v.length
  | u, [] => u.length
  | a :: u, b :: v => (if a = b then 0 else 1) + distance u v

private theorem distance_self (w : Word) : distance w w = 0 := by
  induction w with
  | nil => rfl
  | cons b w ih => simp [distance, ih]

private theorem distance_comm (u v : Word) : distance u v = distance v u := by
  induction u generalizing v with
  | nil => cases v <;> rfl
  | cons a u ih =>
    cases v with
    | nil => rfl
    | cons b v => simp [distance, ih v, eq_comm]

private theorem one_flip (z : ℕ) (v : Word) :
    distance (List.replicate z false ++ true :: v) (false :: (List.replicate z false ++ v)) = 1 := by
  induction z with
  | zero => simp [distance, distance_self]
  | succ z ih => simpa [List.replicate_succ, distance] using ih

private def first (z k : ℕ) : Word := List.replicate z false ++ List.replicate k true

private def last (z : ℕ) : ℕ → Word
  | 0 => List.replicate z false
  | k + 1 => true :: first z k

private theorem endpoints : ∀ z k,
    (listing z k).head? = some (first z k) ∧ (listing z k).getLast? = some (last z k)
  | 0, 0 => by simp [listing, first, last]
  | 0, k + 1 => by simp [listing, first, last, List.replicate_succ]
  | z + 1, 0 => by simp [listing, first, last]
  | z + 1, k + 1 => by
    have h := endpoints z (k + 1)
    have h' := endpoints (z + 1) k
    simp [listing, List.head?_reverse, List.getLast?_reverse, h.1, h'.1, first, last,
      List.replicate_succ]

private theorem joining (z k : ℕ) : distance (last z (k + 1)) (last (z + 1) k) = 1 := by
  cases k with
  | zero => simp [last, first, List.replicate_succ, distance, distance_self]
  | succ k =>
    simpa [last, first, List.replicate_succ, distance] using one_flip z (List.replicate k true)

private theorem chain : ∀ z k, (listing z k).IsChain (fun u v ↦ distance u v = 2)
  | 0, k => by simp [listing]
  | z + 1, 0 => by simp [listing]
  | z + 1, k + 1 => by
    rw [listing, List.isChain_append]
    refine ⟨(List.isChain_map _).2 ?_, (List.isChain_map _).2 ?_, ?_⟩
    · simpa [distance] using chain z (k + 1)
    · rw [List.isChain_reverse]
      simpa [distance, distance_comm] using chain (z + 1) k
    · intro a ha b hb
      simp [(endpoints z (k + 1)).2] at ha
      simp [List.head?_reverse, (endpoints (z + 1) k).2] at hb
      subst a
      subst b
      simp [distance, joining]

private theorem nodup : ∀ z k, (listing z k).Nodup
  | 0, k => by simp [listing]
  | z + 1, 0 => by simp [listing]
  | z + 1, k + 1 => by
    rw [listing, List.nodup_append]
    refine ⟨List.Nodup.map (fun _ _ h ↦ (List.cons.inj h).2) (nodup z (k + 1)),
      List.Nodup.map (fun _ _ h ↦ (List.cons.inj h).2) ?_, ?_⟩
    · simpa using nodup (z + 1) k
    · intro a ha b hb
      obtain ⟨_, _, rfl⟩ := List.mem_map.mp ha
      obtain ⟨_, _, rfl⟩ := List.mem_map.mp hb
      simp

private theorem zeros_only (w : Word) (h : w.count true = 0) :
    w = List.replicate (w.count false) false := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b with
    | false =>
      have hw : w.count true = 0 := by simpa using h
      rw [List.count_cons_self, List.replicate_succ]
      exact congrArg (false :: ·) (ih hw)
    | true => simp at h

private theorem ones_only (w : Word) (h : w.count false = 0) :
    w = List.replicate (w.count true) true := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b with
    | true =>
      have hw : w.count false = 0 := by simpa using h
      rw [List.count_cons_self, List.replicate_succ]
      exact congrArg (true :: ·) (ih hw)
    | false => simp at h

private theorem mem_listing : ∀ z k (w : Word),
    w ∈ listing z k ↔ w.count false = z ∧ w.count true = k
  | 0, k, w => by
    simp only [listing, List.mem_singleton]
    constructor
    · rintro rfl
      simp [List.count_replicate]
    · rintro ⟨hz, rfl⟩
      exact ones_only w hz
  | z + 1, 0, w => by
    simp only [listing, List.mem_singleton]
    constructor
    · rintro rfl
      simp [List.count_replicate]
    · rintro ⟨hz, hk⟩
      rw [← hz]
      exact zeros_only w hk
  | z + 1, k + 1, w => by
    have h := mem_listing z (k + 1)
    have h' := mem_listing (z + 1) k
    cases w with
    | nil => simp [listing]
    | cons b w => cases b <;> simp [listing, h, h']

private theorem count_length (w : Word) : w.count false + w.count true = w.length := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b <;> simp <;> omega

/-- All k-subsets of an n-element set occur exactly once; neighbors exchange one element. -/
theorem fixedWeightGrayCode (n k : ℕ) (hk : k ≤ n) :
    (listing (n - k) k).Nodup ∧
    (∀ w : Word, w ∈ listing (n - k) k ↔ w.length = n ∧ w.count true = k) ∧
    (listing (n - k) k).IsChain (fun u v ↦ distance u v = 2) := by
  refine ⟨nodup _ _, ?_, chain _ _⟩
  intro w
  rw [mem_listing]
  have := count_length w
  omega

end GrayCombinations
