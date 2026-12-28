import OpalCore

/- OpalOdd -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {a b c x y t z e f M N : ℤ} {d : ℕ}

theorem sf : Squarefree disc := by
  rw [← Int.squarefree_natAbs,show disc.natAbs=2*17*1447*315047 by decide]
  have f (p : ℕ) (u : Nat.Prime p) : Squarefree p := (Nat.prime_iff.mp u).irreducible.squarefree
  simp only [Nat.squarefree_mul_iff]
  exact ⟨by decide,⟨by decide,⟨by decide,f _ (by decide),f _ (by decide)⟩,
    f _ (by norm_num)⟩,f _ (by norm_num)⟩

theorem split_disc (N : ℤ) : ∃ e n : ℤ, disc=(disc.gcd N:ℤ)*e ∧
    N=(disc.gcd N:ℤ)*n ∧ IsCoprime e N := by
  let d := disc.gcd N
  obtain ⟨e,s⟩ := Int.gcd_dvd_left disc N
  obtain ⟨n,f⟩ := Int.gcd_dvd_right disc N
  have l : 0 < d := Int.gcd_pos_of_ne_zero_left _ (by decide)
  have g : IsCoprime e n := by
    rw [Int.isCoprime_iff_gcd_eq_one]
    apply Nat.eq_of_mul_eq_mul_left l
    calc
      d*e.gcd n = ((d:ℤ)*e).gcd (d*n) := by rw [Int.gcd_mul_left,Int.natAbs_natCast]
      _ = d*1 := by change ((disc.gcd N:ℤ)*e).gcd ((disc.gcd N:ℤ)*n)=_;rw [← s,← f,mul_one]
  have co : IsCoprime e (d:ℤ) := by
    have h := Int.squarefree_natAbs.mpr sf
    rw [s,Int.natAbs_mul,Int.natAbs_natCast] at h
    rw [Int.isCoprime_iff_nat_coprime,Int.natAbs_natCast]
    exact (Nat.squarefree_mul_iff.mp h).1.symm
  refine ⟨e,n,s,f,?_⟩
  conv_rhs => rw [f]
  exact co.mul_right g

theorem divides (s : disc=(d:ℤ)*e) (l : mark x y=(d:ℤ)*N) :
    (d:ℤ) ∣ H x y ∧ (d:ℤ) ∣ 400896*y-2*296831*x := by
  have co : IsCoprime disc (296831:ℤ) := by rw [Int.isCoprime_iff_gcd_eq_one];decide
  rw [s] at co
  have cp := co.of_mul_left_left
  constructor
  · apply (cp.pow_right (n:=2)).dvd_of_dvd_mul_left
    rw [norm,s,l]
    exact ⟨e*x^2+N*(296831*y+400896*x),by ring⟩
  apply cp.dvd_of_dvd_mul_left
  refine ⟨400896*N+e*x,?_⟩
  rw [show 296831*(400896*y-2*296831*x)=400896*mark x y+disc*x by
    unfold mark disc;ring,l,s]
  ring

end
end A366724.Opal
#print axioms A366724.Opal.sf
#print axioms A366724.Opal.split_disc
#print axioms A366724.Opal.divides
end

/- OpalReduced -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {a b c x y t z e f M N : ℤ} {d : ℕ}

theorem nz_disc (s : disc=(d:ℤ)*e) : (d:ℤ) ≠ 0 := by
  intro h;rw [h,zero_mul] at s;exact (by decide : disc≠0) s

theorem mainNorm (s : disc=(d:ℤ)*e) (l : mark x y=(d:ℤ)*N) (u : H x y=(d:ℤ)*M) :
    296831^2*M=e*x^2+N*(296831*y+400896*x) := by
  apply mul_left_cancel₀ (nz_disc s)
  have h := norm x y
  rw [l,u,s] at h
  linear_combination h

theorem reducedNorm (s : disc=(d:ℤ)*e) (l : mark x y=(d:ℤ)*N) (u : H x y=(d:ℤ)*M) :
    ∃ r : ℤ, r^2-e*M=2*N^2 := by
  obtain ⟨r,j⟩ := (divides s l).2
  refine ⟨r,?_⟩
  apply mul_left_cancel₀ (pow_ne_zero 2 (nz_disc s))
  have h := square_norm x y
  rw [l,u,s,j] at h
  linear_combination h

theorem reducedRoot (s : disc=(d:ℤ)*e) (l : mark x y=(d:ℤ)*N) (u : H x y=(d:ℤ)*M)
    (k : H x y ∣ z^2+x*mark x y) :
    ∃ r t : ℤ, z=(d:ℤ)*r ∧ (d:ℤ)*r^2+x*N=M*t := by
  rw [u,l] at k
  obtain ⟨t,g⟩ := k
  have f : Squarefree (d:ℤ) := sf.squarefree_of_dvd ⟨_,s⟩
  have j : (d:ℤ) ∣ z^2 := ⟨M*t-x*N,by linear_combination g⟩
  obtain ⟨r,a⟩ := (f.dvd_pow_iff_dvd (by decide : 2≠0)).mp j
  refine ⟨r,t,a,?_⟩
  apply mul_left_cancel₀ (nz_disc s)
  rw [a] at g
  linear_combination g

theorem pair_coprime (s : disc=(d:ℤ)*e) (l : mark x y=(d:ℤ)*N) (u : H x y=(d:ℤ)*M)
    (k : H x y ∣ z^2+x*mark x y) (h : IsCoprime x y) (a : IsCoprime e (mark x y)) :
    IsCoprime x (H x y) ∧ IsCoprime M (mark x y) := by
  have c : IsCoprime (H x y) x := by
    apply IsCoprime.of_add_mul_left_left (z:=2*x)
    rw [H,show y^2-2*x^2+x*(2*x)=y^2 by ring]
    exact h.symm.pow_left
  refine ⟨c.symm,?_⟩
  rw [u] at c
  rw [l] at a ⊢
  have j := mainNorm s l u
  obtain ⟨r,t,_,q⟩ := reducedRoot s l u k
  apply IsCoprime.mul_right
  · apply Cairn.preserve (c.of_mul_left_right.symm.pow_left (m:=3)) a.of_mul_right_left
      (T:=296831^2*x-t*(296831*y+400896*x)) (Z:=r^2*(296831*y+400896*x))
    linear_combination -x*j-(296831*y+400896*x)*q
  apply Cairn.preserve (c.of_mul_left_right.symm.pow_left (m:=2)) a.of_mul_right_right
    (T:=296831^2) (Z:= -(296831*y+400896*x))
  linear_combination -j

end
end A366724.Opal
#print axioms A366724.Opal.mainNorm
#print axioms A366724.Opal.reducedNorm
#print axioms A366724.Opal.reducedRoot
#print axioms A366724.Opal.pair_coprime
end

/- OpalOrient -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c e z : ℤ} {x y n m d N M h : ℕ}

def parity (d x y : ℕ) := if d%4=1 then jacobiSym (-1) x*jacobiSym (-1) y else 1

theorem forward (h : Odd x) (u : m%4=1) : jacobiSym x m=jacobiSym m x := by
  have l : Odd m := Nat.odd_iff.mpr (by omega)
  rw [Cairn.exchange h l,Cairn.orient,u]
  simp

theorem symbols (g : Odd x) (o : Odd N) (w : Odd d) (hl : (d*m)%4=3)
    (f : jacobiSym (-1) N= -jacobiSym (-1) y)
    (k : jacobiSym ((-1:ℤ)*x*N) m=1) :
    parity d x y*(jacobiSym m x*jacobiSym m N)=1 := by
  rw [jacobiSym.mul_left,jacobiSym.mul_left] at k
  rw [Nat.mul_mod] at hl
  rcases odd_mod w with t|t
  · rw [t,one_mul,Nat.mod_mod] at hl
    rw [negM hl,flip g hl,flip o hl,f] at k
    rw [parity,if_pos t]
    linear_combination k
  have i : m%4=1 := by rw [t] at hl;omega
  have l : jacobiSym (-1) m=1 := by
    rw [jacobiSym.at_neg_one (Nat.odd_iff.mpr (by omega : m%2=1)),
      ZMod.χ₄_nat_eq_if_mod_four,i]
    split <;> omega
  rw [l,forward g i,forward o i] at k
  rw [parity,if_neg (by omega : d%4≠1)]
  linear_combination k

theorem merge {A B C D E F : ℤ} (p : A*B=1) (q : C*D=1)
    (r : E*(B*(F*D))=1) : C*A=E*F := by
  linear_combination E*F*C*D*p+E*F*q-C*A*r

theorem direct (g : Odd x) (o : Odd N) (w : Odd d) (hl : (d*m)%4=3)
    (f : jacobiSym (-1) N= -jacobiSym (-1) y)
    (k : jacobiSym ((-1:ℤ)*x*N) m=1) (e₀ : N=d*n)
    (p : jacobiSym ((d:ℤ)*m) x=1) (q : jacobiSym (e*m) n=1) :
    jacobiSym e n*jacobiSym d x=parity d x y*jacobiSym m d := by
  have r := symbols g o w hl f k
  rw [e₀] at o
  let := unit w
  let := unit (Nat.odd_mul.mp o).2
  rw [e₀,jacobiSym.mul_right] at r
  rw [jacobiSym.mul_left] at p q
  exact merge p q r

end
end A366724.Opal
#print axioms A366724.Opal.forward
#print axioms A366724.Opal.symbols
#print axioms A366724.Opal.merge
#print axioms A366724.Opal.direct
end

/- OpalPrimitive -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c e z : ℤ} {x y n m d N M h : ℕ}

theorem primitive (g : Odd x) (t : Odd y) (s : disc=(d:ℤ)*e)
    (l : mark x y=(d:ℤ)*n) (u : H x y=(d:ℤ)*m) (h : x.Coprime y)
    (k : H x y ∣ z^2+(x:ℤ)*mark x y) (a : IsCoprime e (mark x y)) :
    IsCoprime (m:ℤ) d ∧ jacobiSym e n*jacobiSym d x=parity d x y*jacobiSym m d := by
  obtain ⟨p,q⟩ := pair_coprime s l u k (Cairn.cp h) a
  have r : ((d*n:ℕ):ℤ)=mark x y := by rw [Nat.cast_mul,l]
  have w : ((d*m:ℕ):ℤ)=H x y := by rw [Nat.cast_mul,u]
  obtain ⟨o,f⟩ := modN t r
  have i := modM g t w
  rw [l] at q a
  refine ⟨q.of_mul_right_left,direct g o (Nat.odd_mul.mp o).1 i f ?_ rfl ?_ ?_⟩
  · rw [u] at p
    have cp := p.of_mul_right_right.neg_left.mul_left q.symm
    rw [neg_one_mul,Nat.cast_mul]
    apply sq_char cp (z:=z)
    rw [neg_mul,sub_neg_eq_add]
    rw [u,l] at k
    exact dvd_trans (dvd_mul_left _ _) k
  · rw [← u]
    apply sq_char p.symm (z:=y)
    rw [H]
    exact ⟨2*x,by ring⟩
  obtain ⟨r,j⟩ := reducedNorm s l u
  apply sq_char (a.of_mul_right_right.mul_left q.of_mul_right_right) (z:=r)
  rw [j]
  exact ⟨2*n,by ring⟩

theorem cancel (h₀ : Odd h) (x₀ : Odd x) (y₀ : Odd y) (n₀ : Odd n)
    (s : disc=(d:ℤ)*e) (w : jacobiSym disc h=1) (co : IsCoprime (h:ℤ) d)
    (t : jacobiSym e n*jacobiSym d x=parity d x y*jacobiSym m d) :
    jacobiSym e (h*n)*jacobiSym d (h*x)=parity d (h*x) (h*y)*jacobiSym ((h:ℤ)^2*m) d := by
  let := unit h₀
  let := unit x₀
  let := unit n₀
  rw [s,jacobiSym.mul_left] at w
  have u : parity d (h*x) (h*y)=parity d x y := by
    unfold parity;rw [sign_mul h₀ x₀ y₀]
  rw [u,jacobiSym.mul_left,jacobiSym.sq_one' (Int.isCoprime_iff_gcd_eq_one.mp co),
    one_mul,jacobiSym.mul_right,jacobiSym.mul_right]
  linear_combination jacobiSym e n*jacobiSym d x*w+t

end
end A366724.Opal
#print axioms A366724.Opal.primitive
#print axioms A366724.Opal.cancel
end

/- OpalLifting -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c e z : ℤ} {x y n m d N M h : ℕ}

theorem smallCommon (v : Hit b c) (f : Q b=(h:ℤ)*x) (g : Q c=(h:ℤ)*y)
    (o : Odd h) : IsCoprime disc (h:ℤ) := by
  have l : (h:ℤ) ∣ line b c := ⟨(h:ℤ)*H x y,by rw [scaled v f g];ring⟩
  have i := height_gcd ⟨_,f⟩ ⟨_,g⟩ l
  have t : IsCoprime (h:ℤ) 2 := by
    obtain ⟨r,a⟩ := o
    refine ⟨1,-r,?_⟩
    rw [a];push_cast;ring
  have w : (h:ℤ) ∣ 16678596865 := t.dvd_of_dvd_mul_left i
  have co : IsCoprime disc 16678596865 := by rw [Int.isCoprime_iff_gcd_eq_one];decide
  exact co.of_isCoprime_of_dvd_right w

theorem extract {d : ℕ} {j : ℤ} (l : 0<j) (t : (d:ℤ) ∣ j) : ∃ n : ℕ, j=(d:ℤ)*n := by
  obtain ⟨r,k⟩ := t
  have f : 0 < r := pos_of_mul_pos_right (show 0<(d:ℤ)*r by rwa [← k]) (by positivity)
  exact ⟨r.toNat,by rw [Int.toNat_of_nonneg f.le,k]⟩

def rule (b c : ℤ) (d : ℕ) := ∃ (e : ℤ) (N : ℕ) (M : ℤ), disc=(d:ℤ)*e ∧
   mark (Q b) (Q c)=(d:ℤ)*N ∧ line b c=(d:ℤ)*M ∧ IsCoprime M d ∧
   jacobiSym e N*jacobiSym d (Q b).toNat=
    parity d (Q b).toNat (Q c).toNat*jacobiSym M d

theorem lifting (v : Hit b c) (f : Q b=(h:ℤ)*x) (g : Q c=(h:ℤ)*y)
    (co : x.Coprime y) (s : disc=(d:ℤ)*e) (l : (d:ℤ) ∣ mark (Q b) (Q c))
    (a : IsCoprime e (mark (Q b) (Q c))) : rule b c d := by
  obtain ⟨_,_,k,t⟩ := pos v
  have r := q_odd b
  have w := q_odd c
  rw [f,Int.odd_mul,Int.odd_coe_nat,Int.odd_coe_nat] at r
  rw [g,Int.odd_mul,Int.odd_coe_nat,Int.odd_coe_nat] at w
  have h₀ : 0 < (h:ℤ) := by have := Nat.odd_iff.mp r.1;omega
  have ih := smallCommon v f g r.1
  have hd := ih.of_isCoprime_of_dvd_left (show (d:ℤ) ∣ disc from ⟨_,s⟩)
  rw [f,g,mark_mul] at t l a
  rw [points v,scaled v f g] at k
  obtain ⟨n,j⟩ := extract (pos_of_mul_pos_right t h₀.le) (hd.dvd_of_dvd_mul_left l)
  obtain ⟨m,i⟩ := extract (pos_of_mul_pos_right k (sq_nonneg _)) (divides s j).1
  obtain ⟨o,sig⟩ := primitive r.2 w.2 s j i co (primary v f g) a.of_mul_right_right
  have u := (modN w.2 (show ((d*n:ℕ):ℤ)=mark x y by rw [Nat.cast_mul,j])).1
  refine ⟨e,h*n,(h:ℤ)^2*m,s,?_,?_,(hd.symm.pow_left).mul_left o,?_⟩
  · rw [f,g,mark_mul,j,Nat.cast_mul];ring
  · rw [scaled v f g,i];ring
  rw [f,g,← Nat.cast_mul,← Nat.cast_mul]
  simp only [Int.toNat_natCast]
  exact cancel r.1 r.2 w.2 (Nat.odd_mul.mp u).2 s
    (sq_char ih (common v f g)) hd.symm sig

end
end A366724.Opal
#print axioms A366724.Opal.smallCommon
#print axioms A366724.Opal.extract
#print axioms A366724.Opal.lifting
end

/- OpalGeneral -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c e z : ℤ} {x y n m d N M h : ℕ}

def offset (b c : ℤ) := mark (Q b) (Q c)
def index (b c : ℤ) := disc.gcd (offset b c)

theorem all (v : Hit b c) : rule b c (index b c) := by
  let X := (Q b).toNat
  let Y := (Q c).toNat
  have f : (X:ℤ)=Q b := Int.toNat_of_nonneg (pos v).1.le
  have g : (Y:ℤ)=Q c := Int.toNat_of_nonneg (pos v).2.1.le
  have posX : 0<X := by have := (pos v).1;omega
  have a := Nat.gcd_pos_of_pos_left Y posX
  obtain ⟨e,n,s,k,t⟩ := split_disc (offset b c)
  refine lifting (h:=X.gcd Y) v ?_ ?_ (Nat.coprime_div_gcd_div_gcd a) s ⟨_,k⟩ t
  · rw [← f,← Nat.cast_mul,Nat.mul_div_cancel' (Nat.gcd_dvd_left X Y)]
  rw [← g,← Nat.cast_mul,Nat.mul_div_cancel' (Nat.gcd_dvd_right X Y)]

theorem info (v : Hit b c) : Odd (index b c) ∧ index b c ∣ 17*1447*315047 := by
  obtain ⟨e,n,m,s,l,_,_,_⟩ := all v
  have o : Odd (offset b c) := by
    have h := q_odd c
    rw [Int.odd_iff] at h ⊢
    unfold offset mark;omega
  unfold offset at o
  rw [l,Int.odd_mul,Int.odd_coe_nat] at o
  have co : (index b c).Coprime 2 := by
    refine (Nat.prime_two.coprime_iff_not_dvd.mpr ?_).symm
    have := Nat.odd_iff.mp o.1
    omega
  refine ⟨o.1,co.dvd_of_dvd_mul_left ?_⟩
  change index b c ∣ disc.natAbs
  exact Int.natCast_dvd_natCast.mp (by
    rw [Int.natCast_natAbs,dvd_abs]
    exact ⟨_,s⟩)

end
end A366724.Opal
#print axioms A366724.Opal.all
#print axioms A366724.Opal.info
end
