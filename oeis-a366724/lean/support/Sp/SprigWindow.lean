import SprigRound

namespace A366724.Sprig
variable {ι : Type} [Fintype ι] {w : ι → ℤ} {M : ℤ} {T : ℕ}

def blade (u v : ι → ℤ) (i j : ι) := u i*v j-u j*v i

structure Peak (v : ι → ℤ) (H : ℤ) : Prop where
  top : ∃ i, |v i|=H
  bound : ∀ i, |v i| ≤ H

theorem window (card : Fintype.card ι ≤ 5) (hw : Peak w M)
    (t : 0 < T) (m : (T:ℤ)^4 < M) :
    ∃ r : ℤ, 0 < |r| ∧ |r| < M ∧ ∃ v : ι → ℤ,
      ∀ i, T*|r*w i-M*v i| < M := by
  classical
  have m₀ : 0 < M := lt_of_le_of_lt (by positivity) m
  obtain ⟨j,hj⟩ := hw.top
  let I := {i : ι // i ≠ j}
  have s : Fintype.card I ≤ 4 := by
    have p : Fintype.card I < Fintype.card ι :=
      Fintype.card_subtype_lt (x:=j) (fun h ↦ h rfl)
    omega
  let f := fun x : Fin (T^4+1) ↦ fun i : I ↦ cell m₀ t (x.val*w i.val)
  have b : Fintype.card (I → Fin T) < Fintype.card (Fin (T^4+1)) := by
    rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_fin]
    exact Nat.lt_succ_of_le (Nat.pow_le_pow_right t s)
  obtain ⟨x,y,h,k⟩ := Fintype.exists_ne_map_eq_of_card_lt f b
  have yx : x.val ≠ y.val := fun e ↦ h (Fin.ext e)
  have l : ((T^4:ℕ):ℤ)<M := by exact_mod_cast m
  refine ⟨(x.val:ℤ)-y.val,abs_pos.mpr (by omega),by rw [abs_lt];omega,
    fun i ↦ x.val*w i/M-y.val*w i/M,?_⟩
  intro i
  rw [sub_mul]
  apply same_cell m₀ t
  by_cases p : i=j
  · subst i
    have d (a : ℤ) : (a*w j)%M=0 := by
      apply Int.emod_eq_zero_of_dvd
      have : M ∣ w j := hj ▸ (by simp)
      exact dvd_mul_of_dvd_right this a
    apply Fin.ext
    simp only [cell,d]
  exact congrFun k ⟨i,p⟩

theorem narrow (card : Fintype.card ι ≤ 5) (hw : Peak w M)
    (unit : ∃ i, |w i|=1) (t : 0 < T) (m : (T:ℤ)^4 < M) :
    ∃ v : ι → ℤ, (∃ i j, blade w v i j ≠ 0) ∧ ∀ i j, T * |blade w v i j| ≤ 2*M := by
  obtain ⟨r,rp,rb,v,fit⟩ := window card hw t m
  have m₀ : 0 < M := rp.trans rb
  refine ⟨v,?_,?_⟩
  · obtain ⟨i,e⟩ := hw.top
    obtain ⟨j,z⟩ := unit
    refine ⟨i,j,?_⟩
    intro eq
    have k : w i*v j=w j*v i := sub_eq_zero.mp eq
    have p := congrArg abs k
    rw [abs_mul,abs_mul,e,z,one_mul] at p
    have a := fit i
    have b := le_mul_of_one_le_left (abs_nonneg (r*w i-M*v i)) (by omega : (1:ℤ) ≤ T)
    have f : |r*w i-M*v i| < M := b.trans_lt a
    have u : M ∣ w i := e ▸ (by simp)
    have c := Int.eq_zero_of_abs_lt_dvd (dvd_sub (dvd_mul_of_dvd_right u r)
      (dvd_mul_right M (v i))) (by simpa only [abs_of_pos m₀] using f)
    have g := congrArg abs (sub_eq_zero.mp c)
    rw [abs_mul,abs_mul,e,abs_of_pos m₀,mul_comm |r|] at g
    have d := mul_left_cancel₀ m₀.ne' g
    have h : |v j| ≠ 0 := by intro z;rw [z,mul_zero] at p;omega
    have j₀ := abs_nonneg (v j)
    have y := le_mul_of_one_le_right m₀.le (by omega : 1 ≤ |v j|)
    omega
  intro i j
  let a := fun i ↦ r*w i-M*v i
  have b (i j : ι) : T*|a i*w j| ≤ M*M := by
    rw [abs_mul,← mul_assoc]
    exact mul_le_mul (fit i).le (hw.bound j) (abs_nonneg _) m₀.le
  apply le_of_mul_le_mul_left _ m₀
  have e : M*blade w v i j=a i*w j-a j*w i := by unfold blade a;ring
  rw [mul_left_comm,← abs_of_pos m₀,← abs_mul,e,abs_of_pos m₀]
  have h := mul_le_mul_of_nonneg_left (abs_sub (a i*w j) (a j*w i))
    (Int.natCast_nonneg T)
  linarith only [h,b i j,b j i]

end A366724.Sprig
#print axioms A366724.Sprig.narrow
