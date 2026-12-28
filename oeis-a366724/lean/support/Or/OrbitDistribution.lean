import OrbitUnits
import ScaleEntry

namespace A366724.Bay
open Contact Secant

def Exponents (m W p q : ℕ) : Prop :=
  ∃ k s : ℕ, 0 < k ∧ 0 < s ∧ W=p^(2*k)*q^s ∧
    (m=p^k ∨ m=2*p^k) ∧ Orbit.Valid k s ∧ s%2=1 ∧
    (m=p^k → ¬17 ∣ k ∧ ¬3 ∣ s)

variable {a b c m W d p q i j : ℕ}

theorem power_orientation (e : Hit a m m) (hp : p.Prime) (hq : q.Prime)
    (u : 50000 < p) (v : 50000 < q) (ns : ∀ t : ℕ, total a m m ≠ t^2)
    (r : A366724.Pair.Distribution a m m p q) : Exponents m (total a m m) p q := by
  obtain ⟨z,k,s,t,kp,sp,l,c,w,_⟩ := r.kind
  have y := Filters.beyond e
  have th : 6 ≤ (m:ℤ) := by omega
  have odd : s%2=1 := by
    by_contra u0
    have f : 2 ∣ s := by omega
    obtain ⟨b,rfl⟩ := f
    apply ns (p^k*q^b)
    rw [c,mul_pow,← pow_mul,← pow_mul,mul_comm k,mul_comm b]
  let x := 2*a+1-(m:ℤ)
  have j0 : (z:ℤ)^2*J x m=8*(q:ℤ)^s := by
    have k0 := congrArg (fun r : ℕ ↦ (r:ℤ)) w
    simp only [Nat.cast_mul,Nat.cast_pow,Int.natCast_natAbs,abs_of_pos (j_pos e),Nat.cast_ofNat] at k0
    unfold x
    rw [gap_value]
    linear_combination 2*k0
  have f : plane x m=0 := actual_plane e
  refine ⟨k,s,kp,sp,c,?_⟩
  rcases t with rfl|rfl
  · rw [mul_one] at l
    have a1 : (m:ℤ)=(p:ℤ)^k := by exact_mod_cast l
    have b1 : J x m=8*(q:ℤ)^s := by simpa using j0
    have g := Orbit.freedom (r:=1) (v:=8) (x:=x) (m:=m) (k:=k) (s:=s) hp hq u v
      (by simpa using a1) (by simpa using b1) (by decide) (by decide)
    have h := Orbit.pure f th g a1 b1
    exact ⟨Or.inl l,h.1,odd,fun _ ↦ h.2⟩
  rw [mul_comm] at l
  have a1 : (m:ℤ)=2*(p:ℤ)^k := by exact_mod_cast l
  have b1 : J x m=2*(q:ℤ)^s := by norm_num at j0;linarith only [j0]
  have g := Orbit.freedom (r:=2) (v:=2) (x:=x) (m:=m) (k:=k) (s:=s) hp hq u v
    (by simpa using a1) (by simpa using b1) (by decide) (by decide)
  exact ⟨Or.inr l,Orbit.scaled f th g (by unfold x;omega) a1 b1,odd,by omega⟩

theorem power_pair (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b-Q a=24*(W:ℤ)) (r : Q c-Q b=24*(W:ℤ))
    (hp : p.Prime) (hq : q.Prime) (w : W ∣ p^i*q^j) :
    Exponents (c-b) W p q ∨ Exponents (c-b) W q p := by
  obtain ⟨_,u,v,_,_,_,_,f⟩ := two_large ha ab bc l r hp hq w
  obtain ⟨d,m,rfl,rfl,e,rfl⟩ := recover ha ab bc l r
  have y := (new_pair examined e hp hq w).1
  subst d
  rw [Nat.add_sub_cancel_left]
  rcases A366724.Pair.detailed e hp hq w with t|t
  · exact Or.inl (power_orientation e hp hq u v f t)
  exact Or.inr (power_orientation e hq hp v u f t)

end A366724.Bay
#check @A366724.Bay.power_pair
#print axioms A366724.Bay.power_pair
