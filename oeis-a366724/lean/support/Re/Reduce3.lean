import SuffixJump
namespace A366724.Rigid
open Quartic
variable {v x m K b h y z : ℕ} {u : ℕ → ℕ}

theorem bend (hv : 5 ≤ v) (hb : 60 ≤ b) (hl : v ≤ 5*h) (bh : h ≤ b)
    (l : Cross.located v x (b-h)) (r : Cross.located v z (b+h))
    (mid : Cross.located v y b) (eq : x+z=2*y) : False := by
  have q := (slot_cap (by omega : 2 ≤ v) mid).2
  have a := (Cross.enclosure l).1
  have c := (Cross.enclosure r).1
  have rule : P (b-h)+P (b+h) ≤ 2*(P b+W v b) := by omega
  have e : 50*((v:ℤ)+1) ≤ (b:ℤ)*v :=
    by linarith only [mul_le_mul_of_nonneg_right (show (60:ℤ) ≤ b by omega) (Int.natCast_nonneg v),show (5:ℤ) ≤ v by omega]
  have f := mul_le_mul_of_nonneg_left e (show 0 ≤ (b:ℤ)*v by positivity)
  have q₁ := pow_le_pow_left₀ (Int.natCast_nonneg v) (show (v:ℤ) ≤ 5*h by omega) 2
  have q₂ := mul_le_mul_of_nonneg_left q₁ (sq_nonneg (b:ℤ))
  have t := mul_le_mul_of_nonneg_right (show (60:ℤ) ≤ b by omega) (sq_nonneg (h:ℤ))
  have h₀ : (1:ℤ) ≤ h := by omega
  have h₂ := pow_le_pow_left₀ (by decide) h₀ 2
  unfold P at rule
  rw [Nat.cast_sub bh] at rule
  push_cast at rule
  linarith only [rule,upper_W v b,t,h₂,f,q₂,pow_nonneg (Int.natCast_nonneg h) 4]

theorem ratio (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (edge : u (v+1) ≤ 16*v) : u (v+1) < 3*v := by
  by_contra! late
  have high := (Merged.after_70 hv hm p).2
  have v5 : 5 ≤ v := by omega
  let K := u (v+1)
  obtain ⟨d,s,final⟩ := jumps high late edge hv hm p rfl
  obtain ⟨n,_,le,l,h⟩ := length_pick v5 s
  have t := same_jump high late v5 p rfl s final le h
  have t₁ := t n (by omega)
  have t₂ := t (2*n) le_rfl
  rw [Nat.mul_assoc] at t₂
  let b := u (v+1-n)
  have v₁ : b+n*d=K := t₁
  have v₂ : u (v+1-2*n)=b-n*d := by unfold b;omega
  have h4 : d ≤ 4 := by unfold Small at s;omega
  have deep : 60 ≤ b := by unfold K at v₁;omega
  have q := p _ (show v+1-2*n ≤ v+1 by omega)
  rw [v₂] at q
  have r := p (v+1) le_rfl
  change Cross.located _ _ K at r
  rw [← v₁] at r
  refine bend v5 deep l (by unfold b;omega) q r (p _ (by omega)) ?_
  have e : ((v+1-2*n)+(v+1))*m=2*(v+1-n)*m := by congr 1;omega
  rw [Nat.add_mul,Nat.mul_assoc] at e
  omega

end A366724.Rigid
#check @A366724.Rigid.ratio
#print axioms A366724.Rigid.ratio
