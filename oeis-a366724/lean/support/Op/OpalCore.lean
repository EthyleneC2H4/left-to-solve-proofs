import CairnFinal

/- OpalBase -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {x y b c X Y T U D h t z a d : ℤ} {n m p q k : ℕ}

def Q (x : ℤ) := x^2+x-7
def W (x : ℤ) := Q x^2+96*x-145
def H (x y : ℤ) := y^2-2*x^2
def line (b c : ℤ) := 96*(2*b-c)-145
def mark (x y : ℤ) := 296831*y-400896*x
def root (b x y : ℤ) := (384*b-194)*x-48*(2*b+1)*y
def disc : ℤ := -15499682306

def Hit (b c : ℤ) := 10 ≤ b ∧ b<c ∧ W c=2*W b

theorem points (v : Hit b c) : H (Q b) (Q c)=line b c := by
  unfold H line;have f := v.2.2;unfold W at f
  linear_combination f

theorem height (v : Hit b c) : c ≤ 2*b-2 := by
  by_contra! q
  obtain ⟨s,i,f⟩ := exists_nonneg_add_of_le v.1
  obtain ⟨u,j,k⟩ := exists_nonneg_add_of_le (show 2*b-1 ≤ c by omega)
  rw [← f] at k
  have z : 0<W c-2*W b := by
    rw [← k,← f]
    unfold W Q
    ring_nf
    positivity
  rw [v.2.2] at z
  omega

theorem pos (v : Hit b c) :
    0<Q b ∧ 0<Q c ∧ 0<H (Q b) (Q c) ∧ 0<mark (Q b) (Q c) := by
  have k := v.1
  have l := v.2.1
  have a : 0<Q b := by unfold Q;nlinarith
  have d : 0<Q c := by unfold Q;nlinarith
  have r : 0 < H (Q b) (Q c) := by rw [points v];unfold line;have := height v;omega
  refine ⟨a,d,r,?_⟩
  unfold mark
  apply sub_pos.mpr
  by_contra! t
  unfold H at r
  linarith only [r,sq_nonneg (Q b),pow_le_pow_left₀ (by positivity) t 2]

theorem q_odd (b : ℤ) : Odd (Q b) := by
  unfold Q
  rw [Int.odd_iff,Int.sub_emod,Int.add_emod,pow_two,Int.mul_emod]
  rcases show b%2=0 ∨ b%2=1 by omega with a|a <;> rw [a] <;> decide

theorem linear (b c x y : ℤ) :
    root b x y^2+x*mark x y =
    (4*x-y)*(x*(96*(2*c+1)*line b c+line b c^2)+9216*(x*Q c-y*Q b))+
    66816*H x y := by
  unfold root mark line H Q
  ring

theorem scaled (v : Hit b c) (f : Q b=h*x) (g : Q c=h*y) :
    line b c=h^2*H x y := by
  rw [← points v,f,g]
  unfold H
  ring

theorem primary (v : Hit b c) (f : Q b=h*x) (g : Q c=h*y) :
    H x y ∣ root b x y^2+x*mark x y := by
  rw [linear,scaled v f g,f,g]
  refine ⟨(4*x-y)*x*h^2*(96*(2*c+1)+h^2*H x y)+66816,?_⟩
  ring

end
end A366724.Opal
#print axioms A366724.Opal.points
#print axioms A366724.Opal.height
#print axioms A366724.Opal.pos
#print axioms A366724.Opal.q_odd
#print axioms A366724.Opal.linear
#print axioms A366724.Opal.primary
end

/- OpalSymbol -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {X Y T U D h t z a d b c : ℤ} {x y n m p q k : ℕ}

theorem sq_char (h : IsCoprime a (n:ℤ)) (d : (n:ℤ) ∣ z^2-a) :
    jacobiSym a n=1 := by
  have s : IsCoprime z (n:ℤ) := by
    have e : IsCoprime (z^2) (n:ℤ) := by
      obtain ⟨t,e⟩ := d
      rw [show z^2=a+n*t by linear_combination e]
      exact h.add_mul_left_left t
    rw [pow_two] at e
    exact e.of_mul_left_left
  rw [← Cairn.mod d,jacobiSym.sq_one' (Int.isCoprime_iff_gcd_eq_one.mp s)]

theorem odd_mod (h : Odd n) : n%4=1 ∨ n%4=3 := by
  rw [Nat.odd_iff] at h
  omega

theorem flip (h : Odd n) (u : m%4=3) :
    jacobiSym n m=jacobiSym (-1) n*jacobiSym m n := by
  have l : Odd m := Nat.odd_iff.mpr (by omega)
  rw [Cairn.exchange h l,jacobiSym.at_neg_one h,ZMod.χ₄_nat_eq_if_mod_four,
    Nat.odd_iff.mp h,Cairn.orient,u]
  rcases odd_mod h with z|z <;> simp [z]

theorem modM (h : Odd x) (g : Odd y) (v : (m:ℤ)=H x y) : m%4=3 := by
  obtain ⟨r,f⟩ := h
  obtain ⟨s,k⟩ := g
  rw [f,k,H] at v
  push_cast at v
  ring_nf at v
  omega

theorem modN (g : Odd y) (v : (n:ℤ)=mark x y) :
    Odd n ∧ jacobiSym (-1) n= -jacobiSym (-1) y := by
  unfold mark at v
  have c := Nat.odd_iff.mp g
  have a : Odd n := Nat.odd_iff.mpr (by omega)
  refine ⟨a,?_⟩
  rw [jacobiSym.at_neg_one g,jacobiSym.at_neg_one a,ZMod.χ₄_nat_eq_if_mod_four,
    ZMod.χ₄_nat_eq_if_mod_four,c,Nat.odd_iff.mp a]
  split_ifs <;> omega

theorem negM (h : m%4=3) : jacobiSym (-1) m= -1 := by
  have s : Odd m := Nat.odd_iff.mpr (by omega)
  rw [jacobiSym.at_neg_one s,ZMod.χ₄_nat_eq_if_mod_four,Nat.odd_iff.mp s,h]
  decide

theorem norm (X Y : ℤ) :
    296831^2*H X Y=disc*X^2+mark X Y*(296831*Y+400896*X) := by
  unfold H disc mark;ring

theorem square_norm (X Y : ℤ) :
    (400896*Y-2*296831*X)^2-disc*H X Y=2*mark X Y^2 := by
  unfold H disc mark;ring

end
end A366724.Opal
#print axioms A366724.Opal.sq_char
#print axioms A366724.Opal.flip
#print axioms A366724.Opal.modM
#print axioms A366724.Opal.modN
#print axioms A366724.Opal.norm
#print axioms A366724.Opal.square_norm
end

/- OpalPair -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {X Y T U D h t z a d b c : ℤ} {x y n m p q k : ℕ}

theorem joint (u : (m:ℤ)=H x y) (l : (n:ℤ)=mark x y)
    (cp : IsCoprime (x:ℤ) (y:ℤ)) (d : IsCoprime disc (n:ℤ)) :
    IsCoprime (x:ℤ) (m:ℤ) ∧ IsCoprime (m:ℤ) (n:ℤ) := by
  have t : IsCoprime (m:ℤ) (x:ℤ) := by
    apply IsCoprime.of_add_mul_left_left (z:=2*(x:ℤ))
    rw [u,H,show (y:ℤ)^2-2*x^2+x*(2*x)=(y:ℤ)^2 by ring]
    exact cp.symm.pow_left
  refine ⟨t.symm,?_⟩
  apply Cairn.preserve (t.symm.pow_left (m:=2)) d
    (T:=296831^2) (Z:= -(296831*y+400896*x))
  rw [u,l]
  linear_combination -norm x y

theorem sign (h : Odd x) (g : Odd y) (u : (m:ℤ)=H x y) (l : (n:ℤ)=mark x y)
    (cp : IsCoprime (x:ℤ) (y:ℤ)) (d : IsCoprime disc (n:ℤ))
    (e : (m:ℤ)∣z^2+(x:ℤ)*n) :
    jacobiSym disc n=jacobiSym (-1) x*jacobiSym (-1) y := by
  obtain ⟨s,t⟩ := joint u l cp d
  have w : jacobiSym (m:ℤ) x=1 := by
    apply sq_char s.symm (z:=y)
    rw [u,H]
    exact ⟨2*x,by ring⟩
  have a : jacobiSym (disc*m) n=1 := by
    apply sq_char (d.mul_left t) (z:=400896*y-2*296831*x)
    rw [u,l,square_norm]
    exact ⟨2*mark x y,by ring⟩
  have r : jacobiSym ((-1:ℤ)*(x:ℤ)*n) m=1 := by
    apply sq_char (by rw [neg_one_mul];exact s.neg_left.mul_left t.symm) (z:=z)
    simpa only [neg_one_mul,neg_mul,one_mul,sub_neg_eq_add] using e
  have i := modM h g u
  obtain ⟨o,k⟩ := modN g l
  rw [jacobiSym.mul_left,jacobiSym.mul_left,negM i,flip h i,flip o i,w,k] at r
  rw [jacobiSym.mul_left] at a
  linear_combination jacobiSym (-1) x*jacobiSym (-1) y*a-jacobiSym disc n*r

end
end A366724.Opal
#print axioms A366724.Opal.joint
#print axioms A366724.Opal.sign
end

/- OpalCommon -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {x y b c X Y T U D h t z a d : ℤ} {n m p q k : ℕ}

def S (b : ℤ) := 384*b-194
def T₀ (b : ℤ) := 48*(2*b+1)
def err (b c : ℤ) := (96*(2*c+1)+line b c)*line b c+9216*Q c

theorem aux₁ (b c : ℤ) : S b^2+2*T₀ b^2-400896=4*err b c+18432*Q b := by
  unfold S T₀ err line Q;ring

theorem aux₂ (b c : ℤ) : 2*S b*T₀ b-296831=err b c+36864*Q b := by
  unfold S T₀ err line Q;ring

theorem det (s t : ℤ) : (s^2-2*t^2)^2-disc=
    (s^2+2*t^2-400896)*(s^2+2*t^2+400896)-
    2*(2*s*t-296831)*(2*s*t+296831) := by unfold disc;ring

theorem common (v : Hit b c) (f : Q b=h*x) (g : Q c=h*y) :
    h ∣ (S b^2-2*T₀ b^2)^2-disc := by
  have k : h ∣ Q b := ⟨_,f⟩
  have l : h ∣ Q c := ⟨_,g⟩
  have z : h ∣ line b c := by rw [scaled v f g,pow_two];exact dvd_mul_of_dvd_left (dvd_mul_right _ _) _
  have q : h ∣ err b c := dvd_add (dvd_mul_of_dvd_right z _) (dvd_mul_of_dvd_right l _)
  rw [det,aux₁ b c,aux₂ b c]
  exact dvd_sub (dvd_mul_of_dvd_left (dvd_add (dvd_mul_of_dvd_right q _)
    (dvd_mul_of_dvd_right k _)) _) (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right
    (dvd_add q (dvd_mul_of_dvd_right k _)) _) _)

theorem mark_mul (h x y : ℤ) : mark (h*x) (h*y)=h*mark x y := by unfold mark;ring

end
end A366724.Opal
#print axioms A366724.Opal.aux₁
#print axioms A366724.Opal.aux₂
#print axioms A366724.Opal.common
#print axioms A366724.Opal.mark_mul
end

/- OpalLift -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {b c : ℤ} {a x y h X Y n m p q k : ℕ}

theorem unit (h : Odd a) : NeZero a := by rw [Nat.odd_iff] at h;exact ⟨by omega⟩

theorem sign_mul (h₀ : Odd h) (x₀ : Odd x) (y₀ : Odd y) :
    jacobiSym (-1) (h*x)*jacobiSym (-1) (h*y)=
    jacobiSym (-1) x*jacobiSym (-1) y := by
  let := unit h₀
  let := unit x₀
  let := unit y₀
  rw [jacobiSym.mul_right,jacobiSym.mul_right]
  have u : IsCoprime (-1:ℤ) h := isCoprime_one_left.neg_left
  have a := jacobiSym.sq_one (Int.isCoprime_iff_gcd_eq_one.mp u)
  linear_combination jacobiSym (-1) x*jacobiSym (-1) y*a

theorem law (v : Hit b c) (f : Q b=(h:ℤ)*x) (g : Q c=(h:ℤ)*y)
    (co : x.Coprime y) (d : IsCoprime disc (mark (Q b) (Q c))) :
    jacobiSym disc (mark (Q b) (Q c)).toNat=
      jacobiSym (-1) (Q b).toNat*jacobiSym (-1) (Q c).toNat := by
  obtain ⟨a,e,k,t⟩ := pos v
  have r := q_odd b
  have l := q_odd c
  rw [f,Int.odd_mul,Int.odd_coe_nat,Int.odd_coe_nat] at r
  rw [g,Int.odd_mul,Int.odd_coe_nat,Int.odd_coe_nat] at l
  have h₀ : 0 < (h:ℤ) := by have := Nat.odd_iff.mp r.1;omega
  rw [f,g,mark_mul] at t d ⊢
  let n := (mark x y).toNat
  let m := (H x y).toNat
  have v₀ : 0 < mark x y := pos_of_mul_pos_right t h₀.le
  have v₁ : 0 < H x y := by
    rw [points v,scaled v f g] at k
    exact pos_of_mul_pos_right k (sq_nonneg _)
  have i : (n:ℤ)=mark x y := Int.toNat_of_nonneg v₀.le
  have j : (m:ℤ)=H x y := Int.toNat_of_nonneg v₁.le
  have de : IsCoprime disc (n:ℤ) := i.symm ▸ d.of_mul_right_right
  have dc := sq_char d.of_mul_right_left (common v f g)
  have eq := primary v f g
  rw [← i,← j] at eq
  have u := sign r.2 l.2 j i (Cairn.cp co) de eq
  let := unit r.1
  let := unit (modN l.2 i).1
  rw [← i,← Nat.cast_mul,← Nat.cast_mul,← Nat.cast_mul]
  simp only [Int.toNat_natCast]
  rw [jacobiSym.mul_right,dc,one_mul,u,sign_mul r.1 r.2 l.2]

end
end A366724.Opal
#print axioms A366724.Opal.sign_mul
#print axioms A366724.Opal.law
end

/- OpalFull -/
section
namespace A366724.Opal
open Finset 
noncomputable section

variable {x y b c X Y T U D h t z a d : ℤ} {n m p q k : ℕ}

theorem reciprocity (v : Hit b c) (d : IsCoprime disc (mark (Q b) (Q c))) :
    jacobiSym disc (mark (Q b) (Q c)).toNat=
      jacobiSym (-1) (Q b).toNat*jacobiSym (-1) (Q c).toNat := by
  let X := (Q b).toNat
  let Y := (Q c).toNat
  have e : (X:ℤ)=Q b := Int.toNat_of_nonneg (pos v).1.le
  have j : (Y:ℤ)=Q c := Int.toNat_of_nonneg (pos v).2.1.le
  have posX : 0<X := by have := (pos v).1;omega
  have a := Nat.gcd_pos_of_pos_left Y posX
  refine law (h:=X.gcd Y) v ?_ ?_ (Nat.coprime_div_gcd_div_gcd a) d
  · rw [← e,← Nat.cast_mul,Nat.mul_div_cancel' (Nat.gcd_dvd_left X Y)]
  · rw [← j,← Nat.cast_mul,Nat.mul_div_cancel' (Nat.gcd_dvd_right X Y)]

theorem det_const (b c : ℤ) : S b^2-2*T₀ b^2-133632=4*err b c-18432*Q b := by
  unfold S T₀ err line Q;ring

theorem height_gcd (f : h ∣ Q b) (g : h ∣ Q c) (l : h ∣ line b c) : h ∣ 33357193730 := by
  have q : h ∣ err b c := dvd_add (dvd_mul_of_dvd_right l _) (dvd_mul_of_dvd_right g _)
  have k : h ∣ (S b^2-2*T₀ b^2)^2-disc := by
    rw [det,aux₁ b c,aux₂ b c]
    exact dvd_sub (dvd_mul_of_dvd_left (dvd_add (dvd_mul_of_dvd_right q _)
      (dvd_mul_of_dvd_right f _)) _) (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right
      (dvd_add q (dvd_mul_of_dvd_right f _)) _) _)
  have j : h ∣ S b^2-2*T₀ b^2-133632 := by
    rw [det_const b c]
    exact dvd_sub (dvd_mul_of_dvd_right q _) (dvd_mul_of_dvd_right f _)
  have a := dvd_sub k (dvd_mul_of_dvd_left j (S b^2-2*T₀ b^2+133632))
  unfold disc at a
  ring_nf at a
  exact a

end
end A366724.Opal
#print axioms A366724.Opal.reciprocity
#print axioms A366724.Opal.height_gcd
end
