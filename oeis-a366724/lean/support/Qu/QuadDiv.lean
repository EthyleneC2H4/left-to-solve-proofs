import QuadSieve
namespace A366724.Planes

abbrev P (n : ℕ) : ℤ := 13^n

variable {x y z : ℤ} {n : ℕ}

theorem vanished (x : ℤ) : (x:F)=0 ↔ (13:ℤ) ∣ x := by
  exact ZMod.intCast_zmod_eq_zero_iff_dvd _ _

theorem part (hn : 1 ≤ n) (w : P n ∣ x) : (x:F)=0 := by
  exact (vanished _).mpr ((dvd_pow_self _ (show 0 < n from hn).ne').trans w)

theorem cancel (k : (x:F)≠0) (h : P n ∣ x*y) : P n ∣ y := by
  have a : ¬13 ∣ x.natAbs := by
    intro t
    exact k ((vanished _).mpr (Int.natAbs_dvd_natAbs.mp (show (13:ℤ).natAbs ∣ x.natAbs from t)))
  have c := ((by decide : Nat.Prime 13).coprime_iff_not_dvd.mpr a).pow_left n
  apply Int.natAbs_dvd_natAbs.mp
  have t := Int.natAbs_dvd_natAbs.mpr h
  rw [Int.natAbs_mul,Int.natAbs_pow] at t
  rw [Int.natAbs_pow]
  exact c.dvd_of_dvd_mul_left t

theorem step_up (a : P n ∣ x) (b : (y:F)=0) : P (n+1) ∣ x*y := by
  unfold P
  rw [pow_succ]
  exact mul_dvd_mul a ((vanished _).mp b)

theorem difference (a : P n ∣ x) (b : P n ∣ x+y) : P n ∣ y :=
  (dvd_add_right a).mp b

theorem multiple {x y z : ℤ} (a : P n ∣ x) (b : P n ∣ y)
    (w : P n ∣ x+y+z) : P n ∣ z := difference (dvd_add a b) w

def support (i : Fin 5) : ℤ :=
  match i.val with
  | 0 => 0
  | 1 => 2
  | 2 => 6
  | 3 => 7
  | _ => 11

def factor (y : ℤ) : ℤ := 6*y^2-58

theorem nonsquare : ∀ i : Fin 5, ∀ j : Fin 13,
    (j.val:F)^2 + factor (support i) ≠ 0 := by decide +kernel

theorem avoid (i : Fin 5) (u : F) : u^2+(factor (support i):F) ≠ 0 := by
  have h := nonsquare i (idx u)
  rwa [idx_eq] at h

theorem units {x q : F} (xp : x ≠ 0) (i : Fin 5) :
    q^2 + x*(x*(factor (support i):F)) ≠ 0 := by
  intro k
  apply avoid i (q/x)
  field_simp
  linear_combination k

end A366724.Planes
#print axioms A366724.Planes.cancel
#print axioms A366724.Planes.units
