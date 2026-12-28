import GateBase
namespace A366724.Bay.Check.Split
variable (w : Split)

theorem when_three (v : w.r=1) (b : w.i=0) (z : w.p=3) (q : 50000 < w.q) :
    w.k%2=0 := by
  by_contra f
  have e : w.m%8=3 := by
    rw [w.first v,z,Nat.cast_ofNat,show w.k=2*(w.k/2)+1 by omega,pow_succ,pow_mul]
    have g : (3:ℤ)^2=9 := by decide
    rw [g]
    have k (j : ℕ) : (9:ℤ)^j%8=1 := by
      induction j with
      | zero => decide
      | succ j ih => rw [pow_succ];omega
    have m := k (w.k/2)
    omega
  have n := (four_residue w.rule.eq (w.rule.parity.mpr (.inl b))).1 e
  rw [w.quotient v] at n
  have k : 2 ∣ w.q^w.s := by
    rw [← Int.ofNat_dvd, Nat.cast_pow]
    exact Ark.strip_factor (show (8:ℤ) ≠ 0 by decide) n
  have l := Nat.prime_two.dvd_of_dvd_pow k
  have s := (Nat.prime_dvd_prime_iff_eq Nat.prime_two w.hq).mp l
  omega

theorem when_five (h : Reviewed) (v : w.r=2) (z : w.p=5) (q : 50000 < w.q) :
    w.k%1404 ≠ 0 := by
  intro a
  obtain ⟨j,t⟩ := Nat.dvd_of_mod_eq_zero a
  have common {l : ℕ} [NeZero l] (e : (5:ZMod l)^1404=1) : (l:ℤ) ∣ w.m-2 := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ l).mp
    rw [w.second v,z,t,pow_mul]
    rw [Int.cast_sub,Int.cast_mul,Int.cast_pow,Int.cast_pow,Int.cast_ofNat,Int.cast_natCast,Nat.cast_ofNat,
        e,one_pow,one_mul,sub_self]
  have g := gap_three h w.rule.eq (common (l:=53) (by decide +kernel))
    (common (l:=487) (by decide +kernel)) (common (l:=3) (by decide +kernel))
  exact w.qside 3 (by decide) (by decide) (by omega) g

end A366724.Bay.Check.Split
#print axioms A366724.Bay.Check.Split.when_three
#print axioms A366724.Bay.Check.Split.when_five
