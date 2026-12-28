import BayBoxStep

namespace A366724.Bay.Binary
open Elm

def which (g : ℕ) := if g%16=0 then 4 else if g%8=0 then 3 else if g%4=0 then 2 else 0

theorem choose (g : ℕ) : 2^which g ∣ g ∧ which g ≤ 4 := by
  unfold which
  split_ifs <;> constructor <;> norm_num <;> omega

variable (P : Base)

theorem adjust {x y d : ℤ} (e : 256 ∣ x-y) (k : d ∣ 16) (v : 0 < d) :
    ((x/d:ℤ):Z)=((y/d:ℤ):Z) ∧ (d ∣ x ↔ d ∣ y) := by
  have h : d*16 ∣ x-y := (show d*16 ∣ 256 by
    rw [show (256:ℤ)=16*16 by decide]
    exact mul_dvd_mul_right k 16).trans e
  obtain ⟨a,b⟩ := h
  have z : x=y+d*(16*a) := by linear_combination b
  rw [z]
  constructor
  · rw [Int.add_mul_ediv_left _ _ v.ne',Int.cast_add,Int.cast_mul,Int.cast_ofNat,
      show (16:Z)=0 by decide,zero_mul,add_zero]
  exact dvd_add_left (dvd_mul_right _ _)

theorem small_projection :
    let n := which P.g
    let d := (2:ℤ)^n
    Shape n (((P.u-58*P.v)/d:ℤ):Z) (((16*P.v)/d:ℤ):Z) ∧ d ∣ P.u-58*P.v ∧ d ∣ 16*P.v := by
  have u (d : ℤ) := ZMod.val_intCast (n:=16) ((P.u-58*P.v)/d)
  have v (d : ℤ) := ZMod.val_intCast (n:=16) ((16*P.v)/d)
  dsimp only [which]
  split
  · next h =>
    have y : 16 ∣ P.g := Nat.dvd_of_mod_eq_zero h
    have q := P.high y
    have r := P.parity (dvd_trans (by decide : 2 ∣ 16) y)
    have a := u 16
    have b := v 16
    rw [show (2:ℤ)^4=16 by decide, Shape,if_pos rfl]
    omega
  next h =>
    have q : ¬(16:ℤ) ∣ P.u+214*P.v :=
      fun j ↦ h (Nat.mod_eq_zero_of_dvd (Int.dvd_gcd (by decide) (by simpa using j)))
    split
    · next z =>
      have w := (Int.ofNat_dvd.mpr (Nat.dvd_of_mod_eq_zero z)).trans P.right
      have r := P.parity (dvd_trans (by decide : 2 ∣ 8) (Nat.dvd_of_mod_eq_zero z))
      have a := u 8
      have b := v 8
      rw [show (2:ℤ)^3=8 by decide, Shape,if_neg (by decide : ¬(3:ℕ)=4),if_pos rfl]
      omega
    next j =>
      have w : ¬(8:ℤ) ∣ P.u+214*P.v :=
        fun r ↦ j (Nat.mod_eq_zero_of_dvd (Int.dvd_gcd (by decide) (by simpa using r)))
      split
      · next z =>
        have y := Nat.dvd_of_mod_eq_zero z
        have i := (Int.ofNat_dvd.mpr y).trans P.right
        have r := P.parity (dvd_trans (by decide : 2 ∣ 4) y)
        have a := u 4
        have b := v 4
        rw [show (2:ℤ)^2=4 by decide, Shape,if_neg (by decide : ¬(2:ℕ)=4),if_neg (by decide : ¬(2:ℕ)=3),if_pos rfl]
        omega
      next z =>
        have y : ¬2 ∣ P.g := fun x ↦ z (Nat.mod_eq_zero_of_dvd (P.low x))
        have r := P.odd y
        have a := u 1
        have b := v 1
        rw [show (2:ℤ)^0=1 by decide, Shape,if_neg (by decide : ¬(0:ℕ)=4),if_neg (by decide : ¬(0:ℕ)=3),if_neg (by decide : ¬(0:ℕ)=2)]
        omega

theorem projection :
    let n := which P.g
    let d := (2:ℤ)^n
    Shape n ((fst P.A/d:ℤ):Z) ((snd P.A/d:ℤ):Z) ∧ d ∣ fst P.A ∧ d ∣ snd P.A := by
  have k : (2:ℤ)^which P.g ∣ 16 := pow_dvd_pow _ (choose P.g).2
  have v : 0 < (2:ℤ)^which P.g := by positivity
  have a := adjust (x:=fst P.A) (y:=P.u-58*P.v) (by
    simp only [fst,Base.A,alpha,A];omega) k v
  have b := adjust (x:=snd P.A) (y:=16*P.v) (by
    simp only [snd,Base.A,alpha,B];omega) k v
  dsimp only
  rw [a.1,b.1,a.2,b.2]
  exact small_projection P

variable {P}

theorem part (n : ℕ) {x y : ℤ}
    (k : Square (4^n*(4^8*16)) (4^n*x) (4^n*y)) : Square (4^8*16) x y := by
  induction n with
  | zero => simpa using k
  | succ n ih =>
    rw [pow_succ',mul_assoc,mul_assoc,mul_assoc] at k
    exact ih k.descend

theorem shrink (n : ℕ) (hn : n ≤ 4) {x y a b : ℤ}
    (hx : 2^n ∣ x) (hy : 2^n ∣ y) (ha : 2^n ∣ a) (hb : 2^n ∣ b)
    (u : Square (2^32) (left x y a b) (right x y a b)) :
    Square (4^8*16) (left (x/2^n) (y/2^n) (a/2^n) (b/2^n))
        (right (x/2^n) (y/2^n) (a/2^n) (b/2^n)) := by
  obtain ⟨l,rfl⟩ := hx
  obtain ⟨r,rfl⟩ := hy
  obtain ⟨s,rfl⟩ := ha
  obtain ⟨t,rfl⟩ := hb
  have z : (2:ℤ)^n ≠ 0 := by positivity
  simp only [Int.mul_ediv_cancel_left _ z]
  apply part n
  have j : (4:ℤ)^n*(4^8*16) ∣ 2^32 := by
    interval_cases n <;> decide
  have t4 : (4:ℤ)^n=(2^n)^2 := by rw [← pow_mul,mul_comm n, pow_mul];norm_num
  have k := u.narrow j
  convert k using 1
  · rw [t4];unfold left;ring
  rw [t4];unfold right;ring

def ok (g : ℕ) (a : Elm ℤ) :=
  let n := which g
  probe n 8 (fst a/2^n) (snd a/2^n)

theorem follows {a : Elm ℤ} (h : Linked P a) (s : (P.g:ℤ) ∣ a.x-214*a.y) (t : (P.g:ℤ) ∣ a.z) :
    ok P.g a=true := by
  let n := which P.g
  have j := choose P.g
  obtain ⟨u,v,w⟩ := projection P
  have f : (2:ℤ)^n ∣ (P.g:ℤ) := by exact_mod_cast j.1
  have d : (2:ℤ)^n ∣ 16 := pow_dvd_pow 2 j.2
  have ha : (2:ℤ)^n ∣ fst a := by
    have e := f.trans s
    have y := dvd_mul_of_dvd_left (d.trans (show (16:ℤ) ∣ A+214 by decide)) a.y
    rw [show fst a=a.x-214*a.y+(A+214)*a.y by unfold fst;ring]
    exact dvd_add e y
  have hb : (2:ℤ)^n ∣ snd a :=
    dvd_add (f.trans t) (dvd_mul_of_dvd_left (d.trans (by decide : (16:ℤ) ∣ B)) _)
  exact probe_sound u (shrink n j.2 v w ha hb (image h.fst))

end A366724.Bay.Binary
#print axioms A366724.Bay.Binary.follows

