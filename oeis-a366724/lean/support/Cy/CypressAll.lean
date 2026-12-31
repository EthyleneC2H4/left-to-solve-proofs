import CypressCore

/- CypressBound -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}

theorem split_power (h : p.Prime) (t : (p:ℤ)^a∣k) (w : Weight d k) :
    (p:ℤ)^a∣Hinge.Q d ∨ (p:ℤ)^a∣Hinge.G d := by
  have i := (pow_dvd_pow_of_dvd t 2).trans w.divides
  unfold Clover.form at i
  rw [← pow_mul,← Nat.cast_pow,Int.natCast_dvd,Int.natAbs_mul] at i
  obtain ⟨u,v,f,g,e⟩ := Nat.dvd_mul.mp i
  obtain ⟨m,_,rfl⟩ := (Nat.dvd_prime_pow h).mp (show u ∣ p^(a*2) from ⟨v,e.symm⟩)
  obtain ⟨n,_,rfl⟩ := (Nat.dvd_prime_pow h).mp (show v ∣ p^(a*2) from ⟨p^m,by rw [mul_comm v,e]⟩)
  rw [← pow_add] at e
  have r := (Nat.pow_dvd_pow_iff_le_right h.one_lt).mp (dvd_of_eq e.symm)
  rw [← Nat.cast_pow,Int.natCast_dvd,Int.natCast_dvd]
  rcases le_total a m with y|y
  · exact .inl ((pow_dvd_pow p y).trans f)
  exact .inr ((pow_dvd_pow p (show a≤n by omega)).trans g)

structure Bound (d k : ℤ) : Prop where
  w : Weight d k
  limit : ∀ p a : ℕ, p.Prime → 5≤p → (p:ℤ)^a ∣ k → a≤3
  opt : ∀ p : ℕ, p.Prime → 5≤p → (p:ℤ)∣k →
    (p=29 ∧ 29∣d) ∨ (p=5 ∧ 5∣d-4) ∨ (p=659 ∧ 659∣d-412) ∨ (p=331553 ∧ 331553∣d-219727)

theorem bound_of_weight (g : 480<d) (z : ¬Seventh d) (h : Actual d j)
    (u : k∣j) (w : Weight d k) : Bound d k := by
  refine ⟨w,?_,fun p q l a ↦ options w (special g z h q (a.trans u)) q l a⟩
  intro p a q l r
  by_contra! t
  have i := (pow_dvd_pow_of_dvd r 2).trans w.divides
  rw [← pow_mul] at i
  exact z ⟨p,q,l,(pow_dvd_pow (p:ℤ) (show 7≤a*2 by omega)).trans i⟩

def largest (p : ℕ) (k : ℤ) := Nat.findGreatest (fun i ↦ (p:ℤ)^i∣k) 3

theorem biggest (b : Bound d k) (h : p.Prime) (e : 5≤p) :
    largest p k≤3 ∧ (p:ℤ)^(largest p k)∣k ∧ ∀ n : ℕ, (p:ℤ)^n∣k → n≤largest p k := by
  refine ⟨Nat.findGreatest_le _,Nat.findGreatest_spec (P:=fun i ↦ (p:ℤ)^i∣k) (show 0≤3 by decide) (show (p:ℤ)^0∣k by simp),?_⟩
  exact fun n t ↦ Nat.le_findGreatest (b.limit p n h e t) t

end
end A366724.Cypress
#print axioms A366724.Cypress.split_power
#print axioms A366724.Cypress.bound_of_weight
#print axioms A366724.Cypress.biggest
end

/- CypressRoots -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}

def secQ (x y : ℤ) := 8*(x^2+y^2)*(x+y)-1044*(x+y)+20736
def secG (x y : ℤ) := ((x^4+x^2*y^2+y^4)-87*(x^2+y^2)+2523)*(x+y)

theorem base_diff {r : ℤ} (t : (p:ℤ)∣d-r) (u : (p:ℤ)∣x-r) :
    (d:ZMod p)=(x:ZMod p) := by
  have := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (dvd_sub t u)
  rwa [sub_sub_sub_cancel_right,Int.cast_sub,sub_eq_zero] at this

theorem rootQ (h : p.Prime) (t : (d:ZMod p)=(x:ZMod p)) (l : a≤3)
    (g : (p:ℤ)^3∣Hinge.Q x) (v : ¬(p:ℤ)∣secQ x x)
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

theorem rootG (h : p.Prime) (t : (d:ZMod p)=(x:ZMod p)) (l : a≤3)
    (g : (p:ℤ)^3∣Hinge.G x) (v : ¬(p:ℤ)∣secG x x)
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

theorem noG29 (t : 29∣d) (e : 0<a) : ¬ (29:ℤ)^a∣Hinge.G d := by
  have u := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 29).mpr t
  intro f
  have v := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 29).mpr
    ((dvd_pow_self (29:ℤ) e.ne').trans f)
  unfold Hinge.G at v
  push_cast at v
  rw [u] at v
  exact absurd v (by decide)

end
end A366724.Cypress
#print axioms A366724.Cypress.base_diff
#print axioms A366724.Cypress.rootQ
#print axioms A366724.Cypress.rootG
#print axioms A366724.Cypress.noG29
end

/- CypressSelect -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}

abbrev Row := ℤ × ℤ
def row (p : ℕ) (x : ℤ) (a : ℕ) : Row := ((p:ℤ)^a, x%(p:ℤ)^a)

structure Selected (k d : ℤ) (p : ℕ) (s : Row) : Prop where
  pos : 0<s.1
  power : s.1 ∣ (p:ℤ)^3
  divides : s.1 ∣ k
  maximal : ∀ n : ℕ, (p:ℤ)^n∣k → (p:ℤ)^n∣s.1
  diff : s.1∣d-s.2

theorem choose_root {T : List Row} (h : p.Prime) (l : a≤3)
    (t : (p:ℤ)^a∣k) (u : ∀ n : ℕ, (p:ℤ)^n ∣ k → n≤a)
    (z : (p:ℤ)^a∣d-x) (e : ∀ i : Fin 4, row p x i.val ∈ T) :
    ∃ s∈T, Selected k d p s := by
  have : 0 < (p:ℤ) := by exact_mod_cast h.pos
  refine ⟨row p x a,e ⟨a,by omega⟩,?_,pow_dvd_pow _ l,t,fun n v ↦ pow_dvd_pow _ (u n v),?_⟩
  · change 0<(p:ℤ)^a;positivity
  change (p:ℤ)^a∣d-x%(p:ℤ)^a
  rw [Int.emod_def,sub_sub_eq_add_sub,add_sub_right_comm]
  exact dvd_add z (dvd_mul_right _ _)

end
end A366724.Cypress
#print axioms A366724.Cypress.choose_root
end

/- CypressChoices -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}

def tab5 : List Row := [(1,0),(5,4),(25,19),(125,19),(125,69)]

theorem pick5 (b : Bound d k) : ∃ s∈tab5, Selected k d 5 s := by
  have h : Nat.Prime 5 := by decide +kernel
  obtain ⟨l,t,u⟩ := biggest b h (by decide)
  by_cases z : largest 5 k=0
  · exact choose_root (x:=19) h l t u (by rw [z,pow_zero];exact one_dvd _) (by decide +kernel)
  have a : ((5:ℕ):ℤ)∣k := (dvd_pow_self _ z).trans t
  have v : 5∣d-4 := by
    rcases b.opt 5 h (by decide) a with ⟨e,f⟩|⟨e,f⟩|⟨e,f⟩|⟨e,f⟩ <;> first | exact absurd e (by decide) | exact f
  rcases split_power h t b.w with c|c
  · have e := base_diff (p:=5) (x:=19) (r:=4) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
    exact choose_root h l t u (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  have e := base_diff (p:=5) (x:=69) (r:=4) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
  exact choose_root h l t u (rootG h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)

def tab29 : List Row := [(1,0),(29,0),(841,0),(24389,1682)]

theorem pick29 (b : Bound d k) : ∃ s∈tab29, Selected k d 29 s := by
  have h : Nat.Prime 29 := by decide +kernel
  obtain ⟨l,t,u⟩ := biggest b h (by decide)
  by_cases z : largest 29 k=0
  · exact choose_root (x:=1682) h l t u (by rw [z,pow_zero];exact one_dvd _) (by decide +kernel)
  have a : ((29:ℕ):ℤ)∣k := (dvd_pow_self _ z).trans t
  have v : 29∣d := by
    rcases b.opt 29 h (by decide) a with ⟨e,f⟩|⟨e,f⟩|⟨e,f⟩|⟨e,f⟩ <;> first | exact absurd e (by decide) | exact f
  rcases split_power h t b.w with c|c
  · have e := base_diff (p:=29) (x:=1682) (r:=0) (d:=d) (by simpa only [Nat.cast_ofNat,sub_zero] using v) (by decide)
    exact choose_root h l t u (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  exact (noG29 v (Nat.pos_of_ne_zero z) c).elim

def tab659 : List Row := [(1,0),(659,412),(434281,295644),(286191179,273024112),(434281,432716),(286191179,136796950)]

theorem pick659 (b : Bound d k) : ∃ s∈tab659, Selected k d 659 s := by
  have h : Nat.Prime 659 := by decide +kernel
  obtain ⟨l,t,u⟩ := biggest b h (by decide)
  by_cases z : largest 659 k=0
  · exact choose_root (x:=273024112) h l t u (by rw [z,pow_zero];exact one_dvd _) (by decide +kernel)
  have a : ((659:ℕ):ℤ)∣k := (dvd_pow_self _ z).trans t
  have v : 659∣d-412 := by
    rcases b.opt 659 h (by decide) a with ⟨e,f⟩|⟨e,f⟩|⟨e,f⟩|⟨e,f⟩ <;> first | exact absurd e (by decide) | exact f
  rcases split_power h t b.w with c|c
  · have e := base_diff (p:=659) (x:=273024112) (r:=412) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
    exact choose_root h l t u (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  have e := base_diff (p:=659) (x:=136796950) (r:=412) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
  exact choose_root h l t u (rootG h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)

def tab331553 : List Row := [(1,0),(331553,219727),(109927391809,1378817101),(36446756536449377,25284510696197000),(109927391809,59959922012),(36446756536449377,32362464253707994)]

set_option maxRecDepth 4000 in
theorem pick331553 (b : Bound d k) : ∃ s∈tab331553, Selected k d 331553 s := by
  have h : Nat.Prime 331553 := by norm_num
  obtain ⟨l,t,u⟩ := biggest b h (by decide)
  by_cases z : largest 331553 k=0
  · exact choose_root (x:=25284510696197000) h l t u (by rw [z,pow_zero];exact one_dvd _) (by decide +kernel)
  have a : ((331553:ℕ):ℤ)∣k := (dvd_pow_self _ z).trans t
  have v : 331553∣d-219727 := by
    rcases b.opt 331553 h (by decide) a with ⟨e,f⟩|⟨e,f⟩|⟨e,f⟩|⟨e,f⟩ <;> first | exact absurd e (by decide) | exact f
  rcases split_power h t b.w with c|c
  · have e := base_diff (p:=331553) (x:=25284510696197000) (r:=219727) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
    exact choose_root h l t u (rootQ h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)
  have e := base_diff (p:=331553) (x:=32362464253707994) (r:=219727) (d:=d) (by simpa only [Nat.cast_ofNat] using v) (by decide)
  exact choose_root h l t u (rootG h e l (by decide +kernel) (by decide +kernel) c) (by decide +kernel)

end
end A366724.Cypress
#print axioms A366724.Cypress.pick5
#print axioms A366724.Cypress.pick29
#print axioms A366724.Cypress.pick659
#print axioms A366724.Cypress.pick331553
end

/- CypressCRT -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}
variable {A B C D : Row}

def mix (A B C D : Row) := A.1*B.1*C.1*D.1
def orient (A B C D : Row) :=
  18570858602397363830112905596751*A.2
    + 17252444330318035682494828882000*B.2
    + 19766720194935841880091820582125*C.2
    + 8008807702476716929604916160875*D.2

theorem combine {x y u v t : ℤ}
    (a : x∣u) (b : y∣v) (c : Int.gcd u v=1) (m : x∣t) (n : y∣t) : x*y∣t :=
  (((Int.isCoprime_iff_gcd_eq_one.mpr c).of_isCoprime_of_dvd_left a).of_isCoprime_of_dvd_right b).mul_dvd m n

theorem assemble (hA : Selected k d 5 A) (hB : Selected k d 29 B)
    (hC : Selected k d 659 C) (hD : Selected k d 331553 D)
    (a : A.1∣z) (b : B.1∣z) (c : C.1∣z) (e : D.1∣z) : mix A B C D∣z := by
  have ab := combine hA.power hB.power (by decide +kernel) a b
  have f := mul_dvd_mul hA.power hB.power
  have abc := combine f hC.power (by decide +kernel) ab c
  exact combine (mul_dvd_mul f hC.power) hD.power (by decide +kernel) abc e

theorem align {a b c e : ℤ} (t : Selected k d p A)
    (i : (p:ℤ)^3∣a-1) (j : (p:ℤ)^3∣b) (l : (p:ℤ)^3∣c) (r : (p:ℤ)^3∣e) :
    A.1 ∣ d-(a*A.2+b*u+c*v+e*w) := by
  rw [show d-(a*A.2+b*u+c*v+e*w)=d-A.2-(a-1)*A.2-b*u-c*v-e*w by ring]
  exact dvd_sub (dvd_sub (dvd_sub (dvd_sub t.diff (dvd_mul_of_dvd_left (t.power.trans i) _))
    (dvd_mul_of_dvd_left (t.power.trans j) _)) (dvd_mul_of_dvd_left (t.power.trans l) _))
      (dvd_mul_of_dvd_left (t.power.trans r) _)

theorem residue (hA : Selected k d 5 A) (hB : Selected k d 29 B)
    (hC : Selected k d 659 C) (hD : Selected k d 331553 D) :
    mix A B C D ∣ d-orient A B C D := by
  apply assemble hA hB hC hD
  · rw [show orient A B C D=18570858602397363830112905596751*A.2+17252444330318035682494828882000*B.2+19766720194935841880091820582125*C.2+8008807702476716929604916160875*D.2 by unfold orient;ring]
    apply align hA <;> decide +kernel
  · rw [show orient A B C D=17252444330318035682494828882000*B.2+18570858602397363830112905596751*A.2+19766720194935841880091820582125*C.2+8008807702476716929604916160875*D.2 by unfold orient;ring]
    apply align hB <;> decide +kernel
  · rw [show orient A B C D=19766720194935841880091820582125*C.2+18570858602397363830112905596751*A.2+17252444330318035682494828882000*B.2+8008807702476716929604916160875*D.2 by unfold orient;ring]
    apply align hC <;> decide +kernel
  · rw [show orient A B C D=8008807702476716929604916160875*D.2+18570858602397363830112905596751*A.2+17252444330318035682494828882000*B.2+19766720194935841880091820582125*C.2 by unfold orient;ring]
    apply align hD <;> decide +kernel

end
end A366724.Cypress
#print axioms A366724.Cypress.combine
#print axioms A366724.Cypress.assemble
#print axioms A366724.Cypress.align
#print axioms A366724.Cypress.residue
end

/- CypressCover -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}
variable {A B C D : Row}

theorem into_mix (b : Bound d k) (x : d%4=2) (y : ¬3∣d)
    (hA : Selected k d 5 A) (hB : Selected k d 29 B)
    (hC : Selected k d 659 C) (hD : Selected k d 331553 D) : k∣mix A B C D := by
  rw [← Int.natAbs_dvd_natAbs]
  apply (Nat.dvd_iff_prime_pow_dvd_dvd _ _).mpr
  intro p n q z
  by_cases m : n=0
  · rw [m,pow_zero];exact one_dvd _
  have a : (p:ℤ) ∣ k := Int.natCast_dvd.mpr
    (by simpa using Nat.pow_dvd_of_le_of_pow_dvd (show 1≤n by omega) z)
  have h : p≠2 := by
    rintro rfl
    have v := (two_test b.w).2 a
    omega
  have f : p≠3 := by
    rintro rfl
    exact y ((three_test b.w).2 a)
  have l : 5≤p := by
    by_contra! t
    interval_cases p <;> first | omega | revert q;decide
  rw [← Int.natCast_dvd,Nat.cast_pow] at z ⊢
  unfold mix
  rcases b.opt p q l a with ⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩
  · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (hB.maximal n z) _) _) _
  · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (hA.maximal n z) _) _) _
  · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (hC.maximal n z) _) _
  exact dvd_mul_of_dvd_right (hD.maximal n z) _

theorem cover (b : Bound d k) (x : d%4=2) (y : ¬3∣d) :
    ∃ A ∈ tab5, ∃ B ∈ tab29, ∃ C ∈ tab659, ∃ D ∈ tab331553,
      0<mix A B C D ∧ mix A B C D∣d-orient A B C D ∧
      (mix A B C D)^2 ∣ Clover.form d ∧ d^10 < (2048*(mix A B C D)^2)^3 := by
  obtain ⟨A,i,hA⟩ := pick5 b
  obtain ⟨B,j,hB⟩ := pick29 b
  obtain ⟨C,l,hC⟩ := pick659 b
  obtain ⟨D,e,hD⟩ := pick331553 b
  have z : 0<mix A B C D := mul_pos (mul_pos (mul_pos hA.pos hB.pos) hC.pos) hD.pos
  have v := assemble hA hB hC hD hA.divides hB.divides hC.divides hD.divides
  have m := Int.le_of_dvd (pow_pos z 2) (pow_dvd_pow_of_dvd (into_mix b x y hA hB hC hD) 2)
  exact ⟨A,i,B,j,C,l,D,e,z,residue hA hB hC hD,(pow_dvd_pow_of_dvd v 2).trans b.w.divides,
    b.w.size.trans_le (pow_le_pow_left₀ (by positivity)
      (mul_le_mul_of_nonneg_left m (by decide)) 3)⟩

end
end A366724.Cypress
#print axioms A366724.Cypress.into_mix
#print axioms A366724.Cypress.cover
end

/- CypressTest -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}
variable {A B C D : Row}

def initial (m r : ℤ) := 481+(r-481)%m

def test (m r : ℤ) : Bool :=
  let a := initial m r
  decide ((2048*m^2)^3 ≤ (a+m)^10) &&
    (decide ((2048*m^2)^3 ≤ a^10) || !decide (m^2 ∣ Clover.form a))

def testRow (A B C D : Row) := test (mix A B C D) (orient A B C D)

set_option maxHeartbeats 2400000 in
set_option maxRecDepth 4800 in
theorem verified :
    (tab5.all fun A ↦ tab29.all fun B ↦ tab659.all fun C ↦ tab331553.all (testRow A B C))=true := by
  decide +kernel

theorem choice_test (a : A∈tab5) (b : B∈tab29) (c : C∈tab659) (f : D∈tab331553) :
    test (mix A B C D) (orient A B C D)=true := by
  have t := verified
  simp only [List.all_eq_true] at t
  exact t A a B b C c D f

end
end A366724.Cypress
#print axioms A366724.Cypress.verified
#print axioms A366724.Cypress.choice_test
end

/- CypressCeiling -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}

theorem threshold {r : ℤ} (x : 480<d) (g : 0<k) (h : k ∣ d-r)
    (f : k^2∣Clover.form d) (t : test k r=true) : (2048*k^2)^3 ≤ d^10 := by
  simp only [test,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq,Bool.not_eq_true',
    decide_eq_false_iff_not] at t
  have w : (d-481)%k=(r-481)%k := by
    rw [Int.emod_eq_emod_iff_emod_sub_eq_zero,sub_sub_sub_cancel_right]
    exact Int.emod_eq_zero_of_dvd h
  have a : d=initial k r+k*((d-481)/k) := by
    unfold initial
    rw [← w,add_assoc,Int.emod_add_mul_ediv]
    omega
  have e := Int.ediv_nonneg (show 0≤d-481 by omega) g.le
  by_cases p : (d-481)/k=0
  · rw [p,mul_zero,add_zero] at a
    rw [a] at f ⊢
    exact t.2.resolve_right (not_not.mpr f)
  have v : initial k r+k ≤ d := by
    linarith only [a,mul_le_mul_of_nonneg_left (show 1≤(d-481)/k by omega) g.le]
  have z : 0 ≤ initial k r+k := by
    unfold initial
    have := Int.emod_nonneg (r-481) g.ne'
    omega
  exact t.1.trans (pow_le_pow_left₀ z v 10)

theorem budget (g : 480<d) (x : d%4=2) (y : ¬3∣d) (s : ¬Seventh d) : ∃ H, Budget d H := by
  apply int_thin_of_not_deep g
  intro t
  obtain ⟨k,j,h,u,f⟩ := take_weight g t
  obtain ⟨A,a,B,b,C,c,D,e,i,l,w,v⟩ := cover (bound_of_weight g s h u f) x y
  exact (not_lt_of_ge (threshold g i l w (choice_test a b c e))) v

end
end A366724.Cypress
#print axioms A366724.Cypress.threshold
#print axioms A366724.Cypress.budget
end

/- CypressHeight -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

/- The height proof from Clover is restricted to the actual common divisors here. -/
theorem band_doubled (g : 480<d) (t : coord T=tx d) (c : Budget d H) (v : R ∈ band T) :
    4*(ht R)^4 ≤ H*ht (R+R) ∧ ht (R+R) ≤ (30*ht R*ht R)^2 := by
  by_cases p : R=0
  · rw [p,add_zero,hzero]
    constructor
    · linarith only [c.pos]
    decide
  have n : R+R≠0 := fun e ↦ p (real_no_two g e)
  obtain ⟨P,u,i,j⟩ := recover g p
  obtain ⟨I,y,_,_⟩ := recover g n
  have x := twice_base g p u y
  have z := c.small (overlap P) ⟨T,R,P,t,v,p,i,j,u,rfl⟩
  rw [num_eq n y,num_eq p u]
  exact Clover.doubles g z x

theorem band_pair_height (g : 480<d) (t : coord T=tx d) (c : Budget d H) (r : R ∈ band T) (s : S ∈ band T) :
    ht (R+S)*ht (R-S) ≤ (30*ht R*ht S)^2 := by
  by_cases p : R=0
  · rw [p,zero_add,zero_sub,hneg,hzero]
    nlinarith only [sq_nonneg (ht S)]
  by_cases q : S=0
  · rw [q,add_zero,sub_zero,hzero]
    nlinarith only [sq_nonneg (ht R)]
  by_cases e : coord R=coord S
  · rcases Clover.same g p q e with rfl|rfl
    · rw [sub_self,hzero,mul_one]
      exact (band_doubled g t c r).2
    rw [neg_add_cancel,hzero,one_mul,sub_eq_add_neg,← neg_add,hneg,hneg]
    exact (band_doubled g t c s).2
  exact Clover.unequal g p q e

end
end A366724.Cypress
#print axioms A366724.Cypress.band_doubled
#print axioms A366724.Cypress.band_pair_height
end

/- CypressValues -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {H d x y w a b : ℤ}

theorem band_improve (c : Budget d H) (v : 0<x) (e : 3*d^2≤2*x)
    (t : 4*x^4 ≤ H*y) : 13*x ≤ y := by
  apply le_of_mul_le_mul_left _ (show 0<H by linarith [c.pos])
  have i := pow_le_pow_left₀ (by positivity) e 3
  linarith only [mul_le_mul_of_nonneg_right i v.le,
    mul_le_mul_of_nonneg_right c.top v.le,t,show 0≤d^6*x by positivity]

theorem band_fourth_twice (c : Budget d H) (e : 4*x^4 ≤ H*y) (f : 4*y^4 ≤ H*b) :
    1024*x^16 ≤ H^5*b := by
  have h : 0<H := by linarith [c.pos]
  linarith only [pow_le_pow_left₀ (by positivity) e 4,
    mul_le_mul_of_nonneg_left f (show 0 ≤ H^4 by positivity)]

theorem band_product_bound (c : Budget d H) (v : 0<x) (e : 3*d^2≤2*x)
    (t : 4*x^4 ≤ H*a) (s : 1024*x^16 ≤ H^5*b)
    (p : a*b ≤ (30*w*x)^2) (o : 0<w) : 13*x ≤ w := by
  have h : 0<H := by linarith [c.pos]
  have g := mul_le_mul t s (by positivity) ((show 0 ≤ 4*x^4 by positivity).trans t)
  have r : H^6*3^16 ≤ 2^16*x^16 := by
    linarith only [mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (by positivity) c.cube 2) (by positivity : (0:ℤ)≤3^16),
      pow_le_pow_left₀ (by positivity) e 16]
  have y := mul_le_mul_of_nonneg_left p (by positivity : 0 ≤ H^6)
  have k := mul_le_mul_of_nonneg_right r (sq_nonneg (30*w*x))
  by_contra! z
  have i := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ o.le z.le 2)
    (by positivity : (0:ℤ)≤x^18)
  linarith only [g,y,k,i,show 0<x^20 by positivity]

end
end A366724.Cypress
#print axioms A366724.Cypress.band_improve
#print axioms A366724.Cypress.band_fourth_twice
#print axioms A366724.Cypress.band_product_bound
end

/- CypressIterate -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem band_intermediate (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (s : S ∈ band T) (v : ht R ≤ ht S) : 4*ht R^4 ≤ H*ht (S+S) :=
  (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (Clover.hpos g R).le v 4)
    (by decide : (0:ℤ)≤4)).trans (band_doubled g t c s).1

theorem band_odd_step (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (p : R≠0) (r : R ∈ band T) (s : S ∈ band T)
    (v : ht R ≤ ht S) (w : ht R ≤ ht (S+R))
    (h : 4*ht R^4 ≤ H*ht S ∨ 4*ht R^4 ≤ H*ht (S+R)) :
    13*ht R ≤ ht (S+S+R) := by
  have j := band_pair_height g t c ((band T).add_mem ((band T).add_mem s s) r) r
  rw [show S+S+R+R=S+R+(S+R) by abel,add_sub_cancel_right] at j
  have z := (band T).add_mem s r
  rcases h with h|h
  · exact band_product_bound c (Clover.hpos g R) (Clover.least g p) (band_intermediate g t c z w)
      (band_fourth_twice c h (band_doubled g t c s).1) j (Clover.hpos g _)
  rw [mul_comm (ht _) (ht _)] at j
  exact band_product_bound c (Clover.hpos g R) (Clover.least g p) (band_intermediate g t c s v)
    (band_fourth_twice c h (band_doubled g t c z).1) j (Clover.hpos g _)

theorem band_multiple (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (p : R≠0) (r : R ∈ band T) (n : ℕ) (a : 0<n) :
    ht R ≤ ht (n • R) ∧ (2≤n → 13*ht R ≤ ht (n • R)) ∧
      (n%2=0 → 4*ht R^4 ≤ H*ht (n • R)) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases e : n=1
    · rw [e,one_smul]
      exact ⟨le_rfl,by omega,by omega⟩
    let k := n/2
    obtain ⟨b,_,i⟩ := ih k (by unfold k;omega) (by unfold k;omega)
    have z := (band T).nsmul_mem r k
    have x := Clover.hpos g R
    rcases (show n=k+k ∨ n=k+k+1 by unfold k;omega) with v|v
    · rw [v,add_smul]
      have j := band_intermediate g t c z b
      have y := band_improve c x (Clover.least g p) j
      exact ⟨by omega,fun _ ↦ y,fun _ ↦ j⟩
    obtain ⟨o,_,j⟩ := ih (k+1) (by omega) (by omega)
    rw [add_smul,one_smul] at o j
    have f := band_odd_step g t c p r z b o (by
      by_cases l : k%2=0
      · exact .inl (i l)
      exact .inr (j (by omega)))
    rw [v,add_smul,one_smul,add_smul]
    exact ⟨by omega,fun _ ↦ f,by omega⟩

end
end A366724.Cypress
#print axioms A366724.Cypress.band_odd_step
#print axioms A366724.Cypress.band_multiple
end

/- CypressLinear -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I : Base d} {p : ℕ} {r : ZMod p}

theorem band_no_torsion (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (r : R ∈ band T) (p : R≠0) {n : ℤ} (z : n • R=0) : n=0 := by
  by_contra w
  have h := (band_multiple g t c p r n.natAbs (Int.natAbs_pos.mpr w)).1
  rw [← abs_height,z,hzero] at h
  linarith only [Clover.least g p,pow_le_pow_left₀ (by decide) g.le 2,h]

theorem band_primitive (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (s : S ∈ band T) (p : R≠0) (h : 2*ht R < 39*d^2) {n : ℤ}
    (z : n • S=R) : coord R=coord S := by
  have q : S≠0 := by intro v;rw [v,zsmul_zero] at z;exact p z.symm
  have y : n≠0 := by intro v;rw [v,zero_zsmul] at z;exact p z.symm
  have u := (band_multiple g t c q s n.natAbs (Int.natAbs_pos.mpr y)).2.1
  rw [← abs_height,z] at u
  have v : n=1 ∨ n= -1 := by
    by_contra k
    linarith only [h,u (by omega),Clover.least g q]
  rcases v with v|v
  · rw [v,one_zsmul] at z;rw [← z]
  rw [v,neg_zsmul,one_zsmul] at z
  rw [← z,coord_neg]

end
end A366724.Cypress
#print axioms A366724.Cypress.band_no_torsion
#print axioms A366724.Cypress.band_primitive
end

/- CypressGenerator -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem generator (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (a : S ∈ band T) (z : T ∈ band T) (q : T≠0) (k : 2*ht T<39*d^2)
    (w : m≠0) (v : m • S=n • T) : ∃ i : ℤ, S=i • T := by
  have d₀ := Int.gcd_pos_of_ne_zero_left n w
  obtain ⟨i,j,f,u,s⟩ := Int.exists_gcd_one d₀
  have d₁ : (m.gcd n:ℤ) • (i • S-j • T)=0 := by
    rw [zsmul_sub,← mul_zsmul,← mul_zsmul,mul_comm _ i,mul_comm _ j,← u,← s,v,sub_self]
  have mem := (band T).sub_mem ((band T).zsmul_mem a i) ((band T).zsmul_mem z j)
  have b : i • S=j • T := sub_eq_zero.mp (by
    by_contra r
    exact (Nat.cast_ne_zero.mpr d₀.ne') (band_no_torsion g t c mem r d₁))
  obtain ⟨x,y,h⟩ := Int.isCoprime_iff_gcd_eq_one.mpr f
  let P := x • T+y • S
  have r : P ∈ band T := (band T).add_mem
    ((band T).zsmul_mem z x) ((band T).zsmul_mem a y)
  have e : i • P=T := by
    unfold P
    rw [zsmul_add,zsmul_comm _ x i,zsmul_comm _ y i,b,← mul_zsmul,← mul_zsmul,
      ← add_zsmul,h,one_zsmul]
  have l : j • P=S := by
    unfold P
    rw [zsmul_add,zsmul_comm _ x j,← b,zsmul_comm _ y j,← mul_zsmul,← mul_zsmul,
      ← add_zsmul,h,one_zsmul]
  have p : P≠0 := by intro y;rw [y,zsmul_zero] at e;exact q e.symm
  rcases Clover.same g q p (band_primitive g t c r q k e) with h|h
  · exact ⟨j,by rw [h,l]⟩
  exact ⟨-j,by rw [h,neg_zsmul,zsmul_neg,neg_neg,l]⟩

theorem times_fifteen (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (z : T ∈ band T) (q : T≠0) (k : 2*ht T<39*d^2)
    (a : R ∈ lane T) : ∃ i : ℤ, (15:ℤ) • R=i • T := by
  obtain ⟨m,n,⟨x,f⟩,y⟩ := (show ∃ m n : ℤ, Odd m ∧ m • R=n • T from a)
  apply generator g t c (times a) z q k (m:=m) (n:=15*n) (by omega)
  rw [zsmul_comm _ 15 m,y,mul_zsmul]

end
end A366724.Cypress
#print axioms A366724.Cypress.generator
#print axioms A366724.Cypress.times_fifteen
end

/- CypressFinal -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem left_over {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1)
    (q₀ : d%4=2) (b₀ : ¬3∣d) (c : ¬Seventh d) : Twin d := by
  have d₀ : 0<d := by omega
  have m := Sable.equation f
  obtain ⟨z,b⟩ := Sable.div_d m
  obtain ⟨j,t⟩ := Hinge.surface m b d₀
  have v := positive_index (by omega) (by unfold Fork.M;positivity) m
  rw [t] at v
  let x := moved d u a
  have p : (z:ℚ)^2=rhs (d:ℚ) (x:ℚ) := by
    change z^2=rhs d x at j
    unfold rhs Hinge.a Hinge.b at j ⊢
    exact_mod_cast j
  let P := real_pt g p
  let T := real_pt g (fixed_on d)
  have n : P≠0 := Point.some_ne_zero _
  have q : T≠0 := Point.some_ne_zero _
  have e : 9*x<261-8*d^2 := by unfold J at v;unfold x moved;linarith only [v]
  have l : coord P < coord T := by
    change (x:ℚ) < ((261-8*d^2:ℤ):ℚ)/9
    rw [lt_div_iff₀ (by norm_num),mul_comm];exact_mod_cast e
  have w : coord T < 0 := by
    change ((261-8*d^2:ℤ):ℚ)/9 < 0
    rw [div_lt_iff₀ (by norm_num),zero_mul]
    exact_mod_cast (show 261-8*d^2<0 by linarith only [pow_le_pow_left₀ (by decide) g.le 2])
  have k : ht P < 3*d^2 := by
    have t := bounded g n (i:=x) (j:=1) (by decide) (by norm_num;rfl)
    linarith only [t,e,pow_le_pow_left₀ (by decide) g.le 2]
  have h : ht T ≤ 261+19*d^2 := by
    have t := bounded g q (i:=261-8*d^2) (j:=9) (by decide) (by
      rw [show ((9:ℤ):ℚ)=9 by norm_num];rfl)
    linarith only [t]
  refine ⟨P,T,rfl,⟨x,rfl,e⟩,k,h,?_⟩
  obtain ⟨H,u₀⟩ := budget g q₀ b₀ c
  have s : P∉lane T := by
    intro y
    have i : 2*ht T < 39*d^2 := by linarith only [h,pow_le_pow_left₀ (by decide) g.le 2]
    obtain ⟨m,t⟩ := times_fifteen g rfl u₀ (base_mem T) q i y
    exact reject g b₀ n (u:=x) rfl (T:=T) rfl m t
  apply LinearIndependent.pair_iff.mpr
  intro m n y
  have h := Clover.outside g w s m (-n) (by rw [neg_zsmul];exact eq_neg_of_add_eq_zero_left y)
  exact ⟨h.1,neg_eq_zero.mp h.2⟩

def Needed (d : ℤ) := ¬3∣d → Twin d ∨ (d%4=2 ∧ Seventh d)

theorem physical {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Needed d := by
  have g : 480<d := by simpa using (Nettle.general f i j (g:=1) (by decide) (by omega) e).1
  intro y
  by_cases h : d%4=2
  case neg => exact .inl (Alder.physical g i e h)
  by_cases p : Seventh d
  · exact .inr ⟨h,p⟩
  exact .inl (left_over g i e h y p)

theorem all_ratios {a g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Needed (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d) (l : 1000000 < 2*u+d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    ¬3∣d → Two d ∨ (d%4=2 ∧ ∃ p : ℕ, p.Prime ∧ 5≤p ∧ (p:ℤ)^7∣Hinge.Q d*Hinge.G d) := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  intro h
  rcases physical f i j l t h with p|w
  · exact .inl p.two
  exact .inr w

end
end A366724.Cypress
#print axioms A366724.Cypress.left_over
#print axioms A366724.Cypress.physical
#print axioms A366724.Cypress.all_ratios
#print axioms A366724.Cypress.integer_case
end

/- CypressPowers -/
section
namespace A366724.Cypress
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}

theorem powers {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d) (l : 1000000 < 2*u+d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ (d%4=2 ∧ ∃ p : ℕ, p.Prime ∧ 5≤p ∧
      (p:ℤ)^(if (3:ℤ)∣d then (5:ℕ) else 7)∣Hinge.Q d*Hinge.G d) := by
  split_ifs with y
  · exact Lupin.integer_case f i j l e
  exact integer_case f i j l e y

end
end A366724.Cypress
#print axioms A366724.Cypress.powers
end
