import TangentFields
namespace A366724.Fiber
variable {b c a x y t u v z : ℕ}

def residual (b c : ℕ) : ℤ :=
  (c:ℤ)^4+2*(c:ℤ)^3-13*(c:ℤ)^2+82*c-rhs b

def sqLeft (b c : ℕ) := ((b.gcd (c+1))^2).gcd (rawA b c)
def sqRight (b c : ℕ) := ((b.gcd (c+6))^2).gcd (rawB b c)
def crossing (b c : ℕ) := ((c+1)*(c+6)).gcd (partB b).natAbs

def score (b c : ℕ) :=
  let l := (sqLeft b c).lcm (sqRight b c)
  let r := (firstPart b c).lcm (lastPart b c)
  (l.lcm r).lcm (crossing b c)

theorem residual_id (b c : ℕ) :
    residual b c = ((c:ℤ)+1)*(c+6:ℤ)*((c:ℤ)^2-5*c+16)-(b:ℤ)*partB b := by
  unfold residual partB rhs
  ring

theorem cross_div (b c : ℕ) : crossing b c ∣ (residual b c).natAbs := by
  let d := crossing b c
  have r : d ∣ (partB b).natAbs := Nat.gcd_dvd_right _ _
  have l : d ∣ (c+1)*(c+6) := Nat.gcd_dvd_left _ _
  have q : (d:ℤ) ∣ partB b := Int.dvd_natAbs.mp (by exact_mod_cast r)
  have p : (d:ℤ) ∣ ((c:ℤ)+1)*(c+6:ℤ) := by exact_mod_cast l
  have f : (d:ℤ) ∣ residual b c := by
    rw [residual_id]
    exact dvd_sub (dvd_mul_of_dvd_left p _) (dvd_mul_of_dvd_right q _)
  simpa only [Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr f

theorem sqdiv {f m : ℕ} {A B L : ℤ}
    (e : L=(a:ℤ)^2*A+(b:ℤ)^2*B-(m:ℤ)) (fs : f=b.gcd a) :
    (f^2).gcd m ∣ L.natAbs := by
  let d := (f^2).gcd m
  have z : d ∣ f^2 := Nat.gcd_dvd_left _ _
  have r : (d:ℤ) ∣ (a:ℤ)^2 := by
    exact_mod_cast (z.trans (pow_dvd_pow_of_dvd (by rw [fs];exact Nat.gcd_dvd_right _ _) 2))
  have s : (d:ℤ) ∣ (b:ℤ)^2 := by
    exact_mod_cast (z.trans (pow_dvd_pow_of_dvd (by rw [fs];exact Nat.gcd_dvd_left _ _) 2))
  have m0 : (d:ℤ) ∣ (m:ℤ) := by exact_mod_cast (show d ∣ m from Nat.gcd_dvd_right _ _)
  have l : (d:ℤ) ∣ L := by
    rw [e]
    exact dvd_sub (dvd_add (dvd_mul_of_dvd_left r _) (dvd_mul_of_dvd_left s _)) m0
  simpa only [Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr l

theorem sqdivA (e : (rawA b c:ℤ)=164*(b:ℤ)-110*((c:ℤ)+1)) :
    sqLeft b c ∣ (residual b c).natAbs := by
  apply sqdiv (a:=c+1) (b:=b) (m:=rawA b c)
    (A:=((c:ℤ)+1)^2-2*((c:ℤ)+1)-13) (B:=-2*(b:ℤ)^2-4*b+26) _ rfl
  rw [e];unfold residual rhs;push_cast;ring

theorem sqdivB (b c : ℕ) : sqRight b c ∣ (residual b c).natAbs := by
  apply sqdiv (a:=c+6) (b:=b) (m:=rawB b c)
    (A:=((c:ℤ)+6)^2-22*((c:ℤ)+6)+167) (B:=-2*(b:ℤ)^2-4*b+26) _ rfl
  unfold residual rhs rawB;push_cast;ring

theorem first_mod (e : (rawA b c:ℤ)=164*(b:ℤ)-110*((c:ℤ)+1)) :
    firstPart b c ∣ 18301250*(residual b c).natAbs := by
  let d := firstPart b c
  let v := (c:ℤ)+1
  have x : (d:ℤ) ∣ rawA b c := by exact_mod_cast (show d ∣ rawA b c from Nat.gcd_dvd_left _ _)
  have y : (d:ℤ) ∣ quadA b :=
    Int.dvd_natAbs.mp (by exact_mod_cast (show d ∣ (quadA b).natAbs from Nat.gcd_dvd_right _ _))
  have t : (d:ℤ) ∣ 18301250*residual b c := by
    let Q := 166375*v^3+248050*v^2*b-332750*v^2+369820*v*(b:ℤ)^2-496100*v*b-
       2162875*v+551368*(b:ℤ)^3-739640*(b:ℤ)^2-3224650*b+18301250
    rw [show 18301250*residual b c = 4*(b:ℤ)^2*quadA b-rawA b c*Q by
      rw [e]; unfold residual rhs Q v quadA;ring]
    exact dvd_sub (dvd_mul_of_dvd_right y _) (dvd_mul_of_dvd_left x _)
  exact_mod_cast (show (d:ℤ) ∣ 18301250*((residual b c).natAbs:ℤ) from
    t.trans (mul_dvd_mul (dvd_refl _) Int.dvd_natAbs_self))

theorem last_mod (b c : ℕ) :
    lastPart b c ∣ 51250*(residual b c).natAbs := by
  let d := lastPart b c
  let v := (c:ℤ)+6
  have x : (d:ℤ) ∣ rawB b c := by exact_mod_cast (show d ∣ rawB b c from Nat.gcd_dvd_left _ _)
  have y : (d:ℤ) ∣ quadB b :=
    Int.dvd_natAbs.mp (by exact_mod_cast (show d ∣ (quadB b).natAbs from Nat.gcd_dvd_right _ _))
  have t : (d:ℤ) ∣ 51250*residual b c := by
    let Q := 125*v^3-50*v^2*b-2750*v^2+20*v*(b:ℤ)^2+1100*v*b+20875*v-
      8*(b:ℤ)^3-440*(b:ℤ)^2-8350*b-51250
    rw [show 51250*residual b c = (rawB b c:ℤ)*Q-164*(b:ℤ)^2*quadB b by
      unfold residual rhs rawB Q v quadB;push_cast;ring]
    exact dvd_sub (dvd_mul_of_dvd_left x _) (dvd_mul_of_dvd_right y _)
  exact_mod_cast (show (d:ℤ) ∣ 51250*((residual b c).natAbs:ℤ) from
    t.trans (mul_dvd_mul (dvd_refl _) Int.dvd_natAbs_self))

theorem score_div (e : (rawA b c:ℤ)=164*(b:ℤ)-110*((c:ℤ)+1)) :
    score b c ∣ 18301250*51250*(residual b c).natAbs := by
  have w : (residual b c).natAbs ∣ 18301250*51250*(residual b c).natAbs :=
    dvd_mul_left _ _
  have p : firstPart b c ∣ 18301250*51250*(residual b c).natAbs := by
    rw [mul_right_comm]
    exact dvd_mul_of_dvd_left (first_mod e) _
  have q : lastPart b c ∣ 18301250*51250*(residual b c).natAbs := by
    rw [mul_assoc]
    exact dvd_mul_of_dvd_right (last_mod b c) _
  exact Nat.lcm_dvd (Nat.lcm_dvd
    (Nat.lcm_dvd ((sqdivA e).trans w) ((sqdivB b c).trans w)) (Nat.lcm_dvd p q))
    ((cross_div b c).trans w)
end A366724.Fiber
#print axioms A366724.Fiber.score_div
