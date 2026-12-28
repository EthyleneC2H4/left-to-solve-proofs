import ValeNorm
namespace A366724.Vale.Elm

variable {R : Type} [CommRing R] [IsDomain R]

theorem zero_tr {a : Elm R} (z : a^2=0) : tr a=0 := by
  have u := Nm_square a
  have v := tr2_square a
  have w := tr_square a
  rw [z,show Nm (0:Elm R)=0 by simp [Nm,zero_def]] at u
  have e := eq_zero_of_pow_eq_zero u.symm
  rw [z,show tr (adj (0:Elm R))=0 by simp [tr,zero_def,adj],e,mul_zero,sub_zero] at v
  have i := eq_zero_of_pow_eq_zero v.symm
  rw [z,show tr (0:Elm R)=0 by simp [tr,zero_def],i,mul_zero,sub_zero] at w
  exact eq_zero_of_pow_eq_zero w.symm

theorem reduced (d : (12695226486203577987:R) ≠ 0)
    {a : Elm R} (z : a^2=0) : a=0 := by
  have u := zero_tr z
  have v := zero_tr (show (tau*a)^2=0 by rw [mul_pow,z,mul_zero])
  have w := zero_tr (show (omegaE*a)^2=0 by rw [mul_pow,z,mul_zero])
  simp only [tr,tau,omegaE,mul_def,prod] at u v w
  ext <;> rw [zero_def] <;> apply mul_left_cancel₀ d
  · linear_combination 4231742168979746325*u - 6911886996*v - 6159743343*w
  · linear_combination -6911886996*u + 6911886996*v + 6159743343*w
  linear_combination -6159743343*u + 6159743343*v - 20723922*w

end A366724.Vale.Elm
#print axioms A366724.Vale.Elm.reduced
