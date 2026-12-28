import AllNew

/- Offsets -/
/-! The shortest far paths. x is zero based while date is one based.
For v=2 there are exactly three possible slots from the third phase on. -/
namespace A366724.Four
open Quartic A366724.Cross

def pos24 (k t : ℕ) : ℤ := P k + 24*(2+t*((k:ℤ)-1))

theorem locations {k x : ℕ} (g : 3 ≤ k) :
    located 2 x k ↔ ∃ t : ℕ, t ≤ 2 ∧ 24*((x:ℤ)+1) = pos24 k t := by
  have w1 : A366724.span k 1 = 0 := by simp [A366724.span]
  have w2 : A366724.span k 2 = k := by
    rw [show 2=1+1 by decide,A366724.span_succ,w1]
    omega
  constructor
  · rintro ⟨o,_,e,h⟩
    push_cast at e
    rcases h with ⟨_,_⟩|⟨j,r,w,hj,jk,hr,hw,ho,v⟩|⟨_,_⟩
    · omega
    · have small : j=1 ∨ j=2 := by omega
      rcases small with rfl|rfl
      · rw [w1] at ho
        rw [show r=0 by omega] at ho
        refine ⟨0,by decide,?_⟩
        unfold pos24
        simp only [Nat.cast_zero,zero_mul]
        omega
      · rw [w2] at ho
        rcases (show r=0 ∨ r=1 by omega) with rfl|rfl
        · refine ⟨1,by decide,?_⟩
          unfold pos24; simp only [Nat.cast_one]; omega
        · refine ⟨2,by decide,?_⟩
          unfold pos24; simp only [Nat.cast_ofNat]; omega
    · omega
  · rintro ⟨t,ht,h⟩
    unfold pos24 at h
    interval_cases t
    · refine ⟨2,by omega,?_,Or.inr (Or.inl ⟨1,0,1,by omega,by omega,by omega,by omega,?_,rfl⟩)⟩
      · push_cast at h ⊢; omega
      · rw [w1]; omega
    · refine ⟨1+k,by omega,?_,Or.inr (Or.inl ⟨2,0,0,by omega,by omega,by omega,by omega,?_,rfl⟩)⟩
      · push_cast at h ⊢; omega
      · rw [w2]; omega
    · refine ⟨2*k,by omega,?_,Or.inr (Or.inl ⟨2,1,0,by omega,by omega,by omega,by omega,?_,rfl⟩)⟩
      · push_cast at h ⊢; omega
      · rw [w2]; omega

def starts := [3,5,6,7]

theorem seed {x : ℕ} (h : located 2 x 2) : x+1 ∈ starts := by
  obtain ⟨o,_,e,s⟩ := h
  have p : P 2 = 72 := by decide
  rw [p] at e
  have a : A366724.span 2 1 = 0 := by decide
  have b : A366724.span 2 2 = 2 := by decide
  simp only [starts,List.mem_cons,List.not_mem_nil,or_false]
  rcases s with ⟨_,_⟩|⟨j,r,w,hj,jk,hr,_,ho,v⟩|⟨c,_⟩
  · omega
  · rw [show j=1 by omega,a,show r=0 by omega] at ho
    omega
  · omega

theorem congruence (k t M : ℕ) :
    pos24 (k%M) t % M = pos24 k t % M := by
  have r : ((k%M:ℕ):ℤ) ≡ k [ZMOD M] := by
    rw [Int.natCast_emod]
    exact Int.mod_modEq _ _
  have c (s : ℤ) : s ≡ s [ZMOD M] := Int.ModEq.refl _
  unfold pos24 P
  exact ((r.sub (c 1)).mul ((((r.pow 3).add ((r.pow 2).mul_left 3)).sub
    (r.mul_left 10)).add (c 72))).add (((c 2).add ((r.sub (c 1)).mul_left _)).mul_left 24)

def residues (M t : ℕ) : List ℤ := (List.range M).map fun k ↦ pos24 k t % (M:ℤ)

def passes (M date r s t : ℕ) : Bool :=
  (residues M r).any fun j ↦ (residues M s).contains ((2*j-24*date)%M) &&
    (residues M t).contains ((3*j-48*date)%M)

theorem represented {M : ℕ} (hp : 0 < M) (k r : ℕ) :
    pos24 k r % (M:ℤ) ∈ residues M r :=
  List.mem_map.mpr ⟨k%M,List.mem_range.mpr (Nat.mod_lt _ hp),congruence k r M⟩

theorem necessary {M x m b c d r s t : ℕ} (hp : 0 < M)
    (e : 24*((x:ℤ)+m+1) = pos24 b r)
    (f : 24*((x:ℤ)+2*m+1) = pos24 c s)
    (g : 24*((x:ℤ)+3*m+1) = pos24 d t) : passes M (x+1) r s t = true := by
  apply List.any_eq_true.mpr
  refine ⟨_,represented hp b r,(Bool.and_eq_true _ _).mpr ⟨?_,?_⟩⟩
  · apply List.contains_iff_mem.mpr
    have h := represented hp c s
    rw [show pos24 c s = 2*pos24 b r-24*((x+1:ℕ):ℤ) by push_cast; linarith only [e,f]] at h
    have u : pos24 b r%(M:ℤ) ≡ pos24 b r [ZMOD M] := Int.mod_modEq _ _
    rw [show (2*(pos24 b r%(M:ℤ))-24*((x+1:ℕ):ℤ))%M =
      (2*pos24 b r-24*((x+1:ℕ):ℤ))%M from
      (u.mul_left 2).sub (Int.ModEq.refl _)]
    exact h
  · apply List.contains_iff_mem.mpr
    have h := represented hp d t
    rw [show pos24 d t = 3*pos24 b r-48*((x+1:ℕ):ℤ) by push_cast; linarith only [e,g]] at h
    have u : pos24 b r%(M:ℤ) ≡ pos24 b r [ZMOD M] := Int.mod_modEq _ _
    rw [show (3*(pos24 b r%(M:ℤ))-48*((x+1:ℕ):ℤ))%M =
      (3*pos24 b r-48*((x+1:ℕ):ℤ))%M from
      (u.mul_left 3).sub (Int.ModEq.refl _)]
    exact h

def words := starts.flatMap fun a ↦ (List.range 3).flatMap fun r ↦
  (List.range 3).flatMap fun s ↦ (List.range 3).map fun t ↦ (a,r,s,t)

def live := words.filter fun w ↦ passes 25 w.1 w.2.1 w.2.2.1 w.2.2.2 &&
  passes 7 w.1 w.2.1 w.2.2.1 w.2.2.2

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 20000 in
theorem exact_count : words.length=108 ∧ live.length=83 ∧ words.Nodup ∧ live.Nodup := by decide +kernel

end A366724.Four

/- SplitFour -/
namespace A366724.Four
open Quartic A366724.Cross OMA.R_oeis_a366724_R2

def front (x a : ℕ) : Prop :=
  (a=2 ∧ x+1 ∈ starts) ∨
    (3 ≤ a ∧ ∃ j : ℕ, j ≤ 2 ∧ 24*((x:ℤ)+1)=pos24 a j)

theorem first_iff {a x : ℕ} : located 2 x a ↔ front x a := by
  constructor
  · intro h
    have ha := (Local.as_pos h).2.1
    rcases eq_or_lt_of_le ha with l|g
    · rw [← l] at h; exact Or.inl ⟨l.symm,seed h⟩
    exact Or.inr ⟨g,(locations g).mp h⟩
  rintro (⟨rfl,b⟩|⟨ha,h⟩)
  · simp only [starts,List.mem_cons,List.not_mem_nil,or_false] at b
    have p : P 2=72 := by decide
    have a : A366724.span 2 1=0 := by decide
    have c : A366724.span 2 2=2 := by decide
    rcases b with e|e|e|e
    · exact ⟨0,by omega,by omega,Or.inl ⟨rfl,rfl⟩⟩
    · exact ⟨2,by omega,by omega,Or.inr (Or.inl ⟨1,0,1,by omega,by omega,by omega,by omega,
        by rw [a],rfl⟩)⟩
    · exact ⟨3,by omega,by omega,Or.inr (Or.inr ⟨Or.inl (by omega),rfl⟩)⟩
    exact ⟨4,by omega,by omega,Or.inr (Or.inr ⟨Or.inr (by omega),rfl⟩)⟩
  exact (locations ha).mpr h

def NoFour : Prop :=
  ∀ x m a b c d r s t : ℕ, 1 ≤ m → 70 ≤ d → 1026581 ≤ x+3*m →
    2 ≤ a → a < b → b < c → c < d → front x a →
    r ≤ 2 → s ≤ 2 → t ≤ 2 → (a=2 → (x+1,r,s,t) ∈ live) →
    24*((x:ℤ)+m+1)=pos24 b r →
    24*((x:ℤ)+2*m+1)=pos24 c s →
    24*((x:ℤ)+3*m+1)=pos24 d t → False

theorem gate {x m b c d r s t : ℕ} (sx : x+1 ∈ starts)
    (hr : r ≤ 2) (hs : s ≤ 2) (ht : t ≤ 2)
    (e : 24*((x:ℤ)+m+1)=pos24 b r)
    (f : 24*((x:ℤ)+2*m+1)=pos24 c s)
    (g : 24*((x:ℤ)+3*m+1)=pos24 d t) : (x+1,r,s,t) ∈ live := by
  apply List.mem_filter.mpr
  constructor
  · refine List.mem_flatMap.mpr ⟨x+1,sx,List.mem_flatMap.mpr
      ⟨r,List.mem_range.mpr (Nat.lt_succ_of_le hr),List.mem_flatMap.mpr
      ⟨s,List.mem_range.mpr (Nat.lt_succ_of_le hs),List.mem_map.mpr ⟨t,List.mem_range.mpr (Nat.lt_succ_of_le ht),rfl⟩⟩⟩⟩
  exact (Bool.and_eq_true _ _).mpr
    ⟨necessary (by decide : 0 < 25) e f g,necessary (by decide : 0 < 7) e f g⟩

theorem use_four (block : NoFour) {x m : ℕ} {u : ℕ → ℕ}
    (hm : 1 ≤ m) (p : path 2 x m u) : False := by
  have h := Merged.after_70 (by decide : 2 ≤ 2) hm p
  have hd : 70 ≤ u 3 := h.2
  have less {i j : ℕ} (ij : i < j) (jh : j ≤ 3) :=
    all_distinct (by decide : 2 ≤ 2) hm p (by change 3*2 ≤ u 3; omega) ij jh
  have a : 2 ≤ u 0 := (Local.as_pos (p 0 (by decide))).2.1
  have l : u 0 < u 1 := less (by decide) (by decide)
  have n : u 1 < u 2 := less (by decide) (by decide)
  have q : u 2 < u 3 := less (by decide) (by decide)
  have first : located 2 x (u 0) := by simpa using p 0 (by decide)
  obtain ⟨r,hr,e⟩ := (locations (by omega : 3 ≤ u 1)).mp (p 1 (by decide))
  obtain ⟨s,hs,f⟩ := (locations (by omega : 3 ≤ u 2)).mp (p 2 (by decide))
  obtain ⟨t,ht,g⟩ := (locations (by omega : 3 ≤ u 3)).mp (p 3 (by decide))
  push_cast at e f g
  rw [one_mul] at e
  exact block x m (u 0) (u 1) (u 2) (u 3) r s t hm hd h.1 a l n q
    (first_iff.mp first) hr hs ht (fun h0 ↦ gate (seed (h0 ▸ first)) hr hs ht e f g) e f g

theorem from_H3 (h : H3) : NoFour := by
  intro x m a b c d r s t hm _ _ ha ab bc cd fst hr hs ht _ e f g
  apply Cross.use_constraints h (x:=x) (by decide : 2 ≤ 2) hm
  intro i hi
  change i ≤ 3 at hi
  interval_cases i
  · exact ⟨a,by simpa using first_iff.mpr fst⟩
  · refine ⟨b,(locations (by omega)).mpr ⟨r,hr,?_⟩⟩
    push_cast; rwa [one_mul]
  · refine ⟨c,(locations (by omega)).mpr ⟨s,hs,?_⟩⟩
    push_cast; exact f
  · refine ⟨d,(locations (by omega)).mpr ⟨t,ht,?_⟩⟩
    push_cast; exact g

def FarThree : Prop :=
  ∀ (v x m : ℕ) (u : ℕ → ℕ), 3 ≤ v → 1 ≤ m → v^2 < 4096*m →
    Cross.path v x m u → 70 ≤ u (v+1) → 16*v < u (v+1) →
    (1500 ≤ v → v^3 < 81*u (v+1)) →
    (100000 ≤ v → 2^(v/76) ≤ u (v+1)) →
    (15 ≤ v → u (v+1)^3 ≤ 2^39*u 0^4) →
    (255 ≤ v → u (v+1)^7 ≤ 2^89*u 0^8) →
    (100000 ≤ v → 2^(v/88) ≤ u 0) →
    (∀ i j, i < j → j ≤ v+1 → u i < u j) → Cross.separated v u → False

theorem third : H3 ↔ Merged.Near (10^3645984) ∧ NoFour ∧ FarThree := by
  constructor
  · intro h
    obtain ⟨e,r⟩ := Current.third.mp h
    exact ⟨e,from_H3 h,fun v x m u hv ↦ r v x m u (by omega)⟩
  rintro ⟨e,middle,r⟩
  apply Current.third.mpr
  refine ⟨e,?_⟩
  intro v x m u hv hm gap p
  rcases eq_or_lt_of_le hv with f|f
  · subst v
    exact (use_four middle hm p).elim
  exact r v x m u f hm gap p

theorem tree : (H1 ∧ H2 ∧ H3) ↔
    (∀ a, Reflected.failure a=false) ∧ December.Guarded (10^2320) ∧
      Merged.Near (10^3645984) ∧ NoFour ∧ FarThree :=
  and_congr Reflected.original (and_congr December.second_iff third)

theorem finish (a : ∀ n, Reflected.failure n=false) (b : December.Guarded (10^2320))
    (near : Merged.Near (10^3645984)) (two : NoFour) (far : FarThree) :
    type_of% @OMA.S_oeis_a366724.main := by
  obtain ⟨u,v,w⟩ := tree.mpr ⟨a,b,near,two,far⟩
  exact OMA.R_oeis_a366724_R2.main u v w

end A366724.Four

/- Modular -/
/-! Limits of a fixed-modulus filter when the first phase may grow.
Even decreasing phase jumps are compatible with any of the 3^4 ordinary
patterns, modulo any fixed modulus. -/
namespace A366724.Four
open Quartic

def site (k t : ℕ) := Local.start k+2+t*(k-1)

theorem at_site {k t : ℕ} (big : 3 ≤ k) (le : t ≤ 2) :
    Cross.located 2 (site k t) k ∧ 24*((site k t:ℤ)+1)=pos24 k t := by
  have e : 24*((site k t:ℤ)+1)=pos24 k t := by
    unfold site pos24
    rw [Local.start_agree (by omega),Nat.cast_add,Nat.cast_mul,
      Nat.cast_sub (by omega : 1 ≤ k)]
    push_cast
    ring
  exact ⟨(locations big).mpr ⟨t,le,e⟩,e⟩

theorem constant_mod {M k t : ℕ} (big : 3 ≤ k) (le : t ≤ 2)
    (h : 24*M ∣ k-1) : (M:ℤ) ∣ (site k t:ℤ)-1 := by
  have eq := (at_site big le).2
  obtain ⟨r,hr⟩ := h
  have a : (k:ℤ)-1=24*(M:ℤ)*r := by
    have g := congrArg (fun n : ℕ ↦ (n:ℤ)) hr
    rw [Nat.cast_sub (by omega : 1 ≤ k)] at g
    push_cast at g
    exact g
  unfold pos24 P at eq
  rw [a] at eq
  refine ⟨(r:ℤ)*((k:ℤ)^3+3*k^2-10*k+72+24*t),?_⟩
  linarith only [eq]

theorem all_residues (M B r s t u : ℕ) (mp : 1 ≤ M)
    (hr : r ≤ 2) (hs : s ≤ 2) (ht : t ≤ 2) (hu : u ≤ 2) :
    ∃ a b c d : ℕ, 3 ≤ a ∧ B < a ∧ a < b ∧ b < c ∧ c < d ∧
      d-c < c-b ∧ c-b < b-a ∧
      Cross.located 2 (site a r) a ∧ Cross.located 2 (site b s) b ∧
      Cross.located 2 (site c t) c ∧ Cross.located 2 (site d u) d ∧
      (M:ℤ) ∣ (site a r:ℤ)-1 ∧ (M:ℤ) ∣ (site b s:ℤ)-1 ∧
      (M:ℤ) ∣ (site c t:ℤ)-1 ∧ (M:ℤ) ∣ (site d u:ℤ)-1 := by
  let z := 24*M*(B+1)
  have wide : 24*(B+1) ≤ z := by unfold z; nlinarith
  have lt (i : ℕ) (g : 1 ≤ i) : 3 ≤ 1+i*z := by nlinarith
  have hd (i : ℕ) : 24*M ∣ 1+i*z-1 := by
    rw [Nat.add_sub_cancel_left]
    exact dvd_mul_of_dvd_right (dvd_mul_right _ (B+1)) _
  refine ⟨1+1*z,1+4*z,1+6*z,1+7*z,lt _ (by decide),by omega,by omega,by omega,
    by omega,by omega,by omega,(at_site (lt _ (by decide)) hr).1,
    (at_site (lt _ (by decide)) hs).1,(at_site (lt _ (by decide)) ht).1,
    (at_site (lt _ (by decide)) hu).1,constant_mod (lt _ (by decide)) hr (hd _),
    constant_mod (lt _ (by decide)) hs (hd _),constant_mod (lt _ (by decide)) ht (hd _),
    constant_mod (lt _ (by decide)) hu (hd _)⟩

end A366724.Four
#print axioms A366724.Four.locations
#print axioms A366724.Four.seed
#print axioms A366724.Four.necessary
#print axioms A366724.Four.exact_count
#check @A366724.Four.third
#check @A366724.Four.tree
#check @A366724.Four.finish
#print axioms A366724.Four.first_iff
#print axioms A366724.Four.gate
#print axioms A366724.Four.use_four
#print axioms A366724.Four.from_H3
#print axioms A366724.Four.third
#print axioms A366724.Four.tree
#print axioms A366724.Four.finish
#check @A366724.Four.all_residues
#print axioms A366724.Four.at_site
#print axioms A366724.Four.constant_mod
#print axioms A366724.Four.all_residues
