import CloverAll

/- AlderZero -/
section
namespace A366724.Alder
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}

theorem fixed (h : coord T=tx d) : ¬singular (0:ZMod 2) T := by
  intro q
  have i := point_coord (h ▸ q.2 : along (0:ZMod 2) (tx d))
  exact (show ∀ x : ZMod 2, 261-8*x^2 ≠ 9*0 by decide) _ i

theorem zero_index (h : Odd d) : Node d (0:ZMod 2) := by
  have w : (d:ZMod 2)=1 := by
    obtain ⟨l,rfl⟩ := h
    push_cast
    rw [show (2:ZMod 2)=0 by decide,zero_mul,zero_add]
  constructor <;> simp only [Hinge.a,Hinge.b] <;> push_cast <;> rw [w] <;> decide

theorem filter32 : ∀ x y : ZMod 32, 16*x=16 → 8*y=0 →
    (y^2-a x)^2-8*b x*y=16 ∧ 4*rhs x y=0 := by decide +kernel

theorem coefficients (h : Odd d) (f : 4∣u) :
    ((↑((u^2-a d)^2-8*b d*u:ℤ):ZMod 32)=16) ∧
      ((↑(4*rhs d u):ZMod 32)=0) := by
  have i : 16*(d:ZMod 32)=16 := by
    obtain ⟨j,rfl⟩ := h
    push_cast
    rw [mul_add,← mul_assoc,show (16:ZMod 32)*2=0 by decide]
    ring
  have j : 8*(u:ZMod 32)=0 := by
    obtain ⟨k,rfl⟩ := f
    push_cast
    rw [← mul_assoc,show (8:ZMod 32)*4=0 by decide,zero_mul]
  have y := filter32 _ _ i j
  unfold rhs Hinge.a Hinge.b at y ⊢
  push_cast;exact y

end
end A366724.Alder
#print axioms A366724.Alder.fixed
#print axioms A366724.Alder.zero_index
#print axioms A366724.Alder.filter32
#print axioms A366724.Alder.coefficients
end

/- AlderChord -/
section
namespace A366724.Alder
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}

theorem even (g : 480<d) (h : Odd d) (l : 4∣k) (n : R≠0) (v : coord R=(k:ℚ)) :
    singular (0:ZMod 2) R ∧ ¬singular (0:ZMod 2) (R+R) := by
  refine ⟨⟨n,?_⟩,?_⟩
  · rw [along,v,Rat.num_intCast,zero_mul]
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd k 2).mpr (by change (2:ℤ) ∣ k;omega)
  intro f
  obtain ⟨P,z,i,j⟩ := recover g f.1
  have m : (P.u:ZMod 2)=0*P.v := by rw [i,j,Int.cast_natCast];exact f.2
  have e := coord_nonzero P.cop m
  have y : Yarrow.dup d P.X (k:ℚ) := by
    rw [z,← v]
    obtain ⟨x,y,b,rfl⟩ := real_affine g n
    exact real_twice g b
  have p : 4*rhs d k*P.u=((k^2-a d)^2-8*b d*k)*P.v := by
    have i₁ : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
    rw [Yarrow.dup,Base.X,← mul_div_assoc,div_eq_iff i₁] at y
    unfold rhs a b at y ⊢
    exact_mod_cast y
  obtain ⟨u,w⟩ := coefficients h l
  have t := congrArg (Int.cast (R:=ZMod 32)) p
  rw [Int.cast_mul,Int.cast_mul _ P.v,u,w,zero_mul] at t
  have r := (ZMod.intCast_zmod_eq_zero_iff_dvd (16*P.v) 32).mp
    (by push_cast;exact t.symm)
  change (32:ℤ) ∣ 16*P.v at r
  exact e ((ZMod.intCast_zmod_eq_zero_iff_dvd P.v 2).mpr (by change (2:ℤ)∣P.v;omega))

theorem chord_free {a : ℤ} (g : 480<d) (h : Odd d) (k : coord T=tx d)
    (b : coord T<0) (n : R-T≠0) (v : coord (R-T)=chord d u a)
    (f : Preimage d (chord d u a)) : LinearIndependent ℤ ![R,T] := by
  have e := gated g f
  have q : 4∣chord d u a := by
    obtain ⟨t,l⟩ := h
    unfold gate at e;omega
  obtain ⟨z,w⟩ := even g h q n v
  have j := zero_index h
  have y := fixed k
  have o := j.sum g z y
  rw [sub_add_cancel] at o
  have i := j.away g w (j.away g y y)
  rw [show R-T+(R-T)+(T+T)=R+R by abel] at i
  apply LinearIndependent.pair_iff.mpr
  intro x s l
  have a := j.separate g b y o i s (-x) (by
    rw [neg_zsmul];exact eq_neg_of_add_eq_zero_right l)
  exact ⟨neg_eq_zero.mp a.2,a.1⟩

end
end A366724.Alder
#print axioms A366724.Alder.even
#print axioms A366724.Alder.chord_free
end

/- AlderPrime -/
section
namespace A366724.Alder
open Finset Hinge Yarrow Nettle Sorrel Clover
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}

theorem odd_case {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1)
    (o : Odd d) : Twin d := by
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
  by_cases r : Half (P-T)
  case neg => exact Nettle.free g (l.trans w) w r
  have z₀ : P-T≠0 := sub_ne_zero.mpr (fun j ↦ l.ne (congrArg coord j))
  have v₀ : coord (P-T)=chord d u a := by
    unfold P T
    rw [sub_eq_add_neg,real_negate]
    have nt : (-ty d)^2=rhs (d:ℚ) (tx d) := by rw [neg_sq];exact fixed_on d
    exact (real_addition g p nt l.ne).trans (line g b e)
  exact chord_free g o rfl w z₀ v₀ (integral_preimage g z₀ r v₀)

theorem physical {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1)
    (h : d%4≠2) : Twin d := by
  rcases Int.even_or_odd d with y|y
  · rcases necessary g i f with k|⟨_,w,_⟩
    · exact k
    unfold allowed at w
    obtain ⟨j,r⟩ := y
    omega
  exact odd_case g i f y

theorem jump {a : ℤ} (p : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000<2*u+d) (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d))
    (s : d%4≠2) : Twin d := by
  have f : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  have z := (Nettle.general p i j (by decide) (by omega) f).1
  rw [one_mul] at z
  exact physical z i f s

end
end A366724.Alder
#print axioms A366724.Alder.odd_case
#print axioms A366724.Alder.physical
#print axioms A366724.Alder.jump
end
