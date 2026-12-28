import GateSound

namespace A366724.Bay.Check
open A366724.Ark (reduce mod_lt read_mod)

def fe (p a b : ℕ) := (a^3+192+p-(47*a*b^2+144*b^3+29*a)%p)%p
def ge (p a b : ℕ) := (3*a^2+26*a*b+61*b^2+p-29%p)%p

variable {x m : ℤ} {p : ℕ}

theorem rem (h : plane x m=0) (hp : 0 < p) :
    fe p (reduce p x) (reduce p m)=0 ∧ ge p (reduce p x) (reduce p m)=reduce p (J x m) := by
  have y := castF (x:=x) (m:=m) hp
  rw [h,Int.cast_zero,ZMod.natCast_eq_zero_iff] at y
  have z := Nat.eq_zero_of_dvd_of_lt y (Nat.mod_lt _ hp)
  have u := castG (x:=x) (m:=m) hp
  rw [← u,← z,fe,F,ge,G]
  simp only [pow_succ,pow_zero,one_mul,mul_assoc,and_self]

theorem rem_mod (x : ℤ) (p : ℕ) (hp : 0 < p) : (reduce p x:ℤ)=x%p :=
  Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))

theorem cube_three (h : plane x m=0) (s : 3 ∣ m) : 3 ∣ x := by
  have y := (rem h (by decide : 0 < 3)).1
  rw [(reduce_zero 3 _ (by decide)).mpr s] at y
  have r : ∀ a : Fin 3, fe 3 a.val 0=0 → a.val=0 := by decide +kernel
  exact (reduce_zero 3 _ (by decide)).mp (r ⟨_,mod_lt x (by decide)⟩ y)

theorem prime2 (h : plane x m=0) (s : 3 ∣ x) {j : ℕ} (e : J x m=8*(2:ℤ)^j) :
    3 ∣ m := by
  have test : ∀ a b : Fin 15, ∀ u : Fin 4,
      fe 15 a.val b.val=0 → a.val%3=0 → ge 15 a.val b.val=8*2^u.val%15 → b.val%3=0 := by
    decide +kernel
  obtain ⟨l,r⟩ := rem h (by decide : 0 < 15)
  have y := rem_mod x 15 (by decide)
  have z := rem_mod m 15 (by decide)
  have t := test ⟨_,mod_lt x (by decide)⟩ ⟨_,mod_lt m (by decide)⟩ ⟨j%4,by omega⟩ l
    (by dsimp only;omega)
  have v : (2:ℕ)^(j%4) ≡ 2^j [MOD 15] := by
    have g : 2^j = 2^(j%4)*(2^4)^(j/4) := by rw [← pow_mul,← pow_add,Nat.mod_add_div]
    have a : (2:ℕ)^4 ≡ 1 [MOD 15] := by decide
    conv => rhs;rw [g]
    simpa only [one_pow,mul_one] using ((a.pow (j/4)).mul_left (2^(j%4))).symm
  have q : reduce 15 (J x m)=8*2^(j%4)%15 := by
    rw [e]
    have b := rem_mod (8*2^j) 15 (by decide)
    have k : reduce 15 (8*2^j)=(8*2^j)%15 := by exact_mod_cast b
    exact k.trans (v.mul_left _).symm
  have n := t (r.trans q)
  dsimp only at n
  omega

set_option maxHeartbeats 5000000 in
theorem test64 : ∀ a b : Fin 64, fe 64 a.val b.val=0 → a.val%4=0 →
    (b.val%8=3 → ge 64 a.val b.val%16=0) ∧
    (ge 64 a.val b.val=0 → b.val%16=5 ∨ b.val%16=11) := by decide +kernel

theorem four_residue (h : plane x m=0) (e : 4 ∣ x) :
    (m%8=3 → 16 ∣ J x m) ∧ (64 ∣ J x m → m%16=5 ∨ m%16=11) := by
  obtain ⟨v,u⟩ := rem h (by decide : 0 < 64)
  have a := rem_mod x 64 (by decide)
  have b := rem_mod m 64 (by decide)
  have c := rem_mod (J x m) 64 (by decide)
  have t := test64 ⟨_,mod_lt x (by decide)⟩ ⟨_,mod_lt m (by decide)⟩ v
    (by dsimp only;omega)
  dsimp only at t
  rw [u] at t
  omega

theorem both5 (h : plane x m=0) (e : m%5=2) : 5 ∣ J x m := by
  have t : ∀ a : Fin 5, fe 5 a.val 2=0 → ge 5 a.val 2=0 := by decide +kernel
  obtain ⟨v,u⟩ := rem h (by decide : 0 < 5)
  have b := rem_mod m 5 (by decide)
  have k : reduce 5 m=2 := by omega
  rw [k] at v u
  exact (reduce_zero 5 _ (by decide)).mp (u.symm.trans (t ⟨_,mod_lt x (by decide)⟩ v))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.prime2
#print axioms A366724.Bay.Check.four_residue
