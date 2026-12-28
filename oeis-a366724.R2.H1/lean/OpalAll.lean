import OpalFinal

/- OpalFixed -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c x y t e : ℤ} {d : ℕ}

def D : ℤ := 7749841153
def beta : ℤ := 274250461
def gamma : ℤ := 4504149009
def alpha : ℤ := 7165689467
def sigma : ℤ := 2628414904


theorem full_data (v : Hit b c) (w : d=index b c) :
    (d:ℤ) ∣ D ∧ (d:ℤ) ∣ disc ∧ (d:ℤ) ∣ offset b c ∧ (d:ℤ) ∣ line b c := by
  subst d
  obtain ⟨e,n,m,s,f,g,_⟩ := all v
  exact ⟨Int.natCast_dvd_natCast.mpr (info v).2,⟨_,s⟩,⟨_,f⟩,⟨_,g⟩⟩

theorem cofixed (v : Hit b c) (w : d=index b c) : IsCoprime (d:ℤ) (Q b) := by
  obtain ⟨h,_,j,l⟩ := full_data v w
  let k := Int.gcd (d:ℤ) (Q b)
  have f : (k:ℤ) ∣ (d:ℤ) := Int.gcd_dvd_left _ _
  have g : (k:ℤ) ∣ Q b := Int.gcd_dvd_right _ _
  have a : (k:ℤ) ∣ D := f.trans h
  have u : (k:ℤ) ∣ Q c := by
    have cB : IsCoprime D 296831 := by rw [Int.isCoprime_iff_gcd_eq_one];decide
    apply (cB.of_isCoprime_of_dvd_left a).dvd_of_dvd_mul_left
    rw [show 296831*Q c=offset b c+400896*Q b by unfold offset mark;ring]
    exact dvd_add (f.trans j) (dvd_mul_of_dvd_right g _)
  have t : IsCoprime D 33357193730 := by rw [Int.isCoprime_iff_gcd_eq_one];decide
  rw [Int.isCoprime_iff_gcd_eq_one] at t ⊢
  exact Nat.dvd_one.mp (t ▸ Int.dvd_gcd a (height_gcd g u (f.trans l)) : k ∣ 1)

def gain (b c : ℤ) := (4*Q b-Q c)*Q b*(96*(2*c+1)+line b c)+66816

theorem square_id (v : Hit b c) :
    root b (Q b) (Q c)^2+Q b*offset b c=line b c*gain b c := by
  rw [offset,linear b c,points v];unfold gain;ring

theorem tangent (v : Hit b c) (w : d=index b c) :
    (d:ℤ) ∣ root b (Q b) (Q c) ∧ (d:ℤ) ∣ 75497088*b-76828222 := by
  obtain ⟨_,s,a,g⟩ := full_data v w
  have r : (d:ℤ) ∣ root b (Q b) (Q c) := by
    apply ((sf.squarefree_of_dvd s).dvd_pow_iff_dvd (by decide : 2≠0)).mp
    rw [show root b (Q b) (Q c)^2=line b c*gain b c-Q b*offset b c by
      linear_combination square_id v]
    exact dvd_sub (dvd_mul_of_dvd_left g _) (dvd_mul_of_dvd_right a _)
  refine ⟨r,?_⟩
  apply (cofixed v w).dvd_of_dvd_mul_right
  rw [show (75497088*b-76828222)*Q b=296831*root b (Q b) (Q c)+48*(2*b+1)*offset b c by
    unfold root offset mark;ring]
  exact dvd_add (dvd_mul_of_dvd_right r _) (dvd_mul_of_dvd_right a _)

end
end A366724.Opal
#print axioms A366724.Opal.full_data
#print axioms A366724.Opal.cofixed
#print axioms A366724.Opal.square_id
#print axioms A366724.Opal.tangent
end

/- OpalClasses -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c x y t e a f : ℤ} {d : ℕ}

theorem drop (w : IsCoprime t a) (p : a*x ≡ a*y [ZMOD t]) : x ≡ y [ZMOD t] := by
  rw [Int.modEq_iff_dvd,← mul_sub] at p
  exact Int.modEq_iff_dvd.mpr (w.dvd_of_dvd_mul_left p)

theorem classes (v : Hit b c) (w : d=index b c) :
    b ≡ beta [ZMOD (d:ℤ)] ∧ c ≡ gamma [ZMOD (d:ℤ)] := by
  obtain ⟨h,_,_,l⟩ := full_data v w
  have a : IsCoprime D 75497088 := by rw [Int.isCoprime_iff_gcd_eq_one];decide
  have j : IsCoprime D 96 := by rw [Int.isCoprime_iff_gcd_eq_one];decide
  have z : b ≡ beta [ZMOD (d:ℤ)] := by
    apply drop (a.of_isCoprime_of_dvd_left h)
    have i : (76828222:ℤ) ≡ 75497088*b [ZMOD (d:ℤ)] :=
      Int.modEq_iff_dvd.mpr (tangent v w).2
    exact i.symm.trans (Int.ModEq.of_dvd h (by decide))
  refine ⟨z,drop (j.of_isCoprime_of_dvd_left h) ?_⟩
  have k : 96*c ≡ 192*b-145 [ZMOD (d:ℤ)] := by
    apply Int.modEq_iff_dvd.mpr
    rw [show 192*b-145-96*c=line b c by unfold line;ring]
    exact l
  exact (k.trans ((z.mul_left 192).sub (Int.ModEq.refl 145))).trans
    (Int.ModEq.of_dvd h (by decide))

def coeff (b c : ℤ) := 296831*Q c+400896*Q b
def detC (b c : ℤ) := Q b*296831^2-gain b c*coeff b c

theorem remove (v : Hit b c) :
    detC b c*line b c=disc*Q b^3-root b (Q b) (Q c)^2*coeff b c ∧
    detC b c*offset b c=disc*Q b^2*gain b c-296831^2*root b (Q b) (Q c)^2 := by
  have k : 296831^2*line b c=disc*Q b^2+offset b c*coeff b c := by
    rw [← points v];exact norm (Q b) (Q c)
  unfold detC
  constructor
  · linear_combination Q b*k+coeff b c*square_id v
  linear_combination gain b c*k+296831^2*square_id v

end
end A366724.Opal
#print axioms A366724.Opal.drop
#print axioms A366724.Opal.classes
#print axioms A366724.Opal.remove
end

/- OpalRigid -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c x y t e a f : ℤ} {d : ℕ}

theorem reduce (s : disc=(d:ℤ)*e) (l : x=(d:ℤ)*y) (k : (d:ℤ) ∣ t)
    (j : a*x=disc*f-t^2*b) :
    a*y ≡ f*e [ZMOD (d:ℤ)] := by
  obtain ⟨r,u⟩ := k
  rw [l,s,u] at j
  apply Int.modEq_iff_dvd.mpr
  refine ⟨r^2*b,?_⟩
  apply mul_left_cancel₀ (nz_disc s)
  linear_combination -j

theorem qClass (h : b ≡ x [ZMOD t]) : Q b ≡ Q x [ZMOD t] :=
  ((h.pow 2).add h).sub (Int.ModEq.refl _)

theorem gainClass (h : b ≡ x [ZMOD t]) (j : c ≡ y [ZMOD t]) :
    gain b c ≡ gain x y [ZMOD t] ∧ detC b c ≡ detC x y [ZMOD t] := by
  have i : line b c ≡ line x y [ZMOD t] :=
    (((h.mul_left 2).sub j).mul_left 96).sub (Int.ModEq.refl _)
  have a := qClass h
  have f := qClass j
  have z : gain b c ≡ gain x y [ZMOD t] :=
    ((((a.mul_left 4).sub f).mul a).mul
      ((((j.mul_left 2).add (Int.ModEq.refl 1)).mul_left 96).add i)).add (Int.ModEq.refl _)
  exact ⟨z,(a.mul_right _).sub (z.mul ((f.mul_left 296831).add (a.mul_left 400896)))⟩

theorem rigid (v : Hit b c) (w : d=index b c) (s : disc=(d:ℤ)*e)
    (l : line b c=(d:ℤ)*x) (u : offset b c=(d:ℤ)*y) :
    x ≡ alpha*e [ZMOD (d:ℤ)] ∧ y ≡ sigma*e [ZMOD (d:ℤ)] := by
  have h := (full_data v w).1
  obtain ⟨r,t⟩ := classes v w
  obtain ⟨z,k⟩ := gainClass r t
  have p : IsCoprime D (detC beta gamma) := by rw [Int.isCoprime_iff_gcd_eq_one];decide
  have q := p.of_isCoprime_of_dvd_left h
  have a := (tangent v w).1
  obtain ⟨i,j⟩ := remove v
  have m := reduce s l a i
  have n := reduce s u a (b:=(296831:ℤ)^2) (by linear_combination j)
    (a:=detC b c) (f:=Q b^2*gain b c)
  constructor
  · apply drop q
    have g : Q beta^3 ≡ detC beta gamma*alpha [ZMOD (d:ℤ)] := Int.ModEq.of_dvd h (by decide)
    rw [← mul_assoc]
    exact (((k.symm.mul_right x).trans m).trans (((qClass r).pow 3).mul_right e)).trans (g.mul_right e)
  apply drop q
  have g : Q beta^2*gain beta gamma ≡ detC beta gamma*sigma [ZMOD (d:ℤ)] :=
    Int.ModEq.of_dvd h (by decide)
  rw [← mul_assoc]
  exact (((k.symm.mul_right y).trans n).trans ((((qClass r).pow 2).mul z).mul_right e)).trans (g.mul_right e)

end
end A366724.Opal
#print axioms A366724.Opal.reduce
#print axioms A366724.Opal.qClass
#print axioms A366724.Opal.gainClass
#print axioms A366724.Opal.rigid
end

/- OpalSigns -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c : ℤ} {x y n d k : ℕ}
open Cairn (orient)

theorem same (p : (d*k)%4=1) (h : Odd d) :
    (d%4=1 ∧ k%4=1) ∨ (d%4=3 ∧ k%4=3) := by
  rw [Nat.mul_mod] at p
  rcases odd_mod h with t|t <;> rw [t] at p <;> omega

theorem orient_one (a b : ℕ) : (orient a b)^2=1 := by
  unfold orient;split <;> decide

theorem orient_all (p : (d*k)%4=1) (h : Odd d) (a : Odd x) (u : Odd y)
    (f : (d*n+y)%4=0) :
    orient k n*orient d x*parity d x y*orient d k=
    jacobiSym (-1) d*jacobiSym (-1) x*jacobiSym (-1) y := by
  rcases same p h with ⟨r,t⟩|⟨r,t⟩
  · have j : jacobiSym (-1) d=1 := by
      rw [jacobiSym.at_neg_one h,ZMod.χ₄_nat_eq_if_mod_four,Nat.odd_iff.mp h,r];decide
    simp [parity,j,orient,r,t]
  rw [Nat.add_mod,Nat.mul_mod,r] at f
  have z : n%4=y%4 := by omega
  rw [parity,if_neg (by omega : d%4≠1),negM r,jacobiSym.at_neg_one a,
    jacobiSym.at_neg_one u,ZMod.χ₄_nat_eq_if_mod_four,ZMod.χ₄_nat_eq_if_mod_four,
    Nat.odd_iff.mp a,Nat.odd_iff.mp u,orient,orient,orient,r,t,z]
  rcases odd_mod a with i|i <;> rcases odd_mod u with l|l <;> rw [i,l] <;> decide

theorem combine {p a b c u v w r t f : ℤ} (h : p*(a*b)*c=t*(f*u*v)) (s : p^2=1)
    (d : c^2=1) (k : u^2=1) (j : w*v=r) :
    u*a*(w*b)=p*t*r*f*c := by
  calc
    _ = p*c*u*w*(p*(a*b)*c) := by
      linear_combination -u*a*w*b*(c^2*s+d)
    _ = p*t*r*f*c := by
      rw [h]
      linear_combination p*c*t*f*(w*v*k+j)

end
end A366724.Opal
#print axioms A366724.Opal.same
#print axioms A366724.Opal.orient_one
#print axioms A366724.Opal.orient_all
#print axioms A366724.Opal.combine
end

/- OpalLocal -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c : ℤ} {x y n d k : ℕ}
open Cairn (orient)

theorem unitTwo (o : Odd d) : IsCoprime (-2:ℤ) (d:ℤ) := by
  obtain ⟨r,t⟩ := o
  refine ⟨(r:ℤ),1,?_⟩
  rw [t];push_cast;ring

theorem translate (p : (d*k)%4=1) (h : Odd d) (a : Odd x) (u : Odd y)
    (o : Odd n) (f : (d*n+y)%4=0) (cp : d.Coprime k) (l : IsCoprime (d:ℤ) x)
    (j : jacobiSym ((-2:ℤ)*k) n*jacobiSym d x=
       parity d x y*jacobiSym (alpha*((-2:ℤ)*k)) d) :
    jacobiSym (-2) (d*n)*jacobiSym ((d*n:ℕ):ℤ) k=
      jacobiSym (-1) x*jacobiSym (-1) y*jacobiSym (-((x:ℤ)*alpha)) d := by
  have ok : Odd k := Nat.odd_iff.mpr (by rcases same p h with t|t <;> omega)
  let := unit h
  let := unit o
  rw [jacobiSym.mul_right,Nat.cast_mul,jacobiSym.mul_left]
  rw [jacobiSym.mul_left,Cairn.exchange ok o,Cairn.exchange h a,
    jacobiSym.mul_left alpha,jacobiSym.mul_left] at j
  have eq : (orient k n*orient d x)*(jacobiSym (-2) n*jacobiSym n k)*jacobiSym x d=
      parity d x y*(jacobiSym alpha d*jacobiSym (-2) d*jacobiSym k d) := by
    linear_combination j
  have z := combine eq
    (by rw [mul_pow,orient_one,orient_one,mul_one])
    (jacobiSym.sq_one (Int.isCoprime_iff_gcd_eq_one.mp l.symm))
    (jacobiSym.sq_one (Int.isCoprime_iff_gcd_eq_one.mp (unitTwo h)))
    (Cairn.rotate h ok (Cairn.cp cp))
  rw [orient_all p h a u f] at z
  rw [z,show -((x:ℤ)*alpha)=(-1:ℤ)*((x:ℤ)*alpha) by ring,
    jacobiSym.mul_left,jacobiSym.mul_left]
  ring

theorem divisor {e : ℤ} (f : disc=(d:ℤ)*e)
    (w : d*k=7749841153) : e=(-2:ℤ)*k ∧ d.Coprime k := by
  have g : disc=(d:ℤ)*((-2:ℤ)*k) := by
    rw [mul_left_comm,← Nat.cast_mul,w];decide
  have j : Squarefree (7749841153:ℕ) :=
    (Int.squarefree_natAbs.mpr sf).squarefree_of_dvd (by decide)
  rw [← w] at j
  exact ⟨mul_left_cancel₀ (nz_disc f) (f.symm.trans g),(Nat.squarefree_mul_iff.mp j).1⟩

end
end A366724.Opal
#print axioms A366724.Opal.unitTwo
#print axioms A366724.Opal.translate
#print axioms A366724.Opal.divisor
end

/- OpalFormula -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c z G : ℤ} {x y n d k p : ℕ}

def turn : ℤ := 1528825293

theorem start_char (v : Hit b c) (w : d=index b c) (s : d*k=7749841153) :
    jacobiSym (-2) (offset b c).toNat*jacobiSym (offset b c) k=
      jacobiSym (-1) (Q b).toNat*jacobiSym (-1) (Q c).toNat*jacobiSym turn d := by
  obtain ⟨e,n,m,j,l,r,_,i⟩ := (w.symm ▸ all v : rule b c d)
  obtain ⟨a,u⟩ := divisor j s
  have h := (info v).1
  rw [← w] at h
  let x := (Q b).toNat
  let y := (Q c).toNat
  have g : (x:ℤ)=Q b := Int.toNat_of_nonneg (pos v).1.le
  have f : (y:ℤ)=Q c := Int.toNat_of_nonneg (pos v).2.1.le
  have q : Odd x := (Int.odd_coe_nat x).mp (by rw [g];exact q_odd b)
  have t : Odd y := (Int.odd_coe_nat y).mp (by rw [f];exact q_odd c)
  have o : ((d*n:ℕ):ℤ)=mark x y := by rw [Nat.cast_mul,g,f,l]
  have b₀ := (modN t o).1
  have z := (rigid v w j r l).1
  rw [a] at z i
  rw [jacobiSym.mod_left' z] at i
  have cp : IsCoprime (d:ℤ) x := by rw [g];exact cofixed v w
  have m₀ : (d*n+y)%4=0 := by unfold mark at o;omega
  have j₀ := translate (show (d*k)%4=1 by rw [s]) h q t
    (Nat.odd_mul.mp b₀).2 m₀ u cp i
  have t₀ : -((x:ℤ)*alpha) ≡ turn [ZMOD (d:ℤ)] := by
    rw [g,← neg_mul]
    exact (((qClass (classes v w).1).neg).mul_right alpha).trans
      (Int.ModEq.of_dvd (full_data v w).1 (by decide))
  rw [jacobiSym.mod_left' t₀] at j₀
  rw [offset,l,← Nat.cast_mul,Int.toNat_natCast]
  exact j₀

theorem turn_unit (v : Hit b c) (w : d=index b c) : jacobiSym turn d ^ 2=1 := by
  have t : IsCoprime turn D := by rw [Int.isCoprime_iff_gcd_eq_one];decide
  exact jacobiSym.sq_one (Int.isCoprime_iff_gcd_eq_one.mp
    (t.of_isCoprime_of_dvd_right (full_data v w).1))

theorem blend (co : d.Coprime k) (z : ℤ) :
    ∃ G : ℤ, G ≡ turn [ZMOD (d:ℤ)] ∧ G ≡ z [ZMOD (k:ℤ)] := by
  obtain ⟨a,r,s⟩ := Cairn.cp co
  refine ⟨a*d*z+r*k*turn,Int.modEq_iff_dvd.mpr ⟨a*(turn-z),?_⟩,
    Int.modEq_iff_dvd.mpr ⟨r*(z-turn),?_⟩⟩
  · linear_combination -turn*s
  linear_combination -z*s

end
end A366724.Opal
#print axioms A366724.Opal.start_char
#print axioms A366724.Opal.turn_unit
#print axioms A366724.Opal.blend
end

/- OpalBlend -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c z G : ℤ} {x y n d k p : ℕ}

def character (p : ℕ) (u z : ℤ) := if (p:ℤ) ∣ z then u else jacobiSym z p

theorem blend_one {a : ℤ} (h : p.Prime) (j : p ∣ 7749841153)
    (t : jacobiSym turn p=a) (s : d*k=7749841153) (w : d=disc.gcd z)
    (m : G ≡ turn [ZMOD (d:ℤ)]) (l : G ≡ z [ZMOD (k:ℤ)]) :
    jacobiSym G p=character p a z := by
  unfold character
  rw [← s] at j
  split
  · rename_i v
    have c : (p:ℤ) ∣ disc := by
      rw [show disc=(-2:ℤ)*((7749841153:ℕ):ℤ) by decide,← s]
      exact dvd_mul_of_dvd_right (Int.natCast_dvd_natCast.mpr j) _
    have pd : p∣d := w.symm ▸ Int.dvd_gcd c v
    rw [jacobiSym.mod_left' (Int.ModEq.of_dvd (Int.natCast_dvd_natCast.mpr pd) m),t]
  rename_i v
  have pd : ¬p∣d := by
    intro i
    apply v
    rw [w] at i
    exact (Int.natCast_dvd_natCast.mpr i).trans (Int.gcd_dvd_right _ _)
  exact jacobiSym.mod_left' (Int.ModEq.of_dvd
    (Int.natCast_dvd_natCast.mpr ((h.dvd_mul.mp j).resolve_left pd)) l)

def product (z : ℤ) :=
  character 17 (-1) z * character 1447 (-1) z * character 315047 1 z

set_option maxHeartbeats 500000 in
theorem three (s : d*k=7749841153) (w : d=disc.gcd z) (co : d.Coprime k) :
    product z=jacobiSym turn d*jacobiSym z k := by
  obtain ⟨G,m,l⟩ := blend co z
  have f := blend_one (a:=(-1:ℤ)) (by decide : Nat.Prime 17) (by decide)
    (by unfold turn;norm_num) s w m l
  have g := blend_one (a:=(-1:ℤ)) (by norm_num : Nat.Prime 1447) (by decide)
    (by unfold turn;norm_num) s w m l
  have r := blend_one (a:=(1:ℤ)) (by norm_num : Nat.Prime 315047) (by decide)
    (by unfold turn;norm_num) s w m l
  have j : Odd (d*k) := by rw [s];decide
  let := unit (Nat.odd_mul.mp j).1
  let := unit (Nat.odd_mul.mp j).2
  rw [product,← f,← g,← r,← jacobiSym.mul_right,← jacobiSym.mul_right,
    show 17*1447*315047=d*k by rw [s],jacobiSym.mul_right G d,
    jacobiSym.mod_left' m,jacobiSym.mod_left' l]

end
end A366724.Opal
#print axioms A366724.Opal.blend_one
#print axioms A366724.Opal.three
end

/- OpalTest -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c z G : ℤ} {x y n d k p : ℕ}

def want (x y : ℤ) : ℤ := (if x%4=1 then -1 else 1)*(if y%8=1 ∨ y%8=7 then 1 else -1)

theorem low_sign (a : Odd x) (u : Odd y) (l : (n:ℤ)=mark x y) :
    jacobiSym (-1) x*jacobiSym (-1) y=jacobiSym (-2) n*want x y := by
  obtain ⟨o,_⟩ := modN u l
  have q := Nat.odd_iff.mp u
  rw [jacobiSym.mod_right (-2) o,show 4*Int.natAbs (-2)=8 by decide,
    jacobiSym.at_neg_one a,jacobiSym.at_neg_one u,ZMod.χ₄_nat_eq_if_mod_four,
    ZMod.χ₄_nat_eq_if_mod_four,Nat.odd_iff.mp a,q]
  unfold mark at l
  have i : (x:ℤ)%4=(x%4:ℕ) := by omega
  have j : (y:ℤ)%8=(y%8:ℕ) := by omega
  have k : y%4=y%8%4 := by omega
  have f : n%8=8-y%8 := by omega
  unfold want
  rw [i,j,k,f]
  rcases odd_mod a with t|t <;>
    rcases (show y%8=1 ∨ y%8=3 ∨ y%8=5 ∨ y%8=7 by omega) with s|s|s|s <;>
    rw [t,s] <;> norm_num

theorem local_rule (v : Hit b c) : product (offset b c)=want (Q b) (Q c) := by
  obtain ⟨k,s⟩ := (info v).2
  let d := index b c
  have l : d*k=7749841153 := s.symm
  obtain ⟨e,_,_,j,_⟩ := all v
  have u := (divisor j l).2
  have a := start_char v rfl l
  have f := turn_unit v rfl
  have i := Int.toNat_of_nonneg (pos v).1.le
  have m := Int.toNat_of_nonneg (pos v).2.1.le
  have o : ((offset b c).toNat:ℤ)=mark (Q b).toNat (Q c).toNat := by
    rw [i,m];exact Int.toNat_of_nonneg (pos v).2.2.2.le
  have p : Odd (Q b).toNat := (Int.odd_coe_nat _).mp (by rw [i];exact q_odd b)
  have q : Odd (Q c).toNat := (Int.odd_coe_nat _).mp (by rw [m];exact q_odd c)
  rw [low_sign p q o,i,m] at a
  have g := jacobiSym.sq_one (Int.isCoprime_iff_gcd_eq_one.mp (unitTwo (modN q o).1))
  have g₀ : jacobiSym (-2) (offset b c).toNat ≠ 0 := by
    intro t;rw [t] at g;norm_num at g
  rw [three l (show d=disc.gcd (offset b c) by rfl) u]
  apply mul_left_cancel₀ g₀
  unfold d
  linear_combination jacobiSym turn (index b c)*a+
    jacobiSym (-2) (offset b c).toNat*want (Q b) (Q c)*f

end
end A366724.Opal
#print axioms A366724.Opal.low_sign
#print axioms A366724.Opal.local_rule
end
