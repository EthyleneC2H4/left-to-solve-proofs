import JuncoTable

/- JuncoSquare -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}

theorem vt (t : ℕ) : vAt t=(t:ℤ)-O := rfl
theorem uz (z : ℕ) : uAt z=(z:ℤ)-K := rfl

theorem cast_sample (hp : 0<p) (i t : ℕ) :
    (sample p i (t%p) : ZMod p)=
      (form (M*i:ℕ) (vAt t) : ZMod p) := by
  have h₁ (a b : ℕ) : (((a+p-b%p)%p:ℕ):ZMod p)=(a:ZMod p)-b := by
    rw [ZMod.natCast_mod,Nat.cast_sub (by have := Nat.mod_lt b hp;omega),
      Nat.cast_add,ZMod.natCast_self,add_zero,ZMod.natCast_mod]
  have h₂ : (((t%p+p-O%p:ℕ)):ZMod p)=(vAt t:ZMod p) := by
    rw [Nat.cast_sub (by have := Nat.mod_lt O hp;omega),
      Nat.cast_add,ZMod.natCast_self,add_zero,ZMod.natCast_mod,ZMod.natCast_mod]
    rw [vt,Int.cast_sub,Int.cast_natCast,Int.cast_natCast]
  rw [sample,evalRow,h₁]
  unfold form
  simp only [Nat.cast_mul,Nat.cast_add,h₂,Int.cast_mul,Int.cast_add,
    Int.cast_sub,Int.cast_natCast]
  push_cast
  ring

theorem cast_multiple (h : p ∣ m) (x : ℕ) : (↑(x%m):ZMod p) = (x:ZMod p) := by
  exact (ZMod.natCast_eq_natCast_iff' _ _ _).mpr (Nat.mod_mod_of_dvd x h)

theorem point (h : p ∣ m) (f : M*s%m=1) (w : (K*s+e)%m=0)
    (z j : ℕ) :
    (↑(M*(((z*s+e)%m+j)%p)):ZMod p)=(uAt (z+M*j):ZMod p) := by
  have u : (M:ZMod p)*s=1 := by
    rw [← Nat.cast_mul,← cast_multiple h,f,Nat.cast_one]
  have b : (K:ZMod p)*s+e=0 := by
    rw [← Nat.cast_mul,← Nat.cast_add,← cast_multiple h,w,Nat.cast_zero]
  rw [Nat.cast_mul,ZMod.natCast_mod,Nat.cast_add,cast_multiple h]
  rw [uz]
  push_cast
  linear_combination ((z:ZMod p)-K)*u+(M:ZMod p)*b

theorem square_mod {d : ℤ} (hp : 0<p) (h : p ∣ m) (f : M*s%m=1) (w : (K*s+e)%m=0)
    (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    sample p (((z*s+e)%m+j)%p) (t%p)=(Ark.reduce p d)*(Ark.reduce p d)%p := by
  have i := cast_sample hp (((z*s+e)%m+j)%p) t
  have x := point h f w z j
  have b := congrArg (Int.cast (R:=ZMod p)) l
  have r : (sample p (((z*s+e)%m+j)%p) (t%p):ZMod p)=
      ((Ark.reduce p d)*(Ark.reduce p d):ℕ) := by
    rw [Nat.cast_mul (Ark.reduce p d),Ark.read_mod d hp,i]
    unfold form at b ⊢
    simp only [Int.cast_mul,Int.cast_add,Int.cast_sub,Int.cast_natCast,Int.cast_pow,x] at b ⊢
    simpa only [sq] using b
  have g := (ZMod.natCast_eq_natCast_iff' _ _ _).mp r
  simpa only [sample,evalRow,Nat.mod_mod] using g

end
end A366724.Junco
#print axioms A366724.Junco.cast_sample
#print axioms A366724.Junco.cast_multiple
#print axioms A366724.Junco.point
#print axioms A366724.Junco.square_mod
end

/- JuncoKept -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}

theorem keep_bit {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2)
    (hp : 0 < p) (hm : 0 < m) (h : p ∣ m) (f : M*s%m=1) (w : (K*s+e)%m=0)
    (g : a=table p) :
    (tile p a t (n+m)).testBit ((z*s+e)%m+j)=true := by
  have y := Nat.mod_lt (z*s+e) hm
  exact tile_bit hp (by omega) g (square_mod hp h f w l)

theorem test_right (p n i : ℕ) : (Nat.shiftRight n p).testBit i=n.testBit (p+i) :=
  Nat.testBit_shiftRight n

theorem test_and (x y j : ℕ) :
    (Nat.land x y).testBit j=true ↔ x.testBit j=true ∧ y.testBit j=true := by
  change (x &&& y).testBit j=true ↔ _
  rw [Nat.testBit_and,Bool.and_eq_true]

theorem bit_last (h : j<n) : (bits n).testBit j=true := by
  rw [bits,Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow_sub_one,decide_eq_true h]

end
end A366724.Junco
#print axioms A366724.Junco.keep_bit
#print axioms A366724.Junco.test_right
#print axioms A366724.Junco.test_and
#print axioms A366724.Junco.bit_last
end
