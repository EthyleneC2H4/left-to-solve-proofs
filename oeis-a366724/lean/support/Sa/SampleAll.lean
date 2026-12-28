import SampleLast
namespace A366724.Sample
variable {v m x K S j s : ℕ} {u : ℕ → ℕ}

theorem medium (p : Span.Short v x m K S u) (cap : K ≤ 65536*S) :
    K^4 ≤ (4096*S)^5 := by
  have sp : 0 < S := by have := p.big;omega
  have h := p.hv
  have f : K^2 ≤ 4*(256*S)^3 := by
    have t := p.lower
    have a := Nat.pow_le_pow_left (show 256*S ≤ K by have := p.near;omega) (v-2)
    have q := (Nat.mul_le_mul_left (K^2) a)
    rw [← pow_add,show 2+(v-2)=v by omega] at q
    apply Nat.le_of_mul_le_mul_right _ (show 0 < (256*S)^(v-2) by positivity)
    rw [mul_assoc 4,← pow_add,show 3+(v-2)=v+1 by omega]
    exact q.trans t
  linarith only [Nat.mul_le_mul f (Nat.pow_le_pow_left cap 2),Nat.zero_le (S^5)]

theorem select (p : Span.Short v x m K S u) : Part v x m K S 0 ((v+1)/3) u := by
  have t := p.hv
  exact ⟨p,by omega,by omega⟩

theorem wide (p : Span.Short v x m K S u) (l : 65536*S < K) : K^4 < (1024*S)^5 := by
  have h := select p
  rcases lt_or_ge (2^36*S) K with u|u
  · exact (h.fifth u).1.trans_le (Nat.pow_le_pow_left (by omega) 5)
  have t := Nat.mul_lt_mul_of_pos_right (h.fourth l).1 (show 0 < K by omega)
  linarith only [t,Nat.mul_le_mul_left ((8*S)^4) u,Nat.zero_le (S^5)]

structure Bound (v K S : ℕ) (u : ℕ → ℕ) : Prop where
  base : K^4 ≤ (4096*S)^5
  short : 65536*S < K → K^3 < (8*S)^4 ∧ K^4 < (1024*S)^5
  tighter : 2^36*S < K → K^4 < (6*S)^5
  signs : ∀ j s : ℕ, j+3*s ≤ v+1 → v+1 ≤ 5*s →
    (65536*S < K → Fourth.witness (row u j s)<0) ∧
    (2^36*S < K → 0 < Fifth.quadratic (row u j s))

theorem all (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (last : K=u (v+1)) (width : K+2=u 0+S) : Bound v K S u := by
  obtain ⟨f,k⟩ := Step2048.distant hv hm p
  have a (w : 4096*S < K) : Span.Short v x m K S u :=
    ⟨hv,hm,p,last,by omega,by omega,width,w⟩
  constructor
  · rcases le_or_gt K (4096*S) with q|q
    · exact (Nat.pow_le_pow_right (by omega : 0 < K) (by decide : 4 ≤ 5)).trans
        (Nat.pow_le_pow_left q 5)
    rcases le_or_gt K (65536*S) with d|d
    · exact medium (a q) d
    exact (wide (a q) d).le.trans (Nat.pow_le_pow_left (by omega) _)
  · intro l
    have h := a (by omega)
    exact ⟨((select h).fourth l).1,wide h l⟩
  · intro l
    exact ((select (a (by norm_num at l;omega))).fifth l).1
  intro j s t b
  constructor
  · intro l
    exact (Part.fourth ⟨a (by omega),t,b⟩ l).2
  intro l
  exact (Part.fifth ⟨a (by norm_num at l;omega),t,b⟩ l).2

theorem stride (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (last : K=u (v+1)) : K^19 < (491520*(v+1)*m)^5 := by
  have r := Cross.path_mono p (Nat.zero_le (v+1)) le_rfl
  have z := (all hv hm p last (by omega : K+2=u 0+(K+2-u 0))).base
  have w := Nat.mul_le_mul_left ((K^3)^5) z
  rw [← mul_pow,← pow_mul,← pow_add] at w
  exact w.trans_lt (Nat.pow_lt_pow_left
    (by linarith only [Span.amount hv hm p last]) (by decide))

end A366724.Sample
#check @A366724.Sample.all
#print axioms A366724.Sample.all
#print axioms A366724.Sample.stride
