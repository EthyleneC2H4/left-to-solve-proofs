import BayGood
namespace A366724.Bay
open Elm

variable {a b t q : Elm ℤ} {p : ℕ} {u : ℤ} {P : Base}

theorem shared (D : Disc 3) (r : t*(emb 9*a)=b^2) :
    ∃ y : Elm ℤ, t*a=y^2 := by
  have w : reduceAt 3 (emb 9)=0 := by
    rw [reduceAt,lift_emb]
    rw [show Int.castRingHom (ZMod 3) 9=0 by decide,map_zero]
  have k : reduceAt 3 b=0 :=
    reduced D (by rw [← map_pow,← r,map_mul,map_mul,w,zero_mul,mul_zero])
  obtain ⟨z,hz⟩ := extract k
  refine ⟨z,cancel_emb 9 (by decide) ?_⟩
  rw [mul_left_comm,r,hz,mul_pow,← map_pow]
  rfl

def stripped (a : Elm ℤ) : Elm ℤ := ⟨a.x/81,a.y/81,a.z/81⟩

def extra (g : ℕ) (a : Elm ℤ) :=
  decide (g%3=0) || !(clearAt 81 (adj a)) || keeps 3 (stripped (adj a))

theorem survive3 (h : Disc 3) (f : clearAt 81 (adj a)=true)
    (l : ((Nm t:ℤ):ZMod 3) ≠ 0) (j : ∃ z, t*a=z^2) :
    keeps 3 (stripped (adj a))=true := by
  obtain ⟨x,v⟩ := extract ((clear_prop _ _).mp f)
  push_cast at v
  have n : stripped (adj a)=x := by rw [v,emul];simp [stripped]
  rw [n]
  obtain ⟨z,k⟩ := j
  have y : adj t*(emb 9*(emb 9*x))=(adj z)^2 := by
    rw [← mul_assoc (emb 9),← map_mul,show (9:ℤ)*9=81 by decide,← v,← adj_mul,k,sq,adj_mul,sq]
  obtain ⟨b,u⟩ := shared h y
  obtain ⟨c,w⟩ := shared h u
  exact preserve h ((mul_comm _ _).trans (mul_adj t)) l w

theorem more (h : Linked P a) : extra P.g a=true := by
  have n : Disc 3 := by unfold Disc;decide
  unfold extra
  by_cases g : 3 ∣ P.g
  · simp [Nat.mod_eq_zero_of_dvd g]
  by_cases f : clearAt 81 (adj a)=true
  · rw [Bool.or_eq_true]
    right
    rcases P.nonsingular n g with t|t
    · exact survive3 n f t h.fst
    exact survive3 n f t h.thr
  simp [f]

end A366724.Bay
#print axioms A366724.Bay.more
