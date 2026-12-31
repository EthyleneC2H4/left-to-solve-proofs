import CloverCore

/- CloverWeight -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def form (d : ℤ) := Hinge.Q d*Hinge.G d

structure Weight (d k : ℤ) : Prop where
  divides : k^2 ∣ form d
  size : d^10 < (2048*k^2)^3
  prime : ∀ p : ℕ, p.Prime → (p:ℤ) ∣ k → ¬ram p d → (p:ℤ)*k^2 ∣ form d

theorem reduce (h : 480<d) (t : Deep d) : ∃ j : ℤ, Weight d j := by
  obtain ⟨k,⟨w,y⟩,l⟩ := t
  have dp : 0<d := by omega
  let g : ℤ := Int.gcd (4*d) k
  have gp : 0 < g := by
    unfold g
    exact_mod_cast Int.gcd_pos_of_ne_zero_left k (show 4*d≠0 by positivity)
  obtain ⟨i,j,a,e,f⟩ := Int.exists_gcd_one (Int.gcd_pos_of_ne_zero_left k
    (show 4*d≠0 by positivity))
  change 4*d=i*g at e
  change k=j*g at f
  have b : g ≤ 4*d := Int.le_of_dvd (by positivity) (Int.gcd_dvd_left _ _)
  have c := (Int.isCoprime_iff_gcd_eq_one.mpr a).symm
  have u : i^2*form d*g^2=total d := by
    rw [show i^2*form d*g^2=(i*g)^2*form d by ring,← e]
    unfold form total;ring
  refine ⟨j,?_,?_,?_⟩
  · apply c.pow_left.pow_right.dvd_of_dvd_mul_left (y:=i^2)
    apply (mul_dvd_mul_iff_right (pow_ne_zero 2 gp.ne')).mp
    rw [← mul_pow,← f,u]
    exact w
  · apply lt_of_mul_lt_mul_right _ (show 0≤d^6 by positivity)
    rw [f,mul_pow j] at l
    have r := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ gp.le b 2)
      (sq_nonneg j)
    linarith only [l,pow_le_pow_left₀ (by positivity) r 3]
  intro p q v s
  have m : (p:ℤ)*j^2 ∣ j^3 := by rw [show j^3=j*j^2 by ring];exact mul_dvd_mul_right v _
  apply (c.pow_left.of_isCoprime_of_dvd_left m).pow_right.dvd_of_dvd_mul_left (y:=i^2)
  apply (mul_dvd_mul_iff_right (pow_ne_zero 2 gp.ne')).mp
  rw [mul_assoc (p:ℤ),← mul_pow,← f,u]
  exact y p q (by rw [f];exact dvd_mul_of_dvd_left v _) s

end
end A366724.Clover
#print axioms A366724.Clover.reduce
end

/- CloverIsolated -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem no1071 {a : ℤ} (p : 0<a) (q : 0<u)
    (f : Fork.AP a u d 1) (h : 1000000 < 2*u+d) : d ≠ 1071 := by
  rintro rfl
  have e : 499000 ≤ u := by omega
  have l : 249000000000 ≤ Fork.M u 1071 := by
    unfold Fork.M
    nlinarith only [e]
  have t := Sable.equation f
  have y : 100*1071^2 ≤ Fork.M u 1071 := by omega
  have r := Sable.rise (by decide) y (Sable.small p q (by decide)) t
  have k := Sable.size (by decide) y r t
  have g := Sable.pos_index (by decide) y r t
  have b : (27:ℤ) ∣ Sable.index 1071 (Sable.shift a u 1071) := by
    refine ⟨2*u^2+1428*u-714*a-340221,?_⟩
    unfold Sable.index Sable.shift Fork.M Fork.Z
    ring
  have m : 27 ≤ Sable.index 1071 (Sable.shift a u 1071) := Int.le_of_dvd g b
  linarith only [k,mul_le_mul l m (by decide) (by omega)]

end
end A366724.Clover
#print axioms A366724.Clover.no1071
end

/- CloverSmall -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def LargeCube (d : ℤ) := ∃ p : ℕ, p.Prime ∧ 5≤p ∧ (p:ℤ)^3 ∣ form d

theorem two_table : ∀ x : ZMod 128, Hinge.Q x*Hinge.G x≠0 ∧
    (64*x=0 → 64*(Hinge.Q x*Hinge.G x)≠0) := by decide +kernel

theorem three_table : ∀ x : ZMod 81, Hinge.Q x*Hinge.G x≠0 ∧
    (27*(Hinge.Q x*Hinge.G x)=0 → 27*x=0) := by decide +kernel

theorem two_test (x : Weight d k) : ¬16 ∣ k ∧ (2∣k → d%2=1) := by
  have a : (↑(form d):ZMod 128)=Hinge.Q (d:ZMod 128)*Hinge.G (d:ZMod 128) := by
    unfold form Hinge.Q Hinge.G;push_cast;rfl
  have b := two_table d
  rw [← a] at b
  constructor
  · intro s
    apply b.1
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr
    exact dvd_trans (by decide : (↑(128:ℕ):ℤ) ∣ 16^2) ((pow_dvd_pow_of_dvd s 2).trans x.divides)
  intro s
  by_contra w
  have i : (2:ℤ)∣form d := (dvd_trans (by decide : (2:ℤ)∣2^2)
      (pow_dvd_pow_of_dvd s 2)).trans x.divides
  apply b.2
  · exact (by
      have g := (ZMod.intCast_zmod_eq_zero_iff_dvd (64*d) 128).mpr
        (by change (128:ℤ) ∣ 64*d;omega)
      push_cast at g;exact g)
  have g := (ZMod.intCast_zmod_eq_zero_iff_dvd (64*form d) 128).mpr
    (by change (128:ℤ) ∣ 64*form d;omega)
  push_cast at g
  exact g

theorem three_test (x : Weight d k) : ¬9∣k ∧ (3∣k → (3:ℤ)∣d) := by
  have a : (↑(form d):ZMod 81)=Hinge.Q (d:ZMod 81)*Hinge.G (d:ZMod 81) := by
    unfold form Hinge.Q Hinge.G;push_cast;rfl
  have b := three_table d
  rw [← a] at b
  constructor
  · intro s
    exact b.1 ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr ((pow_dvd_pow_of_dvd s 2).trans x.divides))
  intro s
  have i : (3:ℤ)∣form d := (dvd_trans (by decide : (3:ℤ)∣3^2)
    (pow_dvd_pow_of_dvd s 2)).trans x.divides
  have g := (ZMod.intCast_zmod_eq_zero_iff_dvd (27*form d) 81).mpr
    (by change (81:ℤ) ∣ 27*form d;omega)
  push_cast at g
  have h := (ZMod.intCast_zmod_eq_zero_iff_dvd (27*d) 81).mp (by push_cast;exact b.2 g)
  change (81:ℤ) ∣ 27*d at h
  omega

end
end A366724.Clover
#print axioms A366724.Clover.two_table
#print axioms A366724.Clover.three_table
#print axioms A366724.Clover.two_test
#print axioms A366724.Clover.three_test
end

/- CloverConstant -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem hit_constant {q : ℤ} (i : q∣d) (f : q∣form d) : q∣22707*224443 := by
  have a : q ∣ form d-22707*224443 := by
    have v : d ∣ Hinge.Q d-22707 := ⟨8*d^3-1044*d+20736,by unfold Hinge.Q;ring⟩
    have w : d ∣ Hinge.G d-224443 := ⟨d^5-87*d^3+2523*d,by unfold Hinge.G;ring⟩
    rw [show form d-22707*224443=(Hinge.Q d-22707)*Hinge.G d+
      22707*(Hinge.G d-224443) by unfold form;ring]
    exact i.trans (dvd_add (dvd_mul_of_dvd_left v _) (dvd_mul_of_dvd_right w _))
  exact (dvd_sub_right f).mp a

theorem not224443 (i : (224443:ℤ)∣d) : ¬(224443:ℤ)^2 ∣ form d := by
  intro t
  have a : (224443:ℤ)^2 ∣ form d-22707*224443 := by
    have v : d ∣ Hinge.Q d-22707 := ⟨8*d^3-1044*d+20736,by unfold Hinge.Q;ring⟩
    have w : d^2 ∣ Hinge.G d-224443 := ⟨d^4-87*d^2+2523,by unfold Hinge.G;ring⟩
    rw [show form d-22707*224443=Hinge.Q d*(Hinge.G d-224443)+
        (Hinge.Q d-22707)*224443 by unfold form;ring]
    exact dvd_add (dvd_mul_of_dvd_right ((pow_dvd_pow_of_dvd i 2).trans w) _)
      (by rw [sq];exact mul_dvd_mul (i.trans v) dvd_rfl)
  exact (by decide : ¬(224443:ℤ)^2∣22707*224443) ((dvd_sub_right t).mp a)

theorem divides_d (q : p.Prime) (z : 5≤p)
    (i : (p:ℤ)∣d) (f : (p:ℤ)^2∣form d) : p=29 := by
  have n : (p:ℤ) ∣ form d := dvd_trans (dvd_pow_self _ (by decide : (2:ℕ)≠0)) f
  have e : p ∣ 3^3*(29^2*224443) := by
    have y := hit_constant i n
    have h : p ∣ 22707*224443 := by exact_mod_cast y
    exact h
  rw [q.dvd_mul,q.dvd_mul] at e
  rcases e with b|b|b
  · have t := (Nat.prime_dvd_prime_iff_eq q (by decide)).mp (q.dvd_of_dvd_pow b)
    omega
  · exact (Nat.prime_dvd_prime_iff_eq q (by decide)).mp (q.dvd_of_dvd_pow b)
  have n := (Nat.prime_dvd_prime_iff_eq q (by norm_num)).mp b
  subst p
  exact (not224443 i f).elim

end
end A366724.Clover
#print axioms A366724.Clover.hit_constant
#print axioms A366724.Clover.not224443
#print axioms A366724.Clover.divides_d
end

/- CloverChoices -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem bad_prime (q : p.Prime) (h : 5≤p) (a : (p:ℤ) ∣ bad) :
    p=5 ∨ p=659 ∨ p=331553 := by
  have f : p ∣ 3^5*(5^2*(659*331553)) :=
    Int.natCast_dvd_natCast.mp (show (p:ℤ)∣↑(3^5*(5^2*(659*331553)):ℕ) from a)
  rw [q.dvd_mul,q.dvd_mul,q.dvd_mul] at f
  rcases f with b|b|b|b
  · have t := (Nat.prime_dvd_prime_iff_eq q (by decide)).mp (q.dvd_of_dvd_pow b)
    omega
  · exact .inl ((Nat.prime_dvd_prime_iff_eq q (by decide)).mp (q.dvd_of_dvd_pow b))
  · exact .inr (.inl ((Nat.prime_dvd_prime_iff_eq q (by norm_num)).mp b))
  exact .inr (.inr ((Nat.prime_dvd_prime_iff_eq q (by norm_num)).mp b))

theorem lin_res {x y : ℤ} (q : IsCoprime x 29) (c : x ∣ 29*y-72576)
    (e : x ∣ 29*d-72576) : x∣d-y := by
  apply q.dvd_of_dvd_mul_left
  rw [show 29*(d-y)=(29*d-72576)-(29*y-72576) by ring]
  exact dvd_sub e c

theorem choices (f : Weight d k) (x : ¬LargeCube d)
    (q : p.Prime) (h : 5≤p) (t : (p:ℤ)∣k) :
    (p=29 ∧ 29∣d) ∨ (p=5 ∧ 5∣d-4) ∨ (p=659 ∧ 659∣d-412) ∨ (p=331553 ∧ 331553∣d-219727) := by
  have a : ram p d := by
    by_contra w
    apply x
    refine ⟨p,q,h,dvd_trans ?_ (f.prime p q t w)⟩
    rw [show (p:ℤ)^3=p*(p:ℤ)^2 by ring]
    exact mul_dvd_mul_left _ (pow_dvd_pow_of_dvd t _)
  rcases a with e | ⟨b,z⟩
  · have b : Prime (p:ℤ) := Int.prime_iff_natAbs_prime.mpr (by rwa [Int.natAbs_natCast])
    have v : ¬(p:ℤ)∣6 := by
      intro g
      rcases b.dvd_mul.mp (show (p:ℤ)∣2*3 from g) with a|a <;>
        have y := Int.le_of_dvd (by decide) a <;> omega
    have j := (b.dvd_mul.mp e).resolve_left v
    have i := divides_d q h j ((pow_dvd_pow_of_dvd t 2).trans f.divides)
    subst p
    exact .inl ⟨rfl,j⟩
  rcases bad_prime q h b with rfl | rfl | rfl
  · exact .inr (.inl ⟨rfl,lin_res (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (by decide) z⟩)
  · exact .inr (.inr (.inl ⟨rfl,lin_res (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (by decide) z⟩))
  exact .inr (.inr (.inr ⟨rfl,lin_res (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) (by decide) z⟩))

end
end A366724.Clover
#print axioms A366724.Clover.bad_prime
#print axioms A366724.Clover.lin_res
#print axioms A366724.Clover.choices
end

/- CloverCap -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def cap (d : ℤ) : ℕ :=
  (if d%2=1 then 8 else 1)*
  (if (3:ℤ)∣d then 3 else 1)*
  (if (5:ℤ)∣d-4 then 5 else 1)*
  (if (29:ℤ)∣d then 29 else 1)*
  (if (659:ℤ)∣d-412 then 659 else 1)*
  (if (331553:ℤ)∣d-219727 then 331553 else 1)

theorem cap2 (s : d%2=1) : 8∣cap d := by
  unfold cap
  rw [if_pos s]
  apply dvd_mul_of_dvd_left
  apply dvd_mul_of_dvd_left
  apply dvd_mul_of_dvd_left
  apply dvd_mul_of_dvd_left
  apply dvd_mul_of_dvd_left
  exact dvd_rfl

theorem cap3 (s : (3:ℤ)∣d) : 3∣cap d := by
  unfold cap
  rw [if_pos s]
  apply dvd_mul_of_dvd_left
  apply dvd_mul_of_dvd_left
  apply dvd_mul_of_dvd_left
  apply dvd_mul_of_dvd_left
  exact dvd_mul_left _ _

theorem cap5 (s : (5:ℤ)∣d-4) : 5∣cap d := by
  unfold cap
  rw [if_pos s]
  apply dvd_mul_of_dvd_left
  apply dvd_mul_of_dvd_left
  apply dvd_mul_of_dvd_left
  exact dvd_mul_left _ _

theorem cap29 (s : (29:ℤ)∣d) : 29∣cap d := by
  unfold cap
  rw [if_pos s]
  apply dvd_mul_of_dvd_left
  apply dvd_mul_of_dvd_left
  exact dvd_mul_left _ _

theorem cap659 (s : (659:ℤ)∣d-412) : 659∣cap d := by
  unfold cap
  rw [if_pos s]
  apply dvd_mul_of_dvd_left
  exact dvd_mul_left _ _

theorem cap331553 (s : (331553:ℤ)∣d-219727) : 331553∣cap d := by
  unfold cap
  rw [if_pos s]
  exact dvd_mul_left _ _

theorem caps (f : Weight d k) (x : ¬LargeCube d) : k.natAbs ∣ cap d := by
  apply (Nat.dvd_iff_prime_pow_dvd_dvd _ _).mpr
  intro p n q z
  by_cases m : n=0
  · rw [m,pow_zero];exact one_dvd _
  have a : (p:ℤ) ∣ k := Int.natCast_dvd.mpr
    (by simpa using Nat.pow_dvd_of_le_of_pow_dvd (show 1 ≤ n by omega) z)
  by_cases e : p=2
  · subst p
    have r : (2:ℤ)∣k := a
    have l : n≤3 := by
      by_contra! t
      exact (two_test f).1 (Int.natCast_dvd.mpr (Nat.pow_dvd_of_le_of_pow_dvd t z))
    exact dvd_trans (pow_dvd_pow _ l) (cap2 ((two_test f).2 r))
  by_cases g : p=3
  · subst p
    have r : (3:ℤ)∣k := a
    have l : n≤1 := by
      by_contra! t
      exact (three_test f).1 (Int.natCast_dvd.mpr (Nat.pow_dvd_of_le_of_pow_dvd t z))
    rw [show n=1 by omega,pow_one]
    exact cap3 ((three_test f).2 r)
  have h : 5≤p := by
    by_contra! y
    interval_cases p <;> first | omega | revert q;decide
  have l : n=1 := by
    by_contra r
    have i : (p:ℤ)^2∣k := by
      rw [← Nat.cast_pow,Int.natCast_dvd]
      exact Nat.pow_dvd_of_le_of_pow_dvd (by omega) z
    have j := (pow_dvd_pow_of_dvd i 2).trans f.divides
    rw [← pow_mul] at j
    exact x ⟨p,q,h,(pow_dvd_pow (p:ℤ) (show 3≤2*2 by decide)).trans j⟩
  rw [l,pow_one]
  rcases choices f x q h a with ⟨rfl,i⟩|⟨rfl,i⟩|⟨rfl,i⟩|⟨rfl,i⟩
  · exact cap29 i
  · exact cap5 i
  · exact cap659 i
  exact cap331553 i

end
end A366724.Clover
#print axioms A366724.Clover.cap2
#print axioms A366724.Clover.cap331553
#print axioms A366724.Clover.caps
end

/- CloverMass -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def part (q a d : ℤ) := if q ∣ d-a then q else 1

def mass (d : ℤ) := part 3 0 d * part 5 4 d * part 29 0 d *
    part 659 412 d * part 331553 219727 d

def offset : ℤ := 57637061694

theorem part_dvd (q a d : ℤ) (e : q ∣ offset-a) :
    part q a d ∣ q ∧ part q a d ∣ d-offset := by
  unfold part
  split
  · rename_i h
    exact ⟨dvd_rfl,by rw [show d-offset=(d-a)-(offset-a) by ring];exact dvd_sub h e⟩
  simp

theorem merge {q a b x y : ℤ} (i : IsCoprime q a)
    (f : x ∣ q ∧ x ∣ d-b) (g : y ∣ a ∧ y ∣ d-b) :
    x*y ∣ q*a ∧ x*y ∣ d-b :=
  ⟨mul_dvd_mul f.1 g.1,((i.of_isCoprime_of_dvd_left f.1).of_isCoprime_of_dvd_right
    g.1).mul_dvd f.2 g.2⟩

theorem residue (d : ℤ) : mass d ∣ d-offset := by
  have u := part_dvd 3 0 d (by decide)
  have v := merge (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) u (part_dvd 5 4 d (by decide))
  have w := merge (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) v (part_dvd 29 0 d (by decide))
  have x := merge (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) w (part_dvd 659 412 d (by decide))
  exact (merge (Int.isCoprime_iff_gcd_eq_one.mpr (by decide)) x
    (part_dvd 331553 219727 d (by decide))).2

theorem part_pos (q a d : ℤ) (h : 0<q) : 0<part q a d := by
  unfold part;split <;> omega

theorem mass_pos (d : ℤ) : 0 < mass d := by
  unfold mass
  repeat' first | apply mul_pos | exact part_pos _ _ _ (by decide)

theorem cap_bound (d : ℤ) : 0<(cap d:ℤ) ∧ (cap d:ℤ) ≤ 8*mass d := by
  have e : (cap d:ℤ)=(if d%2=1 then 8 else 1)*mass d := by
    unfold cap mass part
    simp only [sub_zero,apply_ite (Nat.cast (R:=ℤ)),Nat.cast_mul,Nat.cast_ofNat,Nat.cast_one]
    ring
  rw [e]
  have f := mass_pos d
  split <;> constructor <;> linarith

end
end A366724.Clover
#print axioms A366724.Clover.part_dvd
#print axioms A366724.Clover.merge
#print axioms A366724.Clover.residue
#print axioms A366724.Clover.mass_pos
#print axioms A366724.Clover.cap_bound
end

/- CloverTable -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def room (d : ℤ) := d%4=2 ∨ d%32=7 ∨ d%32=15 ∨ d%32=17 ∨ d%32=25
instance (d : ℤ) : Decidable (room d) := by unfold room;infer_instance

def ceiling (k : ℤ) := (2048*(8*k)^2)^3
def floorAt (k : ℤ) := 481+(offset-481)%k

def table (k : ℤ) :=
  let a := floorAt k
  (room a → a≠1071 → ceiling k ≤ a^10) ∧
  (room (a+k) → a+k≠1071 → ceiling k ≤ (a+k)^10) ∧
    ceiling k ≤ (a+2*k)^10
instance (k : ℤ) : Decidable (table k) := by unfold table;infer_instance

set_option maxHeartbeats 1200000 in
theorem tabulated (d : ℤ) : table (mass d) := by
  unfold mass part
  split_ifs <;> decide +kernel

theorem comparison (x : 480<d) (y : room d) (z : d≠1071)
    (g : 0<k) (h : k ∣ d-offset) (t : table k) :
    ceiling k ≤ d^10 := by
  have w : (d-481)%k=(offset-481)%k := by
    rw [Int.emod_eq_emod_iff_emod_sub_eq_zero,sub_sub_sub_cancel_right]
    exact Int.emod_eq_zero_of_dvd h
  have a : d=floorAt k+k*((d-481)/k) := by
    unfold floorAt
    rw [← w,add_assoc,Int.emod_add_mul_ediv]
    omega
  have e := Int.ediv_nonneg (show 0≤d-481 by omega) g.le
  by_cases p : (d-481)/k=0
  · rw [p,mul_zero,add_zero] at a
    rw [a] at y z ⊢
    exact t.1 y z
  by_cases q : (d-481)/k=1
  · rw [q,mul_one] at a
    rw [a] at y z ⊢
    exact t.2.1 y z
  have v : floorAt k+2*k ≤ d := by
    linarith only [a,mul_le_mul_of_nonneg_left (show 2≤(d-481)/k by omega) g.le]
  have f : 0 ≤ floorAt k+2*k := by
    unfold floorAt
    have := Int.emod_nonneg (offset-481) g.ne'
    omega
  exact t.2.2.trans (pow_le_pow_left₀ f v 10)

theorem force_cube {a : ℤ} (x : 480<d) (y : allowed d a u) (z : d≠1071)
    (f : Weight d k) : LargeCube d := by
  by_contra s
  have l := caps f s
  have t : room d := by unfold allowed at y;unfold room;tauto
  have w := comparison x t z (mass_pos d) (residue d) (tabulated d)
  obtain ⟨g,h⟩ := cap_bound d
  have v : (k.natAbs:ℤ) ≤ 8*mass d :=
    (show (k.natAbs:ℤ) ≤ cap d by exact_mod_cast Nat.le_of_dvd (by exact_mod_cast g) l).trans h
  have i : k^2≤(8*mass d)^2 := by
    simpa only [Int.natAbs_sq] using pow_le_pow_left₀ (by positivity) v 2
  exact f.size.not_ge (le_trans (pow_le_pow_left₀ (by positivity)
    (mul_le_mul_of_nonneg_left i (by decide : (0:ℤ)≤2048)) 3) w)

end
end A366724.Clover
#print axioms A366724.Clover.tabulated
#print axioms A366724.Clover.comparison
#print axioms A366724.Clover.force_cube
end

/- CloverFinal -/
section
namespace A366724.Clover
open Finset Hinge Yarrow Nettle Sorrel
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

def Require (d : ℤ) := Twin d ∨ (LargeCube d ∧ ∃ k : ℤ, Weight d k)

theorem physical {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Require d := by
  obtain ⟨h,y⟩ := Nettle.general f i j (by decide) (by omega) e
  rw [one_mul] at h
  rw [one_mul,one_mul] at y
  by_cases t : Twin d
  · exact .inl t
  obtain ⟨_,w,_⟩ := y.resolve_left t
  obtain ⟨k,p⟩ := reduce h ((alternative h i e).resolve_left t)
  exact .inr ⟨force_cube h w (no1071 f i e l) p,k,p⟩

theorem all_ratios {a g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Require (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ (∃ p : ℕ, p.Prime ∧ 5≤p ∧ (p:ℤ)^3∣Hinge.Q d*Hinge.G d) := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  rcases physical f i j l t with p|⟨w,_⟩
  · exact .inl p.two
  exact .inr w

end
end A366724.Clover
#print axioms A366724.Clover.physical
#print axioms A366724.Clover.all_ratios
#print axioms A366724.Clover.integer_case
end


