import AxisPack
namespace A366724.PellPoint
variable {n p m : ℕ} {x a : ℤ}

theorem roots_join (hp : p.Coprime m) (u : support p) (v : support m) :
    support (p*m) := by
  obtain ⟨zp,wp,az,aw⟩ := u
  obtain ⟨zm,wm,bz,bw⟩ := v
  let f := ZMod.chineseRemainder hp
  refine ⟨f.symm (zp,zm),f.symm (wp,wm),f.injective ?_,f.injective ?_⟩
  · rw [map_pow,RingEquiv.apply_symm_apply,map_ofNat]
    exact Prod.ext az bz
  unfold delta
  rw [map_pow,RingEquiv.apply_symm_apply,map_sub,map_ofNat,map_mul,map_ofNat,RingEquiv.apply_symm_apply]
  exact Prod.ext aw bw

theorem corr (hp : p.Prime) (r : p ∣ m) (e : (m:ℤ) ∣ x^2-a)
    (nz : (2:ZMod p)*x≠0) :
    ∃ k : ℤ, ((p*m:ℕ):ℤ) ∣ (x+m*k)^2-a := by
  let : Fact p.Prime := ⟨hp⟩
  obtain ⟨v,hv⟩ := e
  obtain ⟨k,u⟩ := ZMod.intCast_surjective (-(v:ZMod p)/((2:ZMod p)*(x:ZMod p)))
  have j : (p:ℤ) ∣ v+2*x*k := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
    push_cast
    rw [u,mul_div_cancel₀ _ nz,add_neg_cancel]
  have g : (p:ℤ) ∣ m := Nat.cast_dvd_cast r
  refine ⟨k,?_⟩
  rw [Nat.cast_mul,mul_comm (p:ℤ),show (x+(m:ℤ)*k)^2-a=(m:ℤ)*(v+2*x*k+(m:ℤ)*k^2)
    by linear_combination hv]
  exact mul_dvd_mul (dvd_refl _) (dvd_add j (dvd_mul_of_dvd_left g _))

theorem smooth (hp : p.Prime) (h : p=7 ∨ p=71 ∨ p=29567)
    {z w : ZMod p} (e : z^2=2) (t : w^2=delta z) : 2*z≠0 ∧ 2*w≠0 := by
  have u : (2:ZMod p) ≠ 0 := by rcases h with (rfl|rfl|rfl) <;> decide +kernel
  have v : (15499682306:ZMod p) ≠ 0 := by rcases h with (rfl|rfl|rfl) <;> decide +kernel
  let : Fact p.Prime := ⟨hp⟩
  constructor
  · apply mul_ne_zero u
    intro n
    exact u (by rw [← e,n];ring)
  apply mul_ne_zero u
  intro n
  rw [n,zero_pow (by decide : 2 ≠ 0)] at t
  unfold delta at t
  apply v
  linear_combination (400896+296831*z)*t - 296831^2*e

end A366724.PellPoint
#print axioms A366724.PellPoint.roots_join
#print axioms A366724.PellPoint.corr
#print axioms A366724.PellPoint.smooth
