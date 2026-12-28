import LadTurn
namespace A366724.Ladder
open Bend
variable {K v i k t x m B L : ℕ} {u : ℕ → ℕ}

noncomputable def midroot (t : ℕ) := Real.sqrt (stamp t)
noncomputable def shifted (t : ℕ) := Real.sqrt (midroot t+29/4)

theorem mid_pow (t : ℕ) : midroot t * midroot t=stamp t := by
  rw [← sq,midroot,Real.sq_sqrt (by positivity)]

theorem mid_pos (t : ℕ) : 0 ≤ midroot t := Real.sqrt_nonneg _
theorem shifted_pos (t : ℕ) : 0 < shifted t := by
  have := mid_pos t
  unfold shifted
  positivity

theorem shifted_pow (t : ℕ) : shifted t*shifted t=midroot t+29/4 := by
  have := mid_pos t
  rw [← sq,shifted,Real.sq_sqrt (by positivity)]

theorem cost (hv : 14 ≤ v) (hk : 100 ≤ k) (vk : v*(v+1) ≤ k) :
    (24+3*v*(v+1))*(k+2)^2 ≤ 3*(v+1)^2*k^2 := by
  have a : 24+3*v*(v+1) ≤ 4*k := by linarith only [vk,hk]
  have b : 3*(v+1)^2 ≥ 24+3*v*(v+1)+21 := by linarith only [hv]
  linarith only [Nat.mul_le_mul_right (4*k+4) a,Nat.mul_le_mul_right (k^2) b,
    Nat.mul_le_mul_right k hk,Nat.zero_le k]

theorem edge_sharp (hv : 14 ≤ v) (hk : 100 ≤ k) (vk : v*(v+1) ≤ k)
    (p : Cross.located v t k) (bk : K ≤ B*(k+2)) :
    0 ≤ shifted t-((k:ℝ)+1/2) ∧
    (K:ℝ)^2*(shifted t-((k:ℝ)+1/2)) ≤ 3*(v+1:ℝ)^2*B^2 := by
  let y := (k:ℝ)^2+k-7
  let f := shifted t
  let g := midroot t
  let a := (k:ℝ)+1/2
  have l : (100:ℝ) ≤ k := by exact_mod_cast hk
  have kp : 0 < (k:ℝ) := by positivity
  have yp : (k:ℝ)^2 ≤ y := by unfold y;linarith only [l]
  have fp : 0 < f := shifted_pos t
  have gp : 0 ≤ g := mid_pos t
  have ap : (k:ℝ) ≤ a := by unfold a;linarith
  have s := side (by omega : 3 ≤ v) p
  unfold core err at s
  push_cast at s
  have lo : y^2 ≤ stamp t := by unfold y;exact_mod_cast s.1
  have hi : (stamp t:ℝ) ≤ y^2+(96+12*(v:ℝ)*(v+1))*k := by unfold y;exact_mod_cast s.2
  have u : g*g=stamp t := mid_pow t
  have w : f*f=g+29/4 := shifted_pow t
  have eq : a^2=y+29/4 := by unfold a y;ring
  have le : y ≤ g := by nlinarith only [lo,u,gp]
  have z : a ≤ f := by nlinarith only [w,eq,le,fp]
  have q1 := mul_le_mul_of_nonneg_right
    (show 2*(k:ℝ)^2 ≤ g+y by linarith only [yp,le]) (sub_nonneg.mpr le)
  have q2 := mul_le_mul_of_nonneg_right
    (show 2*(k:ℝ) ≤ f+a by linarith only [ap,z]) (sub_nonneg.mpr z)
  have g1 : (f-a)*(k:ℝ)^2 ≤ 24+3*(v:ℝ)*(v+1) := by
    apply le_of_mul_le_mul_left _ kp
    linarith only [q1,u,hi,mul_le_mul_of_nonneg_left q2 (sq_nonneg (k:ℝ)),
      congrArg (fun t : ℝ ↦ t*(k:ℝ)^2) w,congrArg (fun t : ℝ ↦ t*(k:ℝ)^2) eq]
  have g2 : (K:ℝ) ≤ B*((k:ℝ)+2) := by exact_mod_cast bk
  have fee : (24+3*(v:ℝ)*(v+1))*((k:ℝ)+2)^2 ≤ 3*(v+1:ℝ)^2*k^2 :=
    by exact_mod_cast cost hv hk vk
  refine ⟨sub_nonneg.mpr z,?_⟩
  apply le_of_mul_le_mul_right _ (sq_pos_of_pos kp)
  have g3 := mul_le_mul (pow_le_pow_left₀ (by positivity : (0:ℝ) ≤ K) g2 2) g1
    (mul_nonneg (sub_nonneg.mpr z) (sq_nonneg _)) (sq_nonneg _)
  change (K:ℝ)^2*(f-a)*(k:ℝ)^2 ≤ _
  linarith only [g3,mul_le_mul_of_nonneg_right fee (sq_nonneg (B:ℝ))]

theorem extent (hv : 14 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (hi : i ≤ L) (lv : L ≤ v) (lb : v+1 ≤ B^4*(v+1-L)) :
    100 ≤ u (v+1-i) ∧ v*(v+1) ≤ u (v+1-i) ∧ K ≤ B*(u (v+1-i)+2) := by
  have b := Step2048.distant (by omega : 2 ≤ v) hm p
  have t := Bend.full_cubic (by omega) hm p e (b.2.trans_eq e.symm) (b.1.trans_eq e.symm)
  have top := Bend.total (by omega : 3 ≤ v) p e (v+1-i) (by omega)
  have s := Nat.le_mul_of_pos_left K (by omega : 0 < v+1-i)
  have q : v*(v+1) ≤ u (v+1-i) := by
    apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < v+1)
    linarith only [s,t,top,hv,Nat.zero_le (v^2),Nat.zero_le (v^3)]
  have h := Nat.mul_le_mul hv (show 15 ≤ v+1 by omega)
  have z := Nat.mul_le_mul_left (B^4) (show v+1-L ≤ v+1-i by omega)
  have bp : 1 ≤ B^4 := by
    by_contra! bad
    rw [show B^4=0 by omega,zero_mul] at lb
    omega
  have w := Bend.compare (by omega : 3 ≤ v) p e (j:=v+1-i) (by omega)
    (by decide : 1 ≤ 1) bp (by omega)
  rw [one_mul,← mul_pow] at w
  refine ⟨by omega,q,?_⟩
  by_contra! bad
  exact (Nat.pow_le_pow_left bad.le 4).not_gt w

end A366724.Ladder
#print axioms A366724.Ladder.edge_sharp
#print axioms A366724.Ladder.extent
