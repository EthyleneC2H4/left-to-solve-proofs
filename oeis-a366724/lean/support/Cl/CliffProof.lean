import CliffView

/- CliffProject -/
section
namespace A366724.Cliff
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest Sound
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : Rind.Basis}

theorem via_two (h : Bay.plane u m=0) (s : 100 ≤ m) (t : low θ) {P : Bay.MW.W.Point}
    (e : Bay.MW.coord P=Bay.MW.ratio u m) : Near m (lowVal P) (bayLimit θ) := by
  have b : 6 ≤ m := by omega
  obtain ⟨l,r⟩ := Bay.MW.between h b
  have f : (0:ℝ) < 5*u+126*m-318 := by
    exact_mod_cast (show 0 < 5*u+126*m-318 from (Bay.MW.project h b).1)
  have eq : (Bay.MW.coord P:ℝ) =
      (51144*u-207432*m-412680)/(5*(u:ℝ)+126*m-318) := by
    rw [e]
    unfold Bay.MW.ratio Bay.num Bay.den
    push_cast
    apply (eq_div_iff f.ne').mpr
    rw [sub_mul,div_mul_cancel₀ _ f.ne']
    ring
  rw [lowCoord,eq,div_div_eq_mul_div]
  apply t.near (by exact_mod_cast s) (by exact_mod_cast l) (by exact_mod_cast r)
  unfold Bay.plane at h
  exact_mod_cast h

theorem via_four (h : Vale.Beam.plane u m=0) (s : 100 ≤ m) (k : 7*m ≤ u)
    (t : high θ) {P : Vale.MW.W.Point}
    (e : Vale.MW.coord P=Vale.Mesa.X (Vale.Mesa.slope u m) /
      Vale.Mesa.D (Vale.Mesa.slope u m)) : Near m (highVal P) (valeLimit θ) := by
  have eq : highVal P=frac (place u m) := by
    rw [highCoord,e]
    unfold Vale.Mesa.X Vale.Mesa.D Vale.Mesa.xp Vale.Mesa.xn Vale.Mesa.dp Vale.Mesa.dn
      Vale.Mesa.slope Vale.Mesa.Wd Vale.Mesa.U Sound.frac Sound.num Sound.den place
    push_cast
    rw [div_div_eq_mul_div]
    simp only [one_pow,mul_one]
  obtain ⟨l,r⟩ := Vale.Beam.between h s k
  rw [eq]
  apply t.near (by exact_mod_cast s) (by exact_mod_cast l) (by exact_mod_cast r)
  unfold Vale.Beam.plane at h
  exact_mod_cast h

end
end A366724.Cliff
#print axioms A366724.Cliff.via_two
#print axioms A366724.Cliff.via_four
end

/- CliffDigits -/
section
namespace A366724.Cliff
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest Sound
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : Rind.Basis}

theorem digits (n : ℕ) :
    4^n+7 ≤ Bay.MW.digits n ∧ 4^n+7 ≤ Vale.MW.digits n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Bay.MW.digits,Vale.MW.digits,pow_succ]
    omega

theorem control (n : ℕ) :
    6+4^n ≤ Bay.MW.digits (n+3) ∧ 25+4*4^n ≤ Vale.MW.digits (n+3) := by
  have k := digits (n+3)
  rw [pow_add] at k
  have t : 1 ≤ (4:ℕ)^n := Nat.one_le_pow n 4 (by decide)
  omega

theorem lowNum {n : ℕ} (h : Tier m n) :
    254000*m ≤ 10^Bay.MW.digits (n+3) := by
  apply (mul_le_mul_of_nonneg_left h.2.1 (by decide : (0:ℤ) ≤ 254000)).trans
  apply (mul_le_mul_of_nonneg_right (by decide : (254000:ℤ) ≤ 10^6) (by positivity)).trans
  rw [← pow_add]
  exact pow_le_pow_right₀ (by decide) (control n).1

theorem highNum {n : ℕ} (h : Tier m n) (s : 100 ≤ m) :
    10^25*m^4 ≤ 10^Vale.MW.digits (n+3) := by
  apply (mul_le_mul_of_nonneg_left (pow_le_pow_left₀
    (show 0 ≤ m by omega) h.2.1 4) (by decide : (0:ℤ) ≤ 10^25)).trans
  rw [← pow_mul,← pow_add,Nat.mul_comm (4^n) 4]
  exact pow_le_pow_right₀ (by decide) (control n).2

end
end A366724.Cliff
#print axioms A366724.Cliff.digits
#print axioms A366724.Cliff.control
#print axioms A366724.Cliff.lowNum
#print axioms A366724.Cliff.highNum
end

/- CliffLowEnd -/
section
namespace A366724.Cliff
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest Sound
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : Rind.Basis}

theorem no_two (h : Bay.plane u m=0) (s : 6 ≤ m) : False := by
  have b := Bay.Scope.tall h s
  have v : 100 ≤ m :=
    (by decide : (100:ℤ) ≤ 10^2).trans ((pow_le_pow_right₀ (by decide)
      (by decide : 2 ≤ 2009769)).trans b.le)
  obtain ⟨n,y⟩ := some_tier
    ((pow_le_pow_right₀ (by decide : (1:ℤ) ≤ 10) (by decide : 1024 ≤ 2009769)).trans_lt b)
  obtain ⟨P,e,k⟩ := Bay.MW.address h s
  let R := Bay.MW.pt (Bay.image h (Bay.MW.project h s).1.ne')
  obtain ⟨i,j,l,r,q⟩ := Bay.MW.raised (n+3) R P e (k.le.trans (lowNum y))
  have u : (2:ℤ)^(n+3+1) ≤ 2^(n+10) := pow_le_pow_right₀ (by decide) (by omega)
  have g : Hawk.Code i j 0 n := by
    refine ⟨l.le.trans u,r.le.trans u,by rw [abs_zero];positivity,?_⟩
    exact fun z ↦ Bay.Alto.excluded h s z.1 z.2.1 q
  obtain ⟨x,w,T,d⟩ := on_data (show bay.chosen from Or.inl rfl)
  obtain ⟨θ,t⟩ := bay_root
  obtain ⟨z,p,a⟩ := t.point d
  have f := via_two h v t (P:=R) rfl
  have c : Target z x w (lowVal 0) := by rw [lowView.null];exact Hawk.zero d z
  have m₀ := Rind.model (show bay.chosen from Or.inl rfl)
  rw [q] at f
  apply Crest.exclude d m₀ lowView p g y (lowA d z) (lowB d z) c a
  · simpa only [zero_zsmul,add_zero] using f.1
  simpa only [zero_zsmul,add_zero] using f.2

end
end A366724.Cliff
#print axioms A366724.Cliff.no_two
end

/- CliffHighEnd -/
section
namespace A366724.Cliff
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest Sound
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : Rind.Basis}

open Vale

theorem no_four (c : Reviewed) (h : Beam.plane u m=0) (s : 100 ≤ m) (e : 7*m ≤ u) :
    False := by
  have k : 10^5000 < m := (pow_le_pow_right₀ (by decide : (1:ℤ) ≤ 10)
    (by decide +kernel : 5000 ≤ 10^308)).trans_lt (Lens.close_limit c h s e)
  have v : Mesa.radius ≤ m := by
    rw [Mesa.radius,Mesa.S,Nat.cast_pow,Nat.cast_ofNat]
    exact (by decide +kernel : (2:ℤ)^16384 ≤ 10^5000).trans k.le
  obtain ⟨n,y⟩ := some_tier
    ((pow_le_pow_right₀ (by decide : (1:ℤ) ≤ 10) (by decide : 1024 ≤ 5000)).trans_lt k)
  obtain ⟨P,a,b,⟨w₁,l⟩,d⟩ := Mesa.address h s e v
  obtain ⟨i,j,k,r,t,f,q⟩ := MW.raised c (n+3) (MW.pt l) P rfl (b.trans (highNum y s))
  have g : Hawk.Code i j k n := by
    rw [show 6+(n+3)+1=n+10 by omega] at r t f
    refine ⟨r.le,t.le,f.le,?_⟩
    rintro ⟨u,v,w⟩
    exact Mesa.separate u v w Mesa.A_verified Mesa.B_verified Mesa.C_verified
      (Mesa.large_time (P:=MW.pt l) d Mesa.three) q
  obtain ⟨x,w,T,z₁⟩ := on_data (show vale.chosen from Or.inr rfl)
  obtain ⟨θ,t'⟩ := vale_root
  obtain ⟨z,p,U⟩ := t'.point z₁
  have near := via_four h s e t' (P:=MW.pt l) a
  have m₀ := Rind.model (show vale.chosen from Or.inr rfl)
  rw [q] at near
  exact Crest.exclude z₁ m₀ highView p g y (highA z₁ z) (highB z₁ z) (highC z₁ z)
    U near.1 near.2

end
end A366724.Cliff
#print axioms A366724.Cliff.no_four
end
