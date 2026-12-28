import Grove09

/- HawkCore -/
section
/- HawkPeak -/
section
namespace A366724.GroveHawk
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveStem GroveSeam GroveWisp
variable {a b c : ℚ} {T t s : ℝ} {x w : ℂ → ℂ} {z : GroveRind.Basis}

def Pin (z : GroveRind.Basis) (x w : ℂ → ℂ) (t : ℝ) :=
  |t| ≤ 80 ∧ Height z (2^65536) (x t) (w t)
def Target (z : GroveRind.Basis) (x w : ℂ → ℂ) (v : ℝ) :=
  ∃ t : ℝ, Pin z x w t ∧ re x t=v

theorem Pin.neg (p : RealCurve a b c x w T) (h : Pin z x w t) : Pin z x w (-t) := by
  obtain ⟨e,q,r⟩ := h
  rw [Pin,abs_neg,(p.flow.neg t).1,(p.flow.neg t).2]
  exact ⟨e,q,r.neg⟩

theorem zero (p : RealCurve a b c x w T) (z : GroveRind.Basis) : Target z x w 0 := by
  refine ⟨0,⟨by norm_num,?_⟩,p.cycle.run.x0⟩
  rw [Complex.ofReal_zero,p.flow.root.x0,p.flow.root.w0]
  exact (tiny z).weaken (one_le_pow₀ (by norm_num))

theorem pin_period (p : RealCurve a b c x w T) (z : GroveRind.Basis) : Pin z x w (2*T) := by
  have k := p.cycle.pos
  exact ⟨by rw [abs_of_pos (by positivity)];linarith only [p.cycle.hi],height_zero p _⟩

theorem shift_zero (p : RealCurve a b c x w T) {u v : ℝ} (h : re x (u+v)=0) :
    re x u=re x v := by
  have l := p.cycle.run.period h (-v)
  rwa [show -v+(u+v)=u by ring,(p.cycle.run.neg _).1] at l

theorem shorter (p : RealCurve a b c x w T) (h : Target z x w t) (v : re x s ≠ t)
    (e : |re x s-t| ≤ 1/4) :
    ∃ y : ℝ, Pin z x w y ∧ ∃ k : ℤ, |(k:ℝ)| ≤ 8*|s+y|+1 ∧
      s+y-k*(2*T) ≠ 0 ∧ (s+y-k*(2*T))^2 ≤ 2*|re x s-t| := by
  obtain ⟨m,h,u⟩ := h
  have q : ∃ y, Pin z x w y ∧ re x y=t ∧ re x (s+y) ≤ |re x s-t| := by
    rcases p.cycle.run.values s m with l|l
    · exact ⟨m,h,u,by rwa [u] at l⟩
    exact ⟨-m,h.neg p,(p.cycle.run.neg _).1.trans u,by rwa [u,sub_eq_add_neg,sub_eq_add_neg] at l⟩
  obtain ⟨y,h₁,z₁,l⟩ := q
  obtain ⟨k,r,d⟩ := p.cycle.short (l.trans e)
  refine ⟨y,h₁,k,r,?_,d.trans (mul_le_mul_of_nonneg_left l (by norm_num))⟩
  intro n
  apply v
  apply Eq.trans _ z₁
  apply shift_zero p
  rw [sub_eq_zero.mp n,p.cycle.phase.int_mul_eq,p.cycle.run.x0]

end
end A366724.GroveHawk
#print axioms A366724.GroveHawk.zero
#print axioms A366724.GroveHawk.pin_period
#print axioms A366724.GroveHawk.shorter
end

/- HawkTier -/
section
namespace A366724.GroveHawk
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

def Tier (m : ℤ) (n : ℕ) :=
  6 ≤ n ∧ m ≤ 10^(4^n:ℕ) ∧ 10^(4^(n-1):ℕ) < m
variable {m : ℤ} {n : ℕ}

theorem some_tier (h : 10^1024 < m) : ∃ n, Tier m n := by
  have l : ∃ n : ℕ, m ≤ 10^(4^n:ℕ) := by
    obtain ⟨n,v⟩ := pow_unbounded_of_one_lt m (by decide : (1:ℤ) < 10)
    exact ⟨n,v.le.trans (pow_le_pow_right₀ (by decide) ((Nat.lt_two_pow_self (n:=n)).le.trans
        (Nat.pow_le_pow_left (by decide : (2:ℕ) ≤ 4) n)))⟩
  let k := Nat.find l
  have k₀ : m ≤ 10^(4^k:ℕ) := Nat.find_spec l
  have k₁ : 6 ≤ k := by
    by_contra! b
    have e : (4:ℕ)^k ≤ 1024 :=
      (Nat.pow_le_pow_right (by decide) (show k ≤ 5 by omega)).trans (by decide)
    exact h.not_ge (k₀.trans (pow_le_pow_right₀ (by decide) e))
  exact ⟨k,k₁,k₀,lt_of_not_ge (Nat.find_min l (show k-1 < k by omega))⟩

theorem coeff_size {M : ℕ} (k : 6 ≤ n) (b : M ≤ 2^(n+22)) :
    2*(M^2/2^60) ≤ 4^(n-1) := by
  have g := Nat.pow_le_pow_left b 2
  have w := Nat.mul_div_le (M^2) (2^60)
  apply Nat.le_of_mul_le_mul_left _ (by decide : 0 < 2^60)
  have r : 2*((2:ℕ)^(n+22))^2 ≤ 2^60*4^(n-1) := by
    rw [← pow_mul,← pow_succ',show (4:ℕ)=2^2 by decide,← pow_mul,← pow_add]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  linarith only [r,g,w]

theorem Tier.main (h : Tier m n) {M : ℕ} (b : M ≤ 2^(n+22)) :
    (2:ℝ)^((M^2/2^60)*2+256) < m := by
  have u := coeff_size h.1 b
  have v : 256 ≤ (4:ℕ)^(n-1) :=
    (show 256 ≤ (4:ℕ)^4 by decide).trans (Nat.pow_le_pow_right (by decide)
      (by have := h.1;omega))
  have k := pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2)
    (show (M^2/2^60)*2+256 ≤ 2*(4:ℕ)^(n-1) by omega)
  apply k.trans_lt
  rw [pow_mul]
  apply lt_of_le_of_lt (pow_le_pow_left₀ (by positivity) (by norm_num : (2:ℝ)^2 ≤ 10) _)
  exact_mod_cast h.2.2

theorem Tier.close (h : Tier m n) {M : ℕ} (b : M ≤ 2^(n+22))
    {t : ℝ} (l : t^2*m ≤ 2^256) :
    2^(M^2/2^60)*|t| ≤ 1 := by
  by_contra! e
  have y := h.main b
  have v : 0 < (m:ℝ) := lt_trans (by positivity) y
  have g := pow_lt_pow_left₀ e (by norm_num) (by decide : (2:ℕ) ≠ 0)
  rw [one_pow,mul_pow,sq_abs,← pow_mul] at g
  rw [pow_add] at y
  have a := mul_le_mul_of_nonneg_left l
    (show 0 ≤ (2:ℝ)^((M^2/2^60)*2) by positivity)
  linarith only [a,y,mul_lt_mul_of_pos_right g v]

end
end A366724.GroveHawk
#print axioms A366724.GroveHawk.some_tier
#print axioms A366724.GroveHawk.coeff_size
#print axioms A366724.GroveHawk.Tier.main
#print axioms A366724.GroveHawk.Tier.close
end

/- HawkHeight -/
section
namespace A366724.GroveHawk
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveSeam GroveStem
variable {a b c : ℚ} {r x' p q s t : ℝ} {x w : ℂ → ℂ} {z : GroveRind.Basis}
    {m i j l k : ℤ} {n : ℕ}

def Code (i j l : ℤ) (n : ℕ) := |i| ≤ (2:ℤ)^(n+10) ∧ |j| ≤ (2:ℤ)^(n+10) ∧
  |l| ≤ (2:ℤ)^(n+10) ∧ ¬ (|i| ≤ (2:ℤ)^1280 ∧ |j| ≤ (2:ℤ)^1280 ∧ |l| ≤ (2:ℤ)^1280)

def combo (i j l : ℤ) (p q s : ℝ) := i*p+j*q+l*s

theorem coeff_real {j : ℤ} (v : |j| ≤ (2:ℤ)^(n+10)) (p : |t| ≤ 80) :
    |j*t| ≤ (2:ℝ)^(n+10)*80 := by
  rw [abs_mul]
  exact mul_le_mul (by exact_mod_cast v) p (abs_nonneg _) (by positivity)

theorem last (h : Code i j l n) (u : |p| ≤ 80) (v : |q| ≤ 80) (g : |s| ≤ 80)
    (f : |t| ≤ 80) (z' : |(k:ℝ)| ≤ 8*|combo i j l p q s+t|+1) :
    |k| ≤ (2:ℤ)^(n+22) := by
  have w := (abs_add_le (combo i j l p q s) t).trans
    (add_le_add ((abs_add_le (i*p+j*q) (l*s)).trans
      (add_le_add ((abs_add_le (i*p) (j*q)).trans
        (add_le_add (coeff_real h.1 u) (coeff_real h.2.1 v))) (coeff_real h.2.2.1 g))) f)
  have b : |(k:ℝ)| ≤ (2:ℝ)^(n+22) := by
    rw [show n+22=n+10+12 by omega,pow_add _ (n+10)]
    linarith only [z',w,one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2) (n:=n+10)]
  exact_mod_cast b

set_option maxHeartbeats 600000 in
theorem extrema (h : Code i j l n) (u : |k| ≤ (2:ℤ)^(n+22))
    {M : ℤ} (t : Sprig.Peak ![i,j,l,(1:ℤ),-k] M) :
    2^1280 ≤ M.toNat ∧ M.toNat ≤ (2:ℕ)^(n+22) := by
  have mc (u : ℤ) (l : |u| ≤ M) : u.natAbs ≤ M.toNat := by
    rw [Int.abs_eq_natAbs] at l;omega
  have a := mc i (t.bound 0)
  have b := mc j (t.bound 1)
  have c := mc l (t.bound 2)
  have z := h.2.2.2
  constructor
  · by_contra! y
    apply z
    exact ⟨by rw [Int.abs_eq_natAbs];exact_mod_cast (a.trans y.le),
      by rw [Int.abs_eq_natAbs];exact_mod_cast (b.trans y.le),
      by rw [Int.abs_eq_natAbs];exact_mod_cast (c.trans y.le)⟩
  have e : (2:ℤ)^(n+10) ≤ 2^(n+22) := pow_le_pow_right₀ (by decide) (by omega)
  have w : M ≤ (2:ℤ)^(n+22) := by
    obtain ⟨r,rfl⟩ := t.top
    fin_cases r
    · exact h.1.trans e
    · exact h.2.1.trans e
    · exact h.2.2.1.trans e
    · exact abs_one.trans_le (one_le_pow₀ (by decide : (1:ℤ) ≤ 2) (n:=n+22))
    exact (abs_neg k).trans_le u
  apply Int.toNat_le.mpr
  rw [Nat.cast_pow,Nat.cast_ofNat]
  exact w

end
end A366724.GroveHawk
#print axioms A366724.GroveHawk.coeff_real
#print axioms A366724.GroveHawk.last
#print axioms A366724.GroveHawk.extrema
end

/- HawkEnd -/
section
namespace A366724.GroveHawk
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveSeam GroveStem
variable {a b c : ℚ} {r p q s t : ℝ} {x w : ℂ → ℂ} {z : GroveRind.Basis}
    {m i j l k : ℤ} {n : ℕ}

theorem conflict (y : RealCurve a b c x w r) (f : GroveRind.Model a b c) (p₀ : z 0=1)
    (g : Code i j l n) (v : Tier m n)
    (p₁ : Pin z x w p) (p₂ : Pin z x w q) (p₃ : Pin z x w s) (p₄ : Pin z x w t)
    (cost : |(k:ℝ)| ≤ 8*|combo i j l p q s+t|+1)
    (nz : combo i j l p q s+t-k*(2*r) ≠ 0)
    (limit : (combo i j l p q s+t-k*(2*r))^2*m ≤ 2^256) : False := by
  let U : Fin 5 → ℤ := ![i,j,l,1,-k]
  let V : Fin 5 → ℝ := ![p,q,s,t,2*r]
  have h (i : Fin 5) : Pin z x w (V i) := by
    fin_cases i
    · exact p₁
    · exact p₂
    · exact p₃
    · exact p₄
    exact pin_period y _
  have one : ∃ i, |U i|=1 := ⟨3,abs_one⟩
  have eq : GroveYard.total U V=combo i j l p q s+t-k*(2*r) := by
    simp [GroveYard.total,Fin.sum_univ_succ,U,V,combo]
    ring
  obtain ⟨M,d⟩ := Sprig.largest 0 U
  obtain ⟨m₁,m₂⟩ := extrema g (last g p₁.1 p₂.1 p₃.1 p₄.1 cost) d
  have z₁ := GroveGale.linear (by simp : Fintype.card (Fin 5) ≤ 5) y f p₀ V
    (fun i ↦ (h i).1) (fun i ↦ (h i).2) U d one m₁ (by rwa [eq])
  rw [eq] at z₁
  exact z₁.not_ge (v.close m₂ limit)

set_option exponentiation.threshold 320 in
theorem separate (y : RealCurve a b c x w r) (f : GroveRind.Model a b c) (p₀ : z 0=1)
    (g : Code i j l n) (v : Tier m n)
    (p₁ : Pin z x w p) (p₂ : Pin z x w q) (p₃ : Pin z x w s) (ut : Target z x w t)
    (nz : re x (combo i j l p q s) ≠ t)
    (bound : |re x (combo i j l p q s)-t| * m ≤ 2^255) : False := by
  have a : (2:ℝ)^258 < m := by
    have u : (2:ℤ)^258 < m :=
      (by decide +kernel : (2:ℤ)^258 < 10^1024).trans_le
        ((pow_le_pow_right₀ (by decide) ((show 1024 ≤ (4:ℕ)^5 by decide).trans
          (Nat.pow_le_pow_right (by decide) (by have := v.1;omega)))).trans v.2.2.le)
    exact_mod_cast u
  have mp : (0:ℝ) < m := lt_trans (by positivity) a
  have e : |re x (combo i j l p q s)-t| ≤ 1/4 := by
    apply le_of_mul_le_mul_right _ mp
    linarith only [bound,a]
  obtain ⟨a,h,k,b,d,u⟩ := shorter y ut nz e
  apply conflict y f p₀ g v p₁ p₂ p₃ h b d
  linarith only [bound,mul_le_mul_of_nonneg_right u mp.le]

end
end A366724.GroveHawk
#print axioms A366724.GroveHawk.conflict
#print axioms A366724.GroveHawk.separate
end
end
