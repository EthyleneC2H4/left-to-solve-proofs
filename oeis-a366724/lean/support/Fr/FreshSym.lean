import FreshBundle
namespace A366724.Fresh
open Contact Moving Secant

def sums (a b c : ℕ) := (a+b+1)*(a+c+1)*(b+c+1)
def squares (a b c : ℕ) := (a+b+1)^2+(a+c+1)^2+(b+c+1)^2

theorem first_eq (a m d : ℕ) :
    (squares a (a+(m+d)) (a+(m+d)+m):ℤ)-29=2*jval a m d := by
  unfold squares jval J A B
  push_cast
  ring

theorem next_eq (a m d : ℕ) :
    (sums a (a+(m+d)) (a+(m+d)+m):ℤ)-96=(2*a+1)*jval a m d-kval a m d := by
  unfold sums jval kval J K A B C
  push_cast
  ring

variable {p a m d : ℕ}

theorem sym {z : ℕ} (h : z ∣ Z a m d) :
    squares a (a+(m+d)) (a+(m+d)+m) ≡ 29 [MOD z] ∧
    sums a (a+(m+d)) (a+(m+d)+m) ≡ 96 [MOD z] := by
  obtain ⟨u,v⟩ := cover a m d
  have e := (Int.ofNat_dvd.mpr h).trans u
  have f := (Int.ofNat_dvd.mpr h).trans v
  constructor
  · apply Nat.ModEq.symm
    rw [Nat.modEq_iff_dvd,Nat.cast_ofNat,first_eq]
    exact dvd_mul_of_dvd_right e _
  apply Nat.ModEq.symm
  rw [Nat.modEq_iff_dvd,Nat.cast_ofNat,next_eq]
  exact dvd_sub (dvd_mul_of_dvd_right e _) f

def Few (p : ℕ) :=
  ∀ x y z : Fin p, (x.val^2+y.val^2+z.val^2)%p=29%p → (x.val*y.val*z.val)%p=96%p →
    x.val=y.val ∨ y.val=z.val ∨ x.val=z.val

instance (p : ℕ) : Decidable (Few p) := by unfold Few;infer_instance

theorem seven : Few 7 := by decide +kernel
theorem seventeen : Few 17 := by decide +kernel
theorem twenty_three : Few 23 := by decide +kernel

theorem joins {x y z : ℕ} (u : Few p) (hp : 0 < p)
    (f : x^2+y^2+z^2 ≡ 29 [MOD p]) (g : x*y*z ≡ 96 [MOD p]) :
    x ≡ y [MOD p] ∨ y ≡ z [MOD p] ∨ x ≡ z [MOD p] := by
  have a : (x%p)^2+(y%p)^2+(z%p)^2 ≡ 29 [MOD p] :=
    ((((Nat.mod_modEq x p).pow 2).add ((Nat.mod_modEq y p).pow 2)).add
      ((Nat.mod_modEq z p).pow 2)).trans f
  have b : (x%p)*(y%p)*(z%p) ≡ 96 [MOD p] :=
    (((Nat.mod_modEq x p).mul (Nat.mod_modEq y p)).mul (Nat.mod_modEq z p)).trans g
  exact u ⟨_,Nat.mod_lt _ hp⟩ ⟨_,Nat.mod_lt _ hp⟩ ⟨_,Nat.mod_lt _ hp⟩ a b

end A366724.Fresh
#print axioms A366724.Fresh.sym
#print axioms A366724.Fresh.joins

