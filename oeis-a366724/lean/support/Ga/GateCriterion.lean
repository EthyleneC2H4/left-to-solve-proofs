import GateShape
namespace A366724.Bay
open Contact Secant

variable {a b c k p q i j : ℕ}

theorem mod_rule (l : Q b-Q a=24*(k:ℤ)) (r : Q c-Q b=24*(k:ℤ)) :
    5 ∣ k ∨ k%5=2 ∨ k%5=3 := by
  let f (i : ZMod 5) := (i-1)*(i^3+3*i^2-10*i+72)
  have small : ∀ x y z t : Fin 5, f y.val-f x.val=24*t.val → f z.val-f y.val=24*t.val →
      t.val=0 ∨ t.val=2 ∨ t.val=3 := by decide +kernel
  let idx (n : ℕ) : Fin 5 := ⟨n%5,Nat.mod_lt _ (by decide)⟩
  have d := small (idx a) (idx b) (idx c) (idx k)
  simp only [idx,ZMod.natCast_mod] at d
  have h (u v : ℕ) (z : Q u-Q v=24*(k:ℤ)) : f u-f v=24*(k:ZMod 5) := by
    have e := congrArg (Int.castRingHom (ZMod 5)) z
    unfold Q at e
    simp only [map_pow,map_mul,map_add,map_sub,map_one,map_ofNat,
      Int.coe_castRingHom,Int.cast_natCast] at e
    exact e
  rw [Nat.dvd_iff_mod_eq_zero]
  have a0 : f ((a%5:ℕ):ZMod 5) = f a := congrArg f (ZMod.natCast_mod a 5)
  have b0 : f ((b%5:ℕ):ZMod 5) = f b := congrArg f (ZMod.natCast_mod b 5)
  have c0 : f ((c%5:ℕ):ZMod 5) = f c := congrArg f (ZMod.natCast_mod c 5)
  exact d (by rw [a0,b0];exact h b a l) (by rw [b0,c0];exact h c b r)

theorem nonsquare (r : k%5=2 ∨ k%5=3) : ∀ y : ℕ, k ≠ y^2 := by
  intro y e
  rw [e,Nat.pow_mod] at r
  have t := (by decide : ∀ v : Fin 5, v.val^2%5 ≠ 2 ∧ v.val^2%5 ≠ 3)
    ⟨y%5,by omega⟩
  exact r.elim t.1 t.2

theorem outcomes (h : Reviewed) (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b-Q a=24*(k:ℤ)) (r : Q c-Q b=24*(k:ℤ))
    (hp : p.Prime) (hq : q.Prime) (w : k ∣ p^i*q^j) :
    b-a=2*(c-b) ∧ 50000 < p ∧ 50000 < q ∧ 50000 < c-b ∧ 9*(c-b) ≤ 2*a ∧
    57*(c-b)^4 < k ∧ (k%5=2 ∨ k%5=3) ∧ ∀ y : ℕ, k ≠ y^2 := by
  have g := mod_rule l r
  obtain ⟨d,m,rfl,rfl,e,rfl⟩ := recover ha ab bc l r
  obtain ⟨u,v,z,t,x,y⟩ := new_pair h e hp hq w
  have k5 : Nat.Prime 5 := by decide
  have ne : ¬5 ∣ total a m d := by
    intro f
    rcases k5.dvd_mul.mp (f.trans w) with a|a
    · have := (Nat.prime_dvd_prime_iff_eq k5 hp).mp (k5.dvd_of_dvd_pow a)
      omega
    have := (Nat.prime_dvd_prime_iff_eq k5 hq).mp (k5.dvd_of_dvd_pow a)
    omega
  rw [Nat.add_sub_cancel_left,Nat.add_sub_cancel_left]
  exact ⟨by omega,v,z,t,x,y,g.resolve_left ne,nonsquare (g.resolve_left ne)⟩

end A366724.Bay
#print axioms A366724.Bay.outcomes
