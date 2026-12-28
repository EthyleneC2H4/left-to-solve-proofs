import LyricCore

/- LyricRange -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

variable {N K m x z y H : ℝ} {i k n : ℕ}

structure Scale (N K m x : ℝ) : Prop where
  steps : 1≤N
  start : 1≤K
  jump : 0<m
  ini : 0<x
  top : x≤K^4
  last : K^4≤24*(x+N*m)
  old : K^19<(491520*N*m)^5

def fourth (x : ℝ) := Real.sqrt (Real.sqrt x)

theorem four {u : ℝ} (a : 0≤u) : fourth u ^4=u := by
  unfold fourth
  rw [show 4=2*2 by decide,pow_mul,Real.sq_sqrt (Real.sqrt_nonneg _),Real.sq_sqrt a]

theorem low_root {u : ℝ} (a : 1≤u) : 1≤fourth u := by
  have t := four ((by norm_num : (0:ℝ)≤1).trans a)
  by_contra! s
  have k : 0≤fourth u := Real.sqrt_nonneg _
  have j := pow_lt_pow_left₀ s k (by decide : 4≠0)
  rw [t,one_pow] at j
  exact (not_lt.mpr a) j

theorem ground (h : Scale N K m x) (a : 48*N*m<K^4) :
    K^4 ≤ 48*x ∧ K≤fourth (384*x) ∧ fourth (384*x) ≤ 5*K := by
  have i := h.ini
  have p := h.start
  have w := four (show 0≤384*x by positivity)
  have l : K^4≤48*x := by linarith only [h.last,a]
  refine ⟨l,?_,?_⟩
  · by_contra! g
    have t := pow_lt_pow_left₀ g (show 0≤fourth _ from Real.sqrt_nonneg _) (by decide : 4≠0)
    linarith only [w,l,i,t]
  by_contra! g
  have t := pow_lt_pow_left₀ g (by positivity) (by decide : 4≠0)
  linarith only [w,t,h.top,i]

theorem margin (h : Scale N K m x) (a : K≤y) (c : 0<z) (e : m=8*x*z) :
    1≤y*(10^10*N*z)^5 := by
  have p := h.steps
  have q := h.start
  have u : 491520*N*m ≤ K^4*(10^10*N*z) := by
    rw [e]
    linarith only [mul_le_mul_of_nonneg_right h.top (show 0≤N*z by positivity),
      show 0≤K^4*N*z by positivity]
  have i := h.jump
  have t := h.old.trans_le (pow_le_pow_left₀ (by positivity) u 5)
  rw [mul_pow,← pow_mul,show 4*5=20 by decide] at t
  apply le_trans _ (mul_le_mul_of_nonneg_right a (show 0≤(10^10*N*z)^5 by positivity))
  apply le_of_mul_le_mul_left _ (show 0<K^19 by positivity)
  linarith only [t]

end
end A366724.Lyric
#print axioms A366724.Lyric.four
#print axioms A366724.Lyric.low_root
#print axioms A366724.Lyric.ground
#print axioms A366724.Lyric.margin
end

/- LyricSamples -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

variable {N K m x z y H : ℝ} {i k n : ℕ}

def raw (N K m x i G X : ℝ) := 0≤X ∧ 0≤G ∧ X^2=4*G+29 ∧
    G^2≤24*(x+i*m) ∧ 24*(x+i*m)≤G^2+24*N^2*K

def nodes (z : ℝ) (i : ℕ) := fourth (1+8*i*z)

theorem slope (c : 0<z) (i : ℕ) : 1≤nodes z i ∧ nodes z i^4=1+8*i*z := by
  have u : 0≤8*(i:ℝ)*z := by positivity
  exact ⟨low_root (by linarith),four (by linarith)⟩

theorem sample {G X : ℝ} (q : raw N K m x i G X)
    (l : (i:ℝ)≤N) (e : m=8*x*z) (c : 0<z) (a : 1≤y) (t : K≤y) (s : y^4=384*x) :
    Node N y z i (nodes z i) X := by
  obtain ⟨b,f,v,u,h⟩ := q
  obtain ⟨r,w⟩ := slope c i
  have g : (y^2*nodes z i^2)^2=16*(24*(x+(i:ℝ)*m)) := by
    rw [mul_pow,← pow_mul,← pow_mul,show 2*2=4 by decide,s,w,e]
    ring
  have j : shift y (nodes z i) X=y^2*nodes z i^2-4*G := by rw [shift,v];ring
  have d : 0≤shift y (nodes z i) X := by
    rw [j]
    by_contra! k
    have m₀ : y^2*nodes z i^2<4*G := by linarith only [k]
    have := pow_lt_pow_left₀ m₀ (by positivity) (by decide : 2≠0)
    linarith only [g,this,u]
  refine ⟨b,r,w,by positivity,l,d,?_⟩
  have r₂ : y^2≤y^2*nodes z i^2+4*G := by
    linarith only [le_mul_of_one_le_right (sq_nonneg y) (one_le_pow₀ r (n:=2)),f]
  have step := mul_le_mul_of_nonneg_left r₂ d
  rw [j] at step ⊢
  apply le_of_mul_le_mul_right _ (show 0<y by positivity)
  linarith only [step,g,h,mul_le_mul_of_nonneg_left t (sq_nonneg N)]

end
end A366724.Lyric
#print axioms A366724.Lyric.slope
#print axioms A366724.Lyric.sample
end

/- LyricBridge -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

variable {N K m x z y H : ℝ} {i k n : ℕ}

def pay (H N m : ℝ) := 10^6*H*N^3*m

theorem distant (p : Scale N K m x) (e : K^4≤48*N*m) (a : 1≤H) (h : 1≤k) :
    (K^4)^k < K*(pay H N m)^k := by
  have b := p.steps
  have u := p.jump
  have v : N≤H*N^3 :=
    (le_self_pow₀ b (by decide : 3≠0)).trans (le_mul_of_one_le_left (by positivity) a)
  have t : K^4<pay H N m := by
    unfold pay
    linarith only [mul_le_mul_of_nonneg_right v u.le,e,show 0<N*m by positivity]
  have l := pow_lt_pow_left₀ t (show 0≤K^4 by positivity) (show k≠0 by omega)
  exact l.trans_le (le_mul_of_one_le_left (by unfold pay;positivity) p.start)

theorem final_size (p : Scale N K m x) (e : K^4≤48*x) (a : 1≤H) (h : 1≤k)
    (c : 0<z) (v : y≤5*K) (l : m=8*x*z) (m₀ : 1<y*(scaleAt H N z)^k) :
    (K^4)^k < K*(pay H N m)^k := by
  have b := p.steps
  have i := p.start
  have r := p.ini
  have s : 0<scaleAt H N z := by unfold scaleAt;positivity
  have u : 5*scaleAt H N z*K^4 ≤ pay H N m := by
    unfold pay scaleAt
    rw [l]
    linarith only [mul_le_mul_of_nonneg_left e (show 0≤H*N^3*z by positivity),
      show 0<H*N^3*x*z by positivity]
  have j : y ≤ K*5^k := by
    rw [mul_comm] at v
    exact v.trans (mul_le_mul_of_nonneg_left (le_self_pow₀ (by norm_num) (by omega)) (by positivity))
  have q := m₀.trans_le (mul_le_mul_of_nonneg_right j (by positivity))
  have d := mul_lt_mul_of_pos_right q (show 0<(K^4)^k by positivity)
  rw [one_mul,mul_assoc K,← mul_pow, mul_assoc K,← mul_pow] at d
  exact d.trans_le (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) u k) (by positivity))

theorem force {T : ℕ} {G X : ℕ → ℤ} (p : Scale N K m x) (w : (n:ℝ)≤N)
    (j : ∃ s, Fits k n T s) (f : ∀ i ≤ n, raw N K m x i (G i) (X i)) :
    K^(4*k-1)<(pay T N m)^k := by
  obtain ⟨s,v⟩ := j
  have g := v
  obtain ⟨_,_,_,_,_,_,_,_,a,h,_⟩ := g
  have u : (1:ℝ)≤T := by exact_mod_cast (show 1≤T by omega)
  apply lt_of_mul_lt_mul_left _ (show 0≤K by linarith only [p.start])
  rw [← pow_succ',Nat.sub_add_cancel (by omega),pow_mul]
  by_cases b : K^4≤48*N*m
  · exact distant p b u h
  obtain ⟨e,t,l⟩ := ground p (lt_of_not_ge b)
  have i := p.jump
  have m₀ := p.ini
  let z := m/(8*x)
  have c : 0<z := by unfold z;positivity
  have d : m=8*x*z := by unfold z;field_simp
  have r := p.start.trans t
  have q : matchAt N (fourth (384*x)) z n (nodes z) X := by
    intro i s
    exact sample (f i s) ((by exact_mod_cast s : (i:ℝ)≤n).trans w) d c r t (four (by positivity))
  exact final_size p e u h c l d (separate v q p.steps c r (margin p t c d))

end
end A366724.Lyric
#print axioms A366724.Lyric.distant
#print axioms A366724.Lyric.final_size
#print axioms A366724.Lyric.force
end
