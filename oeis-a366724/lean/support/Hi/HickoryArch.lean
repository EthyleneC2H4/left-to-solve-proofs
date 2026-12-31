import HickoryCore
import HackberryCore

/- HickoryPowers -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d x y z u v w m k b : ℤ} {p a n j : ℕ} {A B C D : Row}

open Dogwood

def FifteenPower (d : ℤ) := ∃ p : ℕ, p.Prime ∧ 5≤p ∧ (p:ℤ)^15∣Clover.form d

theorem rootQ (h : p.Prime) (t : (d:ZMod p)=(x:ZMod p)) (l : a≤7)
    (g : (p:ℤ)^7∣Hinge.Q x) (v : ¬(p:ℤ)∣secQ x x)
    (e : (p:ℤ)^a∣Hinge.Q d) : (p:ℤ)^a∣d-x := by
  have u : ¬(p:ℤ)∣secQ d x := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd] at v ⊢
    unfold secQ at v ⊢
    push_cast at v ⊢
    rwa [t]
  have : Fact p.Prime := ⟨h⟩
  apply (ip p).pow_dvd_of_dvd_mul_right a u
  rw [show (d-x)*secQ d x=Hinge.Q d-Hinge.Q x by unfold secQ Hinge.Q;ring]
  exact dvd_sub e ((pow_dvd_pow _ l).trans g)

theorem rootG (h : p.Prime) (t : (d:ZMod p)=(x:ZMod p)) (l : a≤7)
    (g : (p:ℤ)^7∣Hinge.G x) (v : ¬(p:ℤ)∣secG x x)
    (e : (p:ℤ)^a∣Hinge.G d) : (p:ℤ)^a∣d-x := by
  have u : ¬(p:ℤ)∣secG d x := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd] at v ⊢
    unfold secG at v ⊢
    push_cast at v ⊢
    rwa [t]
  have : Fact p.Prime := ⟨h⟩
  apply (ip p).pow_dvd_of_dvd_mul_right a u
  rw [show (d-x)*secG d x=Hinge.G d-Hinge.G x by unfold secG Hinge.G;ring]
  exact dvd_sub e ((pow_dvd_pow _ l).trans g)

theorem prepare (g : 480<d) (s : ¬FifteenPower d) (q : p.Prime) (h : 5≤p) :
    ∃ a : ℕ, a≤7 ∧ Covers d p a ∧
    (a=0 ∨ (ram p d ∧ (p:ℤ)∣Clover.form d ∧
      ((p:ℤ)^a∣Hinge.Q d ∨ (p:ℤ)^a∣Hinge.G d))) := by
  by_cases r : ram p d
  case neg => exact ⟨0,by decide,fun _ k _ ↦ (r k).elim,.inl rfl⟩
  have : Fact p.Prime := ⟨q⟩
  have nz : Hinge.Q d * Hinge.G d ≠ 0 := (Z_bound g).1.ne'
  obtain ⟨m,y⟩ := mul_ne_zero_iff.mp nz
  have u := Dogwood.eval p m
  have v := Dogwood.eval p y
  generalize (Hinge.Q d).natAbs.factorization p=i at u
  generalize (Hinge.G d).natAbs.factorization p=j at v
  have t := u.mul v
  have b : i+j≤14 := by
    by_contra! a
    exact s ⟨p,q,h,t.weaken (by omega)⟩
  let a := min 7 (max i j)
  refine ⟨a,min_le_left _ _,?_,?_⟩
  · intro n _ z
    have k := t.le z
    unfold a
    omega
  by_cases l : a=0
  · exact .inl l
  refine .inr ⟨r,?_,?_⟩
  · simpa only [Clover.form,pow_one] using t.weaken (show 1 ≤ i+j by unfold a at l;omega)
  rcases le_total i j with x|x
  · exact .inr (v.weaken (by unfold a;omega))
  exact .inl (u.weaken (by unfold a;omega))

end
end A366724.Hickory
#print axioms A366724.Hickory.rootQ
#print axioms A366724.Hickory.rootG
#print axioms A366724.Hickory.prepare
end

/- HickoryPart -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open Dogwood
variable {d x y z u v w m k b : ℤ} {p a n j : ℕ} {A B C D : Row}

structure Part (d : ℤ) (p : ℕ) (s : Row) : Prop where
  pos : 0<s.1
  power : s.1 ∣ (p:ℤ)^7
  maximal : ∀ n : ℕ, ram p d → (p:ℤ)^n∣Clover.form d → (p:ℤ)^n∣s.1^2
  diff : s.1∣d-s.2

theorem assign {T : List Row} (h : p.Prime) (l : a≤7) (t : Covers d p a)
    (z : (p:ℤ)^a∣d-x) (e : ∀ i : Fin 8, row p x i.val ∈ T) :
    ∃ s∈T, Part d p s := by
  have : 0 < (p:ℤ) := by exact_mod_cast h.pos
  refine ⟨row p x a,e ⟨a,by omega⟩,?_,pow_dvd_pow _ l,?_,?_⟩
  · change 0<(p:ℤ)^a;positivity
  · intro n r k
    change (p:ℤ)^n ∣ ((p:ℤ)^a)^2
    rw [← pow_mul,mul_comm a]
    exact pow_dvd_pow _ (t n r k)
  change (p:ℤ)^a∣d-x%(p:ℤ)^a
  rw [Int.emod_def,sub_sub_eq_add_sub,add_sub_right_comm]
  exact dvd_add z (dvd_mul_right _ _)

theorem pick5 (g : 480<d) (s : ¬FifteenPower d) : ∃ i∈Hackberry.tab5, Part d 5 i := by
  have h : Nat.Prime 5 := by norm_num
  obtain ⟨a,l,t,e⟩ := prepare g s h (by decide)
  by_cases b : a=0
  · exact assign (x:=35394) h l t (by rw [b,pow_zero];exact one_dvd _) (by decide +kernel)
  obtain ⟨r,u,z⟩ := e.resolve_left b
  have v : 5∣d-4 := by
    rcases Dogwood.options r h (by decide) u with ⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩ <;>
      first | exact absurd j (by decide) | exact f
  rcases z with c|c
  · have e := base_diff (p:=5) (x:=35394) (r:=4) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
    exact assign h l t (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  have e := base_diff (p:=5) (x:=21319) (r:=4) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
  exact assign h l t (rootG h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)

theorem pick29 (g : 480<d) (s : ¬FifteenPower d) : ∃ i∈Hackberry.tab29, Part d 29 i := by
  have h : Nat.Prime 29 := by norm_num
  obtain ⟨a,l,t,e⟩ := prepare g s h (by decide)
  by_cases b : a=0
  · exact assign (x:=9534612953) h l t (by rw [b,pow_zero];exact one_dvd _) (by decide +kernel)
  obtain ⟨r,u,z⟩ := e.resolve_left b
  have v : 29∣d := by
    rcases Dogwood.options r h (by decide) u with ⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩ <;>
      first | exact absurd j (by decide) | exact f
  rcases z with c|c
  · have e := base_diff (p:=29) (x:=9534612953) (r:=0) (d:=d) (by simpa only [Nat.cast_ofNat,sub_zero] using v) (by decide)
    exact assign h l t (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  exact (noG29 v (Nat.pos_of_ne_zero b) c).elim

theorem pick659 (g : 480<d) (s : ¬FifteenPower d) : ∃ i∈Hackberry.tab659, Part d 659 i := by
  have h : Nat.Prime 659 := by norm_num
  obtain ⟨a,l,t,e⟩ := prepare g s h (by decide)
  by_cases b : a=0
  · exact assign (x:=27124495679484961437) h l t (by rw [b,pow_zero];exact one_dvd _) (by decide +kernel)
  obtain ⟨r,u,z⟩ := e.resolve_left b
  have v : 659∣d-412 := by
    rcases Dogwood.options r h (by decide) u with ⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩ <;>
      first | exact absurd j (by decide) | exact f
  rcases z with c|c
  · have e := base_diff (p:=659) (x:=27124495679484961437) (r:=412) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
    exact assign h l t (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  have e := base_diff (p:=659) (x:=53702668280887723742) (r:=412) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
  exact assign h l t (rootG h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)

theorem pick331553 (g : 480<d) (s : ¬FifteenPower d) : ∃ i∈Hackberry.tab331553, Part d 331553 i := by
  have h : Nat.Prime 331553 := by norm_num
  obtain ⟨a,l,t,e⟩ := prepare g s h (by decide)
  by_cases b : a=0
  · exact assign (x:=401979448944958935956707968629123516840) h l t (by rw [b,pow_zero];exact one_dvd _) (by decide +kernel)
  obtain ⟨r,u,z⟩ := e.resolve_left b
  have v : 331553∣d-219727 := by
    rcases Dogwood.options r h (by decide) u with ⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩|⟨j,f⟩ <;>
      first | exact absurd j (by decide) | exact f
  rcases z with c|c
  · have e := base_diff (p:=331553) (x:=401979448944958935956707968629123516840) (r:=219727) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
    exact assign h l t (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  have e := base_diff (p:=331553) (x:=140043644369342371244558542327459744309) (r:=219727) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
  exact assign h l t (rootG h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)

end
end A366724.Hickory
#print axioms A366724.Hickory.assign
#print axioms A366724.Hickory.pick5
#print axioms A366724.Hickory.pick29
#print axioms A366724.Hickory.pick659
#print axioms A366724.Hickory.pick331553
end

/- HickoryCapture -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d x y z u v w m k b : ℤ} {p a n j : ℕ} {A B C D : Row}
open Dogwood

theorem captures (s : d%4=2) (f : Part d 5 A) (b₀ : Part d 29 B)
    (h : Part d 659 C) (e : Part d 331553 D) :
    Dogwood.Captures d (contribution d (extra d) (mix A B C D)) := by
  intro p n q r k
  apply Int.dvd_coe_gcd k
  by_cases c : n=0
  · rw [c,pow_zero];exact one_dvd _
  have t := (dvd_pow_self (p:ℤ) c).trans k
  by_cases j : p=2
  · subst p;exact (odd_product s t).elim
  by_cases l : p=3
  · subst p
    have w : n≤3 := by
      by_contra! y
      exact three_small ((pow_dvd_pow (3:ℤ) (show 4≤n by omega)).trans k)
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (pow_dvd_pow 3 w) _) _
  have m : 5≤p := by
    by_contra! a
    interval_cases p <;> first | omega | revert q;decide
  unfold mix
  rw [mul_pow,mul_pow,mul_pow]
  rcases Dogwood.options r q m t with ⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,y₀⟩
  · exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left
      (dvd_mul_of_dvd_right (b₀.maximal n r k) _) _) _) _
  · exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left
      (dvd_mul_of_dvd_left (f.maximal n r k) _) _) _) _
  · exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_left
      (dvd_mul_of_dvd_right (h.maximal n r k) _) _) _
  · exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_right (e.maximal n r k) _) _
  have v : n≤1 := by
    by_contra! y
    exact not224443 y₀ ((pow_dvd_pow _ y).trans k)
  rw [extra,if_pos y₀]
  exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (pow_dvd_pow 224443 v) _) _

theorem covered (a : d%4=2) (s : ¬FifteenPower d) (f : Part d 5 A) (b₀ : Part d 29 B)
    (h : Part d 659 C) (e : Part d 331553 D) :
    Includes d (contribution d (extra d) (mix A B C D)) := by
  intro p n t r k
  rcases r with m|m
  · exact captures a f b₀ h e p n t m k
  by_cases v : 5≤p
  · exact (s ⟨p,t,v,m⟩).elim
  by_cases j : p=2
  · subst p
    exact (odd_product a ((dvd_pow_self (2:ℤ) (by decide : (15:ℕ)≠0)).trans m)).elim
  by_cases i : p=3
  · subst p
    exact (three_small ((pow_dvd_pow (3:ℤ) (show 4≤15 by decide)).trans m)).elim
  exfalso
  have y : p≤4 := by omega
  interval_cases p <;> first | omega | revert t;decide

end
end A366724.Hickory
#print axioms A366724.Hickory.captures
#print axioms A366724.Hickory.covered
end

/- HickoryCRT -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d x y z u v w m k b : ℤ} {p a n j : ℕ} {A B C D : Row}
open Dogwood

theorem align {a l c f j : ℤ} (t : Part d p A)
    (r : (p:ℤ)^7∣j) (i : (p:ℤ)^7∣a-1) (h : (p:ℤ)^7∣l)
    (g : (p:ℤ)^7∣c) (q : (p:ℤ)^7∣f) :
    A.1∣d-(j+a*A.2+l*u+c*v+f*w) := by
  rw [show d-(j+a*A.2+l*u+c*v+f*w)=d-A.2-j-(a-1)*A.2-l*u-c*v-f*w by ring]
  exact dvd_sub (dvd_sub (dvd_sub (dvd_sub (dvd_sub t.diff (t.power.trans r))
    (dvd_mul_of_dvd_left (t.power.trans i) _)) (dvd_mul_of_dvd_left (t.power.trans h) _))
    (dvd_mul_of_dvd_left (t.power.trans g) _)) (dvd_mul_of_dvd_left (t.power.trans q) _)

theorem converge (hA : Part d 5 A) (hB : Part d 29 B)
    (hC : Part d 659 C) (hD : Part d 331553 D)
    (a : A.1∣z) (b : B.1∣z) (c : C.1∣z) (e : D.1∣z) : mix A B C D∣z := by
  have ab := combine hA.power hB.power (by decide +kernel) a b
  have f := mul_dvd_mul hA.power hB.power
  have abc := combine f hC.power (by decide +kernel) ab c
  exact combine (mul_dvd_mul f hC.power) hD.power (by decide +kernel) abc e

theorem residue (hA : Part d 5 A) (hB : Part d 29 B)
    (hC : Part d 659 C) (hD : Part d 331553 D) :
    mix A B C D∣d-Hackberry.center A B C D := by
  apply converge hA hB hC hD
  · rw [show Hackberry.center A B C D=129426504259418518684756154469464649351523247418747057729779209523781043773281250+78048530798972483229135768951877357571186729374617745712196583924279968438359376*A.2+8473802350156850516464335816226763424647246062541075492426962653940119631875000*B.2+189722039302961609056871888980678448453942095984833931557804288626910903428437500*C.2+175095182478333662375443397487134089118400784227516691394820970462908480511875000*D.2 by unfold Hackberry.center;ring]
    apply align hA <;> decide +kernel
  · rw [show Hackberry.center A B C D=129426504259418518684756154469464649351523247418747057729779209523781043773281250+8473802350156850516464335816226763424647246062541075492426962653940119631875000*B.2+78048530798972483229135768951877357571186729374617745712196583924279968438359376*A.2+189722039302961609056871888980678448453942095984833931557804288626910903428437500*C.2+175095182478333662375443397487134089118400784227516691394820970462908480511875000*D.2 by unfold Hackberry.center;ring]
    apply align hB <;> decide +kernel
  · rw [show Hackberry.center A B C D=129426504259418518684756154469464649351523247418747057729779209523781043773281250+189722039302961609056871888980678448453942095984833931557804288626910903428437500*C.2+78048530798972483229135768951877357571186729374617745712196583924279968438359376*A.2+8473802350156850516464335816226763424647246062541075492426962653940119631875000*B.2+175095182478333662375443397487134089118400784227516691394820970462908480511875000*D.2 by unfold Hackberry.center;ring]
    apply align hC <;> decide +kernel
  · rw [show Hackberry.center A B C D=129426504259418518684756154469464649351523247418747057729779209523781043773281250+175095182478333662375443397487134089118400784227516691394820970462908480511875000*D.2+78048530798972483229135768951877357571186729374617745712196583924279968438359376*A.2+8473802350156850516464335816226763424647246062541075492426962653940119631875000*B.2+189722039302961609056871888980678448453942095984833931557804288626910903428437500*C.2 by unfold Hackberry.center;ring]
    apply align hD <;> decide +kernel

theorem shift_center {a l c f j : ℤ} (h : b∣d-j) (r : b∣a) (s : b∣l) (t : b∣c) (e : b∣f) :
    b∣d-(j+a*A.2+l*B.2+c*C.2+f*D.2) := by
  rw [show d-(j+a*A.2+l*B.2+c*C.2+f*D.2)=d-j-a*A.2-l*B.2-c*C.2-f*D.2 by ring]
  exact dvd_sub (dvd_sub (dvd_sub (dvd_sub h (dvd_mul_of_dvd_left r _))
    (dvd_mul_of_dvd_left s _)) (dvd_mul_of_dvd_left t _)) (dvd_mul_of_dvd_left e _)

theorem full_residue (a : d%4=2) (c : 9∣d) (hA : Part d 5 A) (hB : Part d 29 B)
    (hC : Part d 659 C) (hD : Part d 331553 D) :
    36*extra d*mix A B C D ∣ d-Hackberry.center A B C D := by
  have eq : 36∣d-Hackberry.center A B C D := by
    unfold Hackberry.center
    apply shift_center (A:=A) (B:=B) (C:=C) (D:=D)
    · omega
    all_goals decide +kernel
  have ex : extra d∣d-Hackberry.center A B C D := by
    unfold extra
    split_ifs with q
    · unfold Hackberry.center
      apply shift_center (A:=A) (B:=B) (C:=C) (D:=D)
      · exact dvd_sub q (by decide)
      all_goals decide +kernel
    exact one_dvd _
  have z : extra d∣224443 := by unfold extra;split <;> simp
  have y := combine (dvd_refl (36:ℤ)) z (by decide) eq ex
  exact combine (mul_dvd_mul (dvd_refl (36:ℤ)) z)
    (mul_dvd_mul (mul_dvd_mul (mul_dvd_mul hA.power hB.power) hC.power) hD.power)
    (by decide +kernel) y (residue hA hB hC hD)

end
end A366724.Hickory
#print axioms A366724.Hickory.align
#print axioms A366724.Hickory.converge
#print axioms A366724.Hickory.residue
#print axioms A366724.Hickory.shift_center
#print axioms A366724.Hickory.full_residue
end

/- HickoryIndex -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d x y z u v w m k b : ℤ} {p a n j : ℕ} {A B C D : Row}
open Dogwood

theorem avoid (h : Certificate d x y z) : struck d=false := by
  by_contra! v
  have e : screen d y=0 := by
    unfold screen
    rw [h.three]
    linear_combination (Dogwood.B d y)^2*h.fixed
  obtain ⟨c,t,k⟩ := List.any_eq_true.mp (Bool.eq_true_of_not_eq_false v)
  have f := List.all_eq_true.mp pass_all c t
  rw [pass,Bool.and_eq_true,decide_eq_true_eq] at f
  have q := List.all_eq_true.mp f.2 _ (List.contains_iff_mem.mp k)
  have g := List.all_eq_true.mp q _ (List.mem_range.mpr (Myrtle.Curve.word_lt c.1 f.1 y))
  rw [Bool.not_eq_true',decide_eq_false_iff_not] at g
  apply g
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd,cast_screen f.1,e,Int.cast_zero]

theorem index_bound (g : 480<d) (p : 0 < m) (r : (v=1 ∧ n=19) ∨ (v=224443 ∧ n=1))
    (y : 36*v*m∣d-z) (x : d^2≤16384*contribution d v m) :
    ∃ i : ℕ, i<n ∧ d=value v m z i := by
  rcases r with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact within g p (by decide) y x
  obtain ⟨i,_,e⟩ := within g p (by decide) y x
  refine ⟨i,?_,e⟩
  by_contra! h
  have t : 481 ≤ initial (36*224443*m) z :=
    le_add_of_nonneg_right (Int.emod_nonneg _ (by positivity))
  have l : contribution d 224443 m ≤ 27*224443*m^2 :=
    Int.le_of_dvd (by positivity) (Int.gcd_dvd_right _ _)
  have b : 36*224443*m≤d := by
    unfold value at e
    linarith only [t,e,mul_le_mul_of_nonneg_left (show (1:ℤ) ≤ i by omega)
      (show 0≤36*224443*m by positivity)]
  linarith only [x,l,pow_le_pow_left₀ (by positivity) b 2,show 0 < m^2 by positivity]

theorem page_fails (g : 480<d) (p : 0 < mix A B C D) (r : (v=1 ∧ n=19) ∨ (v=224443 ∧ n=1))
    (y : 36*v*mix A B C D∣d-Hackberry.center A B C D)
    (x : d^2≤16384*contribution d v (mix A B C D))
    (e : struck d=false) (f : Hackberry.page A B C D v n=true) : False := by
  have l₀ : 0<v := by omega
  obtain ⟨i,h,t⟩ := index_bound g p r y x
  have u : Dogwood.check v (mix A B C D) (Hackberry.center A B C D) i=true :=
    List.all_eq_true.mp f i (List.mem_range.mpr h)
  have l : contribution d v (mix A B C D) ≤ 27*v*(mix A B C D)^2 :=
    Int.le_of_dvd (by positivity) (Int.gcd_dvd_right _ _)
  simp only [Dogwood.check,← t,e,Bool.or_false,Bool.or_eq_true,decide_eq_true_eq] at u
  omega

end
end A366724.Hickory
#print axioms A366724.Hickory.avoid
#print axioms A366724.Hickory.index_bound
#print axioms A366724.Hickory.page_fails
end

/- HickoryConclusion -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}
open Dogwood

def Complete := Hackberry.tab5.all Hackberry.suite=true

theorem fifteen_power (db : Complete) (g : 480<d) (a : d%4=2) (y₀ : 9∣d)
    (t : Fifteenth d) : FifteenPower d := by
  by_contra r
  obtain ⟨A,i,hA⟩ := pick5 g r
  obtain ⟨B,j,hB⟩ := pick29 g r
  obtain ⟨C,l,hC⟩ := pick659 g r
  obtain ⟨D,k,hD⟩ := pick331553 g r
  have x : 0 < mix A B C D := mul_pos (mul_pos (mul_pos hA.pos hB.pos) hC.pos) hD.pos
  have v : 0<contribution d (extra d) (mix A B C D) := by
    unfold contribution
    exact_mod_cast Int.gcd_pos_of_ne_zero_left _ (Z_bound g).1.ne'
  have p := bound_global g (.inl a) t v (covered a r hA hB hC hD)
  have z := full_residue a y₀ hA hB hC hD
  simp only [Complete,Hackberry.suite,Hackberry.block,List.all_eq_true,Bool.and_eq_true] at db
  have e := db A i B j C l D k
  have o := (extra_info d).1
  obtain ⟨u,w,y,f,_,_⟩ := bounded_certificate g (.inl a) t
  rcases o with s|s
  · rw [s] at z p
    exact page_fails g x (.inl ⟨rfl,rfl⟩) z p (avoid f) e.1
  rw [s] at z p
  exact page_fails g x (.inr ⟨rfl,rfl⟩) z p (avoid f) e.2

end
end A366724.Hickory
#print axioms A366724.Hickory.fifteen_power
end

/- HickoryRadical -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open Ironwood (radical factor special special_dvd size size_pos outside outside_pos marked)
variable {N L p m a n : ℕ}

def selected (L p a : ℕ) := if p∣L ∨ 15≤a then p^a else 1
def body (L N : ℕ) := ∏ p ∈ N.primeFactors, selected L p (N.factorization p)
def wild (N : ℕ) := ∏ p ∈ N.primeFactors, if 15≤N.factorization p then p^(N.factorization p) else 1
def root15 (N : ℕ) := ∏ p ∈ N.primeFactors, p^(N.factorization p/15)
theorem body_dvd (y : N≠0) : body L N∣N := by
  apply dvd_trans _ (dvd_of_eq (factor y))
  unfold body
  apply Finset.prod_dvd_prod_of_dvd
  intro i _
  simp only [selected]
  split
  · exact dvd_rfl
  exact one_dvd _

theorem root15_dvd (y : N≠0) : root15 N^15∣N := by
  apply dvd_trans _ (dvd_of_eq (factor y))
  unfold root15
  rw [← Finset.prod_pow]
  apply Finset.prod_dvd_prod_of_dvd
  intro p _
  rw [← pow_mul]
  exact pow_dvd_pow _ (by omega)

theorem root15_prime (h : p.Prime) (y : N≠0) (z : p^15∣N) : p∣root15 N := by
  have x : p∈N.primeFactors := Nat.mem_primeFactors.mpr
    ⟨h,(dvd_pow_self _ (by decide : (15:ℕ)≠0)).trans z,y⟩
  have i := (h.pow_dvd_iff_le_factorization y).mp z
  apply dvd_trans _ (Finset.dvd_prod_of_mem _ x)
  exact dvd_pow_self _ (by omega)

theorem powers_dvd (N : ℕ) : wild N ∣ root15 N^29 := by
  unfold root15 wild
  rw [← Finset.prod_pow]
  apply Finset.prod_dvd_prod_of_dvd
  intro p _
  split
  · rw [← pow_mul]
    exact pow_dvd_pow _ (by omega)
  exact one_dvd _

theorem limited (v : L≠0) : body L N ∣ L^14*wild N := by
  apply dvd_trans _ (mul_dvd_mul_right (pow_dvd_pow_of_dvd (special_dvd (N:=N) v) 14) _)
  unfold body wild Ironwood.special
  rw [← Finset.prod_pow,← Finset.prod_mul_distrib]
  apply Finset.prod_dvd_prod_of_dvd
  intro p _
  by_cases y : 15≤N.factorization p
  · rw [selected,if_pos (Or.inr y),if_pos y]
    exact dvd_mul_left _ _
  by_cases x : p∣L
  · rw [selected,if_pos (Or.inl x),if_pos x,if_neg y,mul_one]
    exact pow_dvd_pow _ (by omega)
  rw [selected,if_neg (not_or.mpr ⟨x,y⟩)]
  exact one_dvd _

theorem prime_index {u : ℕ} (g : 1≤u) :
    p^15 * selected L p u^14 ∣ (if p∣L then p else 1)^14 * (p^u)^15 := by
  by_cases x : p∣L
  · rw [selected,if_pos (Or.inl x),if_pos x,← pow_mul,← pow_mul,← pow_add,← pow_add]
    exact pow_dvd_pow _ (by omega)
  rw [selected,if_neg x,one_pow,one_mul,← pow_mul]
  by_cases y : 15≤u
  · rw [if_pos (Or.inr y),← pow_mul,← pow_add]
    exact pow_dvd_pow _ (by omega)
  rw [if_neg (not_or.mpr ⟨x,y⟩),one_pow,mul_one]
  exact pow_dvd_pow _ (by omega)

theorem radical_rule (v : L≠0) (y : N≠0) :
    radical N^15*body L N^14∣L^14*N^15 := by
  apply dvd_trans _ (mul_dvd_mul (pow_dvd_pow_of_dvd (special_dvd (N:=N) v) 14)
    (pow_dvd_pow_of_dvd (dvd_of_eq (factor y)) 15))
  unfold radical body Ironwood.special
  simp only [← Finset.prod_pow,← Finset.prod_mul_distrib]
  apply Finset.prod_dvd_prod_of_dvd
  intro p h
  obtain ⟨f,s,_⟩ := Nat.mem_primeFactors.mp h
  exact prime_index ((f.pow_dvd_iff_le_factorization y).mp (by rwa [pow_one]))

end
end A366724.Hickory
#print axioms A366724.Hickory.body_dvd
#print axioms A366724.Hickory.root15_dvd
#print axioms A366724.Hickory.root15_prime
#print axioms A366724.Hickory.powers_dvd
#print axioms A366724.Hickory.limited
#print axioms A366724.Hickory.prime_index
#print axioms A366724.Hickory.radical_rule
end

/- HickoryStrong -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open Ironwood (radical size size_pos outside outside_pos marked)
variable {d a u v g : ℤ} {p n : ℕ}

theorem captures_full (g : 480<d) (e : d%4=2) : Includes d (body (Ironwood.outside d) (Ironwood.size d)) := by
  intro p n q r f
  by_cases a : n=0
  · rw [a,pow_zero];exact one_dvd _
  have y := (size_pos g).ne'
  have j : p^n∣Ironwood.size d := by
    rw [← Nat.cast_pow,Int.natCast_dvd] at f
    exact f
  have p₀ : p∣Ironwood.size d := (dvd_pow_self _ a).trans j
  have b := (q.pow_dvd_iff_le_factorization y).mp j
  have l : p∈(Ironwood.size d).primeFactors := Nat.mem_primeFactors.mpr ⟨q,p₀,y⟩
  have t : p∣Ironwood.outside d ∨ 15≤(Ironwood.size d).factorization p := by
    rcases r with r|r
    · exact .inl (marked e q r (Int.natCast_dvd.mpr p₀))
    rw [← Nat.cast_pow,Int.natCast_dvd] at r
    exact .inr ((q.pow_dvd_iff_le_factorization y).mp r)
  rw [← Nat.cast_pow,Int.natCast_dvd_natCast]
  unfold body
  apply dvd_trans _ (Finset.dvd_prod_of_mem _ l)
  rw [selected,if_pos t]
  exact pow_dvd_pow _ b

structure Strong (d : ℤ) : Prop where
  high : FifteenPower d
  base : 2≤root15 (Ironwood.size d)
  divisor : root15 (Ironwood.size d)^15 ∣ Ironwood.size d
  main : d^2 ≤ 16384*(body (Ironwood.outside d) (Ironwood.size d):ℤ)
  cover : body (Ironwood.outside d) (Ironwood.size d) ∣ Ironwood.outside d^14*wild (Ironwood.size d)
  exponents : wild (Ironwood.size d) ∣ root15 (Ironwood.size d)^29
  small : d^28*(radical (Ironwood.size d):ℤ)^15 ≤ (16384*(Ironwood.outside d:ℤ))^14*(Ironwood.size d:ℤ)^15

theorem deep (db : Complete) (g : 480<d) (x : d%4=2) (h : 9∣d)
    (y : Fifteenth d) : Strong d := by
  have l := size_pos g
  have v := outside_pos d
  have m : 0 < body (Ironwood.outside d) (Ironwood.size d) := Nat.pos_of_dvd_of_pos (body_dvd l.ne') l
  have r : 0 < radical (Ironwood.size d) := Nat.pos_of_dvd_of_pos (Nat.prod_primeFactors_dvd _) l
  have b := bound_global g (.inl x) y (by exact_mod_cast m) (captures_full g x)
  have c := fifteen_power db g x h y
  refine ⟨c,?_,root15_dvd l.ne',b,limited v.ne',powers_dvd _,?_⟩
  · obtain ⟨p,q,o,j⟩ := c
    rw [← Nat.cast_pow,Int.natCast_dvd] at j
    have a₀ := root15_prime q l.ne' j
    have u₀ := Nat.pos_of_dvd_of_pos (root15_dvd l.ne') l
    have p₀ : 0 < root15 (Ironwood.size d) := Nat.pos_of_ne_zero (fun w ↦
      (by rw [w,zero_pow (by decide)] at u₀;exact (lt_irrefl _ u₀)))
    have := Nat.le_of_dvd p₀ a₀
    omega
  have k : (radical (Ironwood.size d):ℤ)^15*(body (Ironwood.outside d) (Ironwood.size d):ℤ)^14 ≤
      (Ironwood.outside d:ℤ)^14*(Ironwood.size d:ℤ)^15 := by
    exact_mod_cast Nat.le_of_dvd (by positivity) (radical_rule v.ne' l.ne')
  have e := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) b 14)
    (show 0 ≤ (radical (Ironwood.size d):ℤ)^15 by positivity)
  linarith only [k,e]

end
end A366724.Hickory
#print axioms A366724.Hickory.captures_full
#print axioms A366724.Hickory.deep
end

/- HickoryHeavy -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {d a u v g : ℤ} {p n : ℕ}

open Ironwood (radical outside_pos size_pos)

def Heavy (d : ℤ) :=
  d^10 < (2048*(Ironwood.body (Ironwood.outside d) (Ironwood.size d):ℤ))^3 ∧
    d^20*(radical (Ironwood.size d):ℤ)^7 <
      (2048*(Ironwood.outside d:ℤ))^6*(Ironwood.size d:ℤ)^7

theorem high_cost (g : 480<d) (x : d%4=2) (y : Cypress.high d) : Heavy d := by
  have l := size_pos g
  have v := outside_pos d
  have m : 0 < Ironwood.body (Ironwood.outside d) (Ironwood.size d) :=
    Nat.pos_of_dvd_of_pos (Ironwood.body_dvd l.ne') l
  have r : 0 < radical (Ironwood.size d) := Nat.pos_of_dvd_of_pos (Nat.prod_primeFactors_dvd _) l
  have b := Ironwood.heavy g (by exact_mod_cast m) (Ironwood.captures_full g x) y
  refine ⟨b,?_⟩
  have k : (radical (Ironwood.size d):ℤ)^7*(Ironwood.body (Ironwood.outside d) (Ironwood.size d):ℤ)^6 ≤
      (Ironwood.outside d:ℤ)^6*(Ironwood.size d:ℤ)^7 := by
    exact_mod_cast Nat.le_of_dvd (by positivity) (Ironwood.radical_rule v.ne' l.ne')
  have h := mul_lt_mul_of_pos_right (pow_lt_pow_left₀ b (show 0≤d^10 by positivity)
    (show (2:ℕ)≠0 by decide)) (show 0 < (radical (Ironwood.size d):ℤ)^7 by positivity)
  linarith only [h,k]

def Needed (a u d : ℤ) := Twin d ∨ (Ironwood.Necessary d ∧
    (Heavy d ∨ (9∣d ∧ Occurs a u d ∧ Strong d)))

theorem classify_case (db : Complete) (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Needed a u d := by
  have g : 480<d := by simpa using (Nettle.general f i j (g:=1) (by decide) (by omega) e).1
  by_cases t : Twin d
  · exact .inl t
  have h : Ironwood.Necessary d :=
    (show Twin d ∨ _ from Ironwood.physical f i j l e).resolve_left t
  refine .inr ⟨h,?_⟩
  by_cases a₀ : Cypress.high d
  · exact .inl (high_cost g h.parity a₀)
  obtain ⟨H,c⟩ := Cypress.int_thin_of_not_deep g a₀
  have b : 3∣d := Classical.byContradiction (fun v ↦ t (Ironwood.when_coprime g i e h.parity v c))
  have y := h.triple b
  have w := (Ironwood.when_nine g i e f h.parity y c).resolve_left t
  exact .inr ⟨y,w,deep db g h.parity y w.image⟩

end
end A366724.Hickory
#print axioms A366724.Hickory.high_cost
#print axioms A366724.Hickory.classify_case
end
