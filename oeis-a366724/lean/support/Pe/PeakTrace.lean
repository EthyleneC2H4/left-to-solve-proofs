import PeakNorm
namespace A366724.Peak.Elm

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

theorem reduced (d : (386519360350490320552:R) ≠ 0)
    {a : Elm R} (z : a^2=0) : a=0 := by
  have u := zero_tr z
  have v := zero_tr (show (tau*a)^2=0 by rw [mul_pow,z,mul_zero])
  have w := zero_tr (show (omegaE*a)^2=0 by rw [mul_pow,z,mul_zero])
  simp only [tr,tau,omegaE,mul_def,prod] at u v w
  ext <;> rw [zero_def] <;> apply mul_left_cancel₀ d
  · linear_combination 128839786793794721108*u - 19543173588*v - 11350669184*w
  · linear_combination -19543173588*u + 24577309690*v + 34052211074*w
  linear_combination -11350669184*u + 34052211074*v - 203522*w

end A366724.Peak.Elm
#print axioms A366724.Peak.Elm.reduced
