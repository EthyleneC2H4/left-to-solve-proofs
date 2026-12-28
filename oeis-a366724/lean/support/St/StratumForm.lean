import StratumSum

/-! Weighted and ordinary degrees of the residual surface. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

def D : V := C X
def scalar (a : ℚ) : V := C (C a)
def L : V := 1568*D^3 - 30*D*X - 43848*D
def K : V := 19041*D^2*X^2+784*X^3+43848*D^2*X-109734912*D*X-613872*X^2

variable {i j m n : ℕ} {q p : V}

@[simp] theorem lift_D (j : ℕ) : liftAt j D=X := by simp [D]
@[simp] theorem lift_scalar (j : ℕ) (a : ℚ) : liftAt j (scalar a)=C (C a) := by simp [scalar]
theorem layer_D (j : ℕ) : Layer (liftAt j D) 1 1 := by rw [lift_D];exact Layer.var
theorem layer_E (j : ℕ) : Layer (liftAt j X) j X := by rw [lift_X];exact Layer.monom _ _
theorem layer_scalar (j : ℕ) (a : ℚ) : Layer (liftAt j (scalar a)) 0 (C a) := by
  rw [lift_scalar];exact Layer.const _

theorem layer_X (j : ℕ) : Layer (X^j:V) j 1 :=
  by simpa using Layer.monom (1:U) j

theorem small_L : Layer (liftAt 1 L) 3 1568 := by
  simp only [L,map_sub,map_mul,map_ofNat,map_pow,lift_D,lift_X]
  have z := (layer_X 3).cmul 1568
  have a := (Layer.var (R:=U)).cmul 30
  have b := (Layer.var (R:=U)).cmul 43848
  have h := ((z.sub ((a.mul (Layer.monom X 1)).raise (show 1+1<3 by decide))).sub
    (b.raise (show 1<3 by decide)))
  simpa [map_ofNat] using h

theorem large_L : Layer (liftAt 2 L) 3 lin := by
  simp only [L,map_sub,map_mul,map_ofNat,map_pow,lift_D,lift_X]
  have z := (layer_X 3).cmul 1568
  have a := (Layer.var (R:=U)).cmul 30
  have b := (Layer.var (R:=U)).cmul 43848
  have h := ((z.sub (a.mul (Layer.monom X 2))).sub (b.raise (show 1<3 by decide)))
  simpa [map_ofNat,lin] using h

theorem top_K (j : ℕ) (h : j=1 ∨ j=2) :
    Layer (liftAt j K) (2+j+j) (if j=2 then con else 19041*X^2) := by
  simp only [K,map_add,map_sub,map_mul,map_ofNat,map_pow,lift_D,lift_X]
  have a := (layer_X 2).cmul 19041
  have b := Layer.monom (X:U) j
  have c := (layer_X 2).cmul 43848
  have d := Layer.var (R:=U) |>.cmul 109734912
  have e := b.sq.cmul 613872
  have f : Layer ((C X*X^j:V)^3) (j+j+j) (X^3) := by
    rw [pow_succ _ 2,pow_succ (X:U) 2]
    exact b.sq.mul b
  have k := f.cmul 784
  have s := (a.mul b.sq).reindex (by omega : 2+(j+j)=2+j+j)
  have u := (c.mul b).raise (by omega : 2+j < 2+j+j)
  have v := (d.mul b).raise (by omega : 1+j < 2+j+j)
  have w := e.raise (by omega : j+j < 2+j+j)
  rcases h with rfl|rfl
  · simpa [map_ofNat] using ((((s.add (k.raise (show 1+1+1 < 2+1+1 by decide))).add u).sub v).sub w)
  simpa [map_ofNat,con] using ((((s.add k).add u).sub v).sub w)

theorem large_K : Layer (liftAt 2 K) 6 con := top_K 2 (Or.inr rfl)
theorem small_K : Layer (liftAt 1 K) 4 (19041*X^2) := top_K 1 (Or.inl rfl)

end
end A366724.Horizon
#print axioms A366724.Horizon.large_K
#print axioms A366724.Horizon.small_K
