import DawnRapid

namespace A366724.Dawn.Code
variable {p : ℕ} [NeZero p]

def cw (p : ℕ) (u : Vec) : Word p := fun i j ↦ (u i j:ZMod p)
def cd (p : ℕ) (w : Raw) : Data p := fun i ↦ cw p (w i)

theorem neg_cast (x : ℕ) : (minus p x : ZMod p) = -(x:ZMod p) := by
  rw [minus,Nat.cast_sub (Nat.mod_lt x (NeZero.pos p)).le,
    ZMod.natCast_self,ZMod.natCast_mod,zero_sub]

omit [NeZero p] in
theorem cast_tot (f : ℕ → ℕ) (n : ℕ) :
    (tot f n:ZMod p)=plus (fun j ↦ (f j:ZMod p)) n := by
  induction n <;> simp_all [tot,plus]

omit [NeZero p] in
theorem cast_product (u : Vec) (i j : ℕ) :
    (product u i j:ZMod p)=prod (cw p u) i j := by
  simp only [product,prod,cw,cast_tot,Nat.cast_mul]

omit [NeZero p] in
theorem cast_prev (u : Vec) (i j : ℕ) :
    (prev u i j:ZMod p)=lower (cw p u) i j := by
  by_cases e : j=0 <;> simp [e,prev,cw,lower]

theorem cast_init (u : Vec) (i j : ℕ) :
    (init p u i j:ZMod p)=start (cw p u) i j := by
  have g : cw p (product u)=prod (cw p u) := by
    funext a b
    exact cast_product u a b
  unfold init start
  simp only [Nat.cast_ite,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,
    Nat.cast_zero,cast_prev,neg_cast,g,sub_eq_add_neg]
  rfl

theorem cast_lift (u v : Vec) (n : ℕ) :
    cw p (lift p n u v)=rise n (cw p u) (cw p v) := by
  funext i j
  change (lift p n u v i j:ZMod p)=_
  rw [lift,ZMod.natCast_mod,Nat.cast_add,neg_cast,Nat.cast_mul,Nat.cast_mul,cast_prev]
  simp only [rise,cw,sub_eq_add_neg]

omit [NeZero p] in
theorem cast_mp (w : Raw) (n : ℕ) :
    (mp p w n:ZMod p)=multiplier (cd p w) n := by
  induction n with
  | zero => simp [mp,multiplier]
  | succ n ih =>
    rw [mp,ZMod.natCast_mod,Nat.cast_mul,ih,multiplier]
    rfl

theorem cast_fold (w : Raw) (u : Vec) (i j n : ℕ) :
    (fold p w u i j n:ZMod p)=horner (cd p w) (cw p u) i j n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [fold,ZMod.natCast_mod,Nat.cast_add,Nat.cast_mul,neg_cast,ih,Nat.cast_mul,Nat.cast_mul,
      cast_mp,horner,sub_eq_add_neg]
    rfl

theorem cast_compute (w : Raw) (n i j : ℕ) :
    (compute p w n i j:ZMod p)=expect (cd p w) n i j := by
  rcases n with _|_|n
  · simp [compute,expect,one]
  · exact cast_init (w 1) i j
  simp only [compute,expect,cast_fold,cast_lift]
  rfl

theorem cast_list (l : List ℕ) : cd p (elem l)=load p l := by
  funext i k j
  by_cases h : j ≤ i+k <;> simp [cd,cw,load,elem,h]

end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.cast_compute
