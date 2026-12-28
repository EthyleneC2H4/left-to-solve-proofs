import LarchEngine

namespace A366724.Larch
open Finset 
noncomputable section

open Ample Cairn Chart Glyph
variable {a b c d m n p k i x : ℕ}

def listD : List ℕ := [2731,2791,2806,2869,2983,3041,3131,3187,3197,3217,3229,3261,3263,3342,3359,3391,3417,3434,3494,3502,3521,3547,3559,3571,3583,3646,3661,3677,3679,3787,3802,3926,4017,4063,4123,4142,4199,4222,4283,4291,4343,4414,4421,4442,4443,4451,4461,4502,4517,4529,4579,4658,4666,4703,4713,4742,4867,4991,5021,5189,5219,5237,5241,5287,5293,5343,5347,5431,5462,5477,5483,5561,5582,5603,5813,5849,5903,5966,5991,6011,6033,6067,6151,6199,6231,6267,6283,6301,6341,6349,6374,6434,6458,6526,6539,6563,6661,6691,6717,6733,6749,6753,6763,6767,6773,6823,6834,6987,7013,7027,7042,7043,7094,7142,7157,7159,7166,7181,7207,7322,7354,7367,7471,7639,7789,7837,7851,7867,7939,7981,7993,8017,8119,8187,8246,8269,8273,8347,8398,8491,8509,8539,8549,8551,8566,8579,8587,8686,8803,8842,8851,8886,8902,8922,8923,9058,9103,9111,9329,9343,9391,9393,9401,9406,9413,9426,9431,9539,9641,9687,9697,9733,9739,9811,9843,9859,9907,9939,9982,10009,10033,10039,10042,10139,10149,10159,10217,10303,10317,10319,10378,10389,10438,10474,10482,10487,10519,10657,10686,10787,10807,10862,10891,10943,10954,10981,11021,11059,11069,11167,11171,11189,11199,11206,11213,11261,11287,11293,11353,11371,11489,11563,11626,11647,11698,11747,11787,11806,11811,11851]

def usable (d : ℕ) :=
  d%2==1 && d%3 != 0 && (divisors d).all fun p ↦ d%p^2 != 0

theorem usable_ok (o : Odd d) (t : d%3≠0) (u : Squarefree d) : usable d=true := by
  refine Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨beq_iff_eq.mpr (Nat.odd_iff.mp o),bne_iff_ne.mpr t⟩,List.all_eq_true.mpr ?_⟩
  intro p m
  obtain ⟨i,_,rfl⟩ := List.mem_map.mp (List.mem_filter.mp m).1
  apply bne_iff_ne.mpr
  intro v
  have l := Nat.dvd_of_mod_eq_zero v
  rw [sq] at l
  have a := Nat.isUnit_iff.mp (u _ l)
  omega

def pair (w d k : ℕ) :=
  let s := shortlist w d
  s.any (fit d k) && s.any (fit d (2*k))

theorem seen (w : ℕ) (l : d < 11963) (o : Odd d) (p : d%3≠0) (e₁ : k ∈ ks)
    (b₀ : 10 ≤ b) {z : ℕ} (e : R (b:ℤ)=24*k*d*z^2) : (shortlist w d).any (fit d k)=true := by
  have dp : 0 < d := by omega
  have v := Fjord.cm b d
  have h : R (↑(b%d:ℕ):ℤ)%d=0 := by
    rw [← (Fjord.modR v).eq,e]
    exact Int.emod_eq_zero_of_dvd (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  refine List.any_eq_true.mpr ⟨b%d,covered w l (Nat.mod_lt _ dp) h,?_⟩
  unfold fit
  rw [← Chart.complete _ (key o p) _ e₁]
  exact bne_iff_ne.mpr (visible o e₁ (by exact_mod_cast b₀) e v)

def clearAt (A : ℕ → ℕ) (d : ℕ) :=
  !(usable d) || (units.all fun k ↦
    d*k ≤ 2730 || 11962 < d*k || !(pair (A d) d k) || listD.contains (d*k))

def Done (A : ℕ → ℕ) (n : ℕ) := ∀ i < n, clearAt A i=true

theorem cut (A : ℕ → ℕ) (B : Done A 11963) (l : 10 ≤ b) {z w : ℕ}
    (h : Jade.hit b c w) (e : w=z^2*n) (u : Squarefree n) (v : n ≤ 11962) : n ∈ listD := by
  have min := Fjord.lower l h e u
  obtain ⟨k,d,m,r,s,o,p⟩ := Cairn.part u
  subst n
  have f : 0 < k := by
    simp only [units,List.mem_cons,List.not_mem_nil,or_false] at m;omega
  have q := h.2.1
  have t := h.2.2.1
  have a := h.2.2.2
  have i : k ∈ ks ∧ 2*k ∈ ks := by
    simp only [units,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl <;> decide
  rw [e] at a t
  push_cast at a t
  have r := Nat.lt_succ_of_le ((Nat.le_mul_of_pos_left _ f).trans v)
  have z' : pair (A d) d k=true := Bool.and_eq_true_iff.mpr
    ⟨seen (z:=z) _ r o p i.1 l (by rw [t];ring),
      seen (z:=z) _ r o p i.2 (b:=c) (by omega) (by rw [a];push_cast;ring)⟩
  have y := B d r
  rw [clearAt,usable_ok o p s,Bool.not_true,Bool.false_or] at y
  have g := List.all_eq_true.mp y k m
  rw [z',mul_comm d k,decide_eq_false (not_le.mpr min),decide_eq_false (not_lt.mpr v)] at g
  simpa using g

def slice (A : ℕ → ℕ) (m n : ℕ) := (List.range n).all (fun i ↦ clearAt A (m+i))

theorem begin_at (A : ℕ → ℕ) : Done A 0 := by intro x h;omega
theorem next_at {A : ℕ → ℕ} (a n : ℕ) (p : Done A a) (q : slice A a n=true) :
    Done A (a+n) := by
  intro i v
  rcases lt_or_ge i a with t|t
  · exact p i t
  have w := List.all_eq_true.mp q (i-a) (List.mem_range.mpr (by omega))
  rwa [Nat.add_sub_of_le t] at w

end
end A366724.Larch
#print axioms A366724.Larch.usable_ok
#print axioms A366724.Larch.seen
#print axioms A366724.Larch.cut
#print axioms A366724.Larch.begin_at
#print axioms A366724.Larch.next_at

