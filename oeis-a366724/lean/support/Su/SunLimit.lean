import SunMass
namespace A366724.Sun
noncomputable section
open Filter Topology

def power (x : Signal) (r : ℝ) (j n : ℕ) := W n x (fun k ↦ (((k:ℝ)+r)/(n+r))^j)

theorem step (x : Signal) (r : ℝ) (j n : ℕ) (rp : 0 < r) :
    power x r (j+1) (n+1)=
      (1-r/((n:ℝ)+1+r))*power (turn x) (r+1) j n +
      (r/((n:ℝ)+1+r))*power x r j (n+1) := by
  let d := (n:ℝ)+1+r
  let f : Signal := fun k ↦ (((k:ℝ)+r)/d)^j
  have dp : 0 < d := by unfold d;positivity
  have a : (fun k : ℕ ↦ (((k:ℝ)+r)/d)^(j+1)) =
      fun k : ℕ ↦ (1/d)*((k:ℝ)*f k)+(r/d)*f k := by
    funext k
    unfold f
    rw [pow_succ]
    ring
  have v : (fun k : ℕ ↦ (((k:ℝ)+(r+1))/(n+(r+1)))^j)=turn f := by
    funext k
    unfold turn f d
    push_cast
    ring
  unfold power
  push_cast
  rw [v]
  change W (n+1) x (fun k : ℕ ↦ (((k:ℝ)+r)/d)^(j+1))=
    (1-r/d)*W n (turn x) (turn f)+r/d*W (n+1) x f
  rw [a,add,scale,scale,peel]
  have q : 1/d*(n+1:ℝ)=1-r/d := by
    field_simp
    unfold d
    ring
  rw [← mul_assoc,q]

theorem converge (x : Signal) (r : ℝ) (rp : 0 < r) (j : ℕ) :
    Tendsto (power x r j) atTop (𝓝 (x j)) := by
  induction j generalizing r x with
  | zero =>
    apply (tendsto_const_nhds (x:=x 0)).congr
    intro n
    simp [power,constant]
  | succ j ih =>
    have s : Tendsto (fun n : ℕ ↦ (n:ℝ)+1+r) atTop atTop :=
      by
        apply tendsto_atTop_mono _ (tendsto_natCast_atTop_atTop (R:=ℝ))
        intro n;linarith
    have p : Tendsto (fun n : ℕ ↦ r/((n:ℝ)+1+r)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop s
    have m : Tendsto (fun n : ℕ ↦ 1-r/((n:ℝ)+1+r)) atTop (𝓝 (1-0)) :=
      tendsto_const_nhds.sub p
    have a := m.mul (ih (turn x) (r+1) (by positivity))
    have b := p.mul ((tendsto_add_atTop_iff_nat 1).mpr (ih x r rp))
    apply (tendsto_add_atTop_iff_nat 1).mp
    simp only [sub_zero,one_mul,zero_mul] at a b
    have h := a.add b
    rw [add_zero] at h
    exact h.congr (fun n ↦ (step x r j n rp).symm)

end
end A366724.Sun
#print axioms A366724.Sun.converge
