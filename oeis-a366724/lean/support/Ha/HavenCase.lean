import HavenGate

/- HavenConclusion -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}
variable {e x y B : ℕ}

theorem cond (A : All) (l : 10 ≤ b) (f : Jade.hit b c w)
    (v : h ∈ units) (u : arc b c=(↑(h*j^2:ℕ):ℤ)) :
    h ≠ 1 ∧ ∃ D z : ℕ, w=z^2*D ∧ Squarefree D ∧ D%4=3 ∧
      ∃ e d i : ℕ, c-b=e*d*i^2 ∧ D=scale h e*d ∧ profile (d%24) (scale h e) h e := by
  obtain ⟨n,i,_,_,s,sf⟩ := Nat.sq_mul_squarefree_of_pos (Nat.sub_pos_of_lt f.2.1)
  obtain ⟨e,d,q,r,sd,o,p⟩ := Cairn.part sf
  rw [r,mul_comm (i^2)] at s
  have a := impose A l o p sd v q f u s.symm
  obtain ⟨z,t⟩ := shape f v q o p sd u s.symm
  have y := (indices h v e q).1
  have m : scale h e ∣ 6 ∧ Squarefree (scale h e) := by
    have z : ∀ x ∈ units, x ∣ 6 ∧ Squarefree x := by decide +kernel
    exact z _ y
  have sf' := Nat.squarefree_mul_iff.mpr ⟨(clean o p).of_dvd_left m.1,m.2,sd⟩
  refine ⟨?_,_,z,t,sf',?_,e,d,i,s.symm,rfl,a⟩
  · unfold profile at a
    omega
  unfold profile at a
  rcases a with ⟨x,_,r⟩|⟨x,_,r⟩|⟨x,_,_,r⟩ <;> rw [x] <;>
    rw [Nat.mod_mod_of_dvd d (show 8 ∣ 24 by decide)] at r <;> omega

theorem arc_not_sq (A : All) (l : 10 ≤ b) (f : Jade.hit b c w) (i : ℕ) :
    arc b c ≠ (i:ℤ)^2 := by
  intro a
  exact (cond (j:=i) A l f (show 1 ∈ units by decide) (by simpa using a)).1 rfl

end
end A366724.Haven
#print axioms A366724.Haven.cond
#print axioms A366724.Haven.arc_not_sq
end

/- HavenRoots -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

def splits (b c D : ℕ) :=
  ∃ p : ℕ, p.Prime ∧ 7 ≤ p ∧ p ∣ D ∧ ¬p ∣ c-b ∧
    R (b:ℤ)%p=0 ∧ R (c:ℤ)%p=0

theorem odd_from_sq (p : n.Prime) (v : Squarefree s) (t : n ∣ s)
    (e : w=z^2*s) (f : 0 < w) : Odd (w.factorization n) := by
  have g : z^2*s ≠ 0 := e ▸ f.ne'
  rw [e,Nat.factorization_mul (left_ne_zero_of_mul g) (right_ne_zero_of_mul g),
    Nat.factorization_pow,Finsupp.add_apply,Finsupp.smul_apply,smul_eq_mul,
    Nat.factorization_eq_one_of_squarefree v p t]
  exact ⟨_,rfl⟩

theorem off_axis (f : Jade.hit b c w) (y : (g:ℤ)=arc b c) (u : (c-b).gcd g ∣ 4)
    (a : g=j^2*s) (p : 0 < g) (r : Squarefree s) (v : ¬s ∣ 6)
    (e : w=z^2*n) : splits b c n := by
  obtain ⟨q,h,t,i⟩ := Jade.kernel_prime r (Nat.pos_of_dvd_of_pos
    (show s ∣ g by rw [a];exact dvd_mul_left _ _) p) v
  have l : 5 ≤ q := by
    have := h.two_le
    by_contra! m
    interval_cases q <;> first | exact i (by decide) | exact (by decide : ¬Nat.Prime 4) h
  have jg : q ∣ g := by rw [a];exact dvd_mul_of_dvd_right t _
  have qm : ¬q ∣ c-b := fun h ↦ by
    have := Nat.le_of_dvd (by decide : 0 < 4) ((Nat.dvd_gcd h jg).trans u)
    omega
  have iw := product_eq f y
  have wp : 0 < w := by
    have := Nat.mul_pos (Nat.sub_pos_of_lt f.2.1) p
    omega
  have pq : ¬q ∣ 48 := by
    intro z'
    have y : q ∣ 6^4 := z'.trans (by decide)
    exact i (h.dvd_of_dvd_pow y)
  have sg := odd_from_sq h r t a p
  have wq : q ∣ n := by
    by_contra z'
    have w0 : z^2*n ≠ 0 := e ▸ wp.ne'
    have t₀ := congrArg (fun v : ℕ ↦ v.factorization q) iw
    rw [Nat.factorization_mul (Nat.sub_pos_of_lt f.2.1).ne' p.ne',
      Nat.factorization_mul (by decide : 48≠(0:ℕ)) wp.ne',Finsupp.add_apply,Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd qm,Nat.factorization_eq_zero_of_not_dvd pq,e,
      Nat.factorization_mul (left_ne_zero_of_mul w0) (right_ne_zero_of_mul w0),
      Finsupp.add_apply,Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,
      Nat.factorization_eq_zero_of_not_dvd z'] at t₀
    obtain ⟨x,hx⟩ := sg
    omega
  have qw : q ∣ w := by rw [e];exact dvd_mul_of_dvd_right wq _
  have l' : 7 ≤ q := by
    by_contra! a
    interval_cases q
    · exact Jade.no_five f qw
    exact (by decide : ¬Nat.Prime 6) h
  refine ⟨q,h,l',wq,qm,?_,?_⟩
  · rw [f.2.2.1];exact Int.emod_eq_zero_of_dvd (dvd_mul_of_dvd_right (Int.ofNat_dvd.mpr qw) _)
  rw [f.2.2.2];exact Int.emod_eq_zero_of_dvd (dvd_mul_of_dvd_right (Int.ofNat_dvd.mpr qw) _)

end
end A366724.Haven
#print axioms A366724.Haven.odd_from_sq
#print axioms A366724.Haven.off_axis
end

/- HavenBranch -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

theorem unique_sf (p : 0 < z) (u : Squarefree n) (s : Squarefree d)
    (v : z^2*n=j^2*d) : n=d := by
  obtain ⟨i,r⟩ := remove_sq (b:=j) s (by rw [v,mul_comm (j^2)]) p
  have t : i*i ∣ n := ⟨d,by rw [← sq,r]⟩
  have a := Nat.isUnit_iff.mp (u i t)
  simpa [a] using r

theorem branch (A : All) (l : 10 ≤ b) (f : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) :
    splits b c n ∨ (n%4=3 ∧ ∃ h j a d i : ℕ, h ∈ units ∧ h≠1 ∧
       arc b c=(↑(h*j^2:ℕ):ℤ) ∧ c-b=a*d*i^2 ∧
       n=scale h a*d ∧ profile (d%24) (scale h a) h a) := by
  obtain ⟨g,y,q,_⟩ := extract f
  have wp : 0 < w := Nat.pos_of_ne_zero (fun r ↦ Jade.no_five f (by rw [r];simp))
  have zp : 0 < z := Nat.pos_of_ne_zero (fun t ↦ by simp [t] at e;omega)
  have gp := Nat.pos_of_mul_pos_left (show 0 < (c-b)*g by rw [product_eq f y];positivity)
  obtain ⟨s,j,_,_,v,r⟩ := Nat.sq_mul_squarefree_of_pos gp
  by_cases a : s ∣ 6
  · right
    have m : ∀ x : Fin 7, x.val ∣ 6 → x.val ∈ units := by decide
    have h := m ⟨s,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) a)⟩ a
    have w₁ : arc b c=(↑(s*j^2:ℕ):ℤ) := by rw [← y,mul_comm s,v]
    obtain ⟨f₁,D,k,we,sf,u₁,x,d,i,f₂,f₃,f₄⟩ := cond A l f h w₁
    have r := unique_sf zp u sf (e.symm.trans we)
    rw [r]
    exact ⟨u₁,s,j,x,d,i,h,f₁,w₁,f₂,f₃,f₄⟩
  exact .inl (off_axis f y q v.symm gp r a e)

theorem split_forced (A : All) (l : 10 ≤ b) (f : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) (p : n%4≠3) : splits b c n :=
  (branch A l f e u).resolve_right (fun t ↦ p t.1)

end
end A366724.Haven
#print axioms A366724.Haven.unique_sf
#print axioms A366724.Haven.branch
#print axioms A366724.Haven.split_forced
end

/- HavenSums -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

theorem mod4_sq (a : ℕ) : a^2%4=a%2 := by
  have u := Int.natCast_modEq_iff.mp (cm a 4)
  have h : ∀ i : Fin 4, i.val^2%4=i.val%2 := by decide
  have q := h ⟨_,Nat.mod_lt a (by decide)⟩
  change (a%4)^2%4=a%4%2 at q
  rw [Nat.mod_mod_of_dvd a (show 2 ∣ 4 by decide)] at q
  exact (show a^2%4=(a%4)^2%4 from u.pow 2).trans q

theorem impossible (p : 0 < z) (y : n%4=3) (x : b^2+c^2=z^2*n) : False := by
  induction z using Nat.strong_induction_on generalizing b c with
  | h z ih =>
    have u := congrArg (fun t : ℕ ↦ t%4) x
    change (b^2+c^2)%4=(z^2*n)%4 at u
    rw [Nat.add_mod,Nat.mul_mod,mod4_sq,mod4_sq,mod4_sq,y] at u
    obtain ⟨i,r⟩ := (show 2 ∣ z by omega)
    obtain ⟨j,s⟩ := (show 2 ∣ b by omega)
    obtain ⟨l,q⟩ := (show 2 ∣ c by omega)
    apply ih i (by omega) (b:=j) (c:=l) (by omega)
    rw [r,s,q] at x
    nlinarith only [x]

theorem sum_two (A : All) (l : 10 ≤ b) (f : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) (y : w=i^2+j^2) : splits b c n := by
  have wp : 0 < w := Nat.pos_of_ne_zero (fun r ↦ Jade.no_five f (by rw [r];simp))
  have zp : 0 < z := Nat.pos_of_ne_zero (fun t ↦ by simp [t] at e;omega)
  exact split_forced A l f e u (fun t ↦ impossible zp t (y.symm.trans e))

end
end A366724.Haven
#print axioms A366724.Haven.mod4_sq
#print axioms A366724.Haven.impossible
#print axioms A366724.Haven.sum_two
end
