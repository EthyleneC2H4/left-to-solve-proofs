import ArkBits

/-! A square of the integral norm survives every tested residue. -/
namespace A366724.Ark
variable {p i m g u t r l : ℕ} {x b k : ℤ}

theorem read_mod (v : ℤ) (hp : 0 < p) :
    (reduce p v:ZMod p)=(v:ZMod p) := by
  unfold reduce
  rw [← Int.cast_natCast,Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega)),ZMod.intCast_mod]

theorem mod_lt (v : ℤ) (hp : 0 < p) : reduce p v < p := by
  unfold reduce
  have := Int.emod_lt_of_pos v (show 0 < (p:ℤ) by omega)
  omega

theorem form_cast (hp : 0 < p) (z : (t:ZMod p)=(b:ZMod p)*u)
    (v : (g:ZMod p)*u=1) (a : (l:ZMod p)=(x:ZMod p)) :
    (norm (54*b+g*x) b (g*k):ZMod p) =
      (g:ZMod p)^3*form p l t (reduce p k) := by
  have w : (b:ZMod p)=g*(t:ZMod p) := by rw [z,mul_left_comm,v,mul_one]
  have eq {j q : ℕ} : (↑((j+p-q%p)%p):ZMod p)=(j:ZMod p)-q := by
    rw [ZMod.natCast_mod,Nat.cast_sub (by have := Nat.mod_lt q hp;omega),Nat.cast_add,
      ZMod.natCast_self,add_zero,ZMod.natCast_mod]
  rw [form,eq]
  unfold norm plus minus
  push_cast
  rw [read_mod k hp,w,a]
  ring

theorem rel_mod (hp : 0 < p) (v : g*u%p=1)
    (sq : norm (54*b+g*x) b (g*k)=(r:ℤ)*r)
    (a : (l:ZMod p)=(x:ZMod p)) :
    g*form p l (reduce p b*u%p) (reduce p k)%p = (r*u)*(r*u)%p := by
  have y : (g:ZMod p)*u=1 := by
    rw [← Nat.cast_mul,← ZMod.natCast_mod (g*u) p,v,Nat.cast_one]
  have e := form_cast (p:=p) (g:=g) (u:=u) (x:=x) (b:=b) (k:=k)
    (t:=reduce p b*u%p) hp (by rw [ZMod.natCast_mod,Nat.cast_mul,read_mod b hp]) y a
  rw [sq] at e
  push_cast at e
  have j : ((g*form p l (reduce p b*u%p) (reduce p k):ℕ):ZMod p) =
      (((r*u)*(r*u):ℕ):ZMod p) := by
    push_cast
    rw [mul_mul_mul_comm, e]
    generalize (form p l (reduce p b*u%p) (reduce p k):ZMod p)=z
    calc
      _ = g*z*(((g:ZMod p)*u)^2) := by rw [y,one_pow,mul_one]
      _ = _ := by ring
  simpa only [ZMod.val_natCast] using congrArg ZMod.val j

end A366724.Ark
#print axioms A366724.Ark.rel_mod
