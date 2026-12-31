import JuncoLink

/- JuncoCut -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}
open Ark (reduce read_mod mod_lt)

def deny (p q : ℕ) (a b k l m : ℤ) :=
  obstruct p q (reduce q a) (reduce q b) (reduce q k) (reduce q l) (reduce q m)

def cut (a b k w : ℤ) :=
  let t := w-b^3+(6*k-1)*a*b
  let l := t/(2*a^2)
  let z := b*l-3*k^2+k+209025574
  let m := z/a
  decide (2*a^2*l ≠ t) || decide (a*m ≠ z) || deny 2 8 a b k l m || deny 5 5 a b k l m

def inspect (u v w : ℤ) (j : ℕ) :=
  let b : ℤ := j
  let k := (b^2+v-u)/(4*v)
  decide ((j*j)%(4*v.natAbs) ≠ reduce (4*v.natAbs) (u-v)) ||
    (cut v b k w && cut v b k (-w))

theorem cut_false (e : A≠0) (r : Fen.Reduced Fen.X7 Fen.Y7 A B C D E)
    (g : Fen.Sol A B C D E) (h : F=B^3-(6*C-1)*A*B+2*A^2*D) :
    cut A B C F≠true := by
  have i : F-B^3+(6*C-1)*A*B=2*A^2*D := by linear_combination h
  have j : B*D-3*C^2+C+209025574=A*E := by
    have z := r.left
    unfold Fen.X7 at z
    linarith only [z]
  have p : 2*A^2≠0 := mul_ne_zero (by decide) (pow_ne_zero 2 e)
  have m := soluble (p:=2) (q:=8) (by decide) (by decide) (by decide) g
  have l := soluble (p:=5) (q:=5) (by decide) (by decide) (by decide) g
  simp only [cut,i,Int.mul_ediv_cancel_left _ p,j,Int.mul_ediv_cancel_left _ e,deny,
    ne_eq,not_true_eq_false,decide_false,Bool.false_or,Bool.or_eq_true]
  exact not_or.mpr ⟨m,l⟩

theorem index_eq (e : A≠0) (h : U=(j:ℤ)^2-A*(4*C-1)) :
    j*j%(4*A.natAbs) = reduce (4*A.natAbs) (U-A) := by
  have hp : 0<4*A.natAbs := by omega
  have g : (↑(4*A.natAbs):ℤ) ∣ (j:ℤ)^2-(U-A) := by
    rw [show (j:ℤ)^2-(U-A)=4*A*C by linear_combination -h]
    apply dvd_mul_of_dvd_left
    rw [Nat.cast_mul,Nat.cast_ofNat]
    exact mul_dvd_mul_left _ (Int.natAbs_dvd.mpr dvd_rfl)
  have v := (ZMod.intCast_zmod_eq_zero_iff_dvd _ (4*A.natAbs)).mpr g
  rw [Int.cast_sub,sub_eq_zero] at v
  apply rel_val hp _ _ (Nat.mod_lt _ hp)
  rw [ZMod.natCast_mod,Nat.cast_mul,← v,Int.cast_pow,Int.cast_natCast,sq]

end
end A366724.Junco
#print axioms A366724.Junco.cut_false
#print axioms A366724.Junco.index_eq
end

/- JuncoExamine -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}

def examine (u v w : ℤ) := every (fun i ↦
  every (fun j ↦ inspect u v w (128*i+j)) 128) (2*v.natAbs/128+1)

theorem inspect_false (e : A≠0) (r : Fen.Reduced Fen.X7 Fen.Y7 A j C D E)
    (g : Fen.Sol A j C D E) (u : U=(j:ℤ)^2-A*(4*C-1))
    (z : F^2=Fen.cubic (-1) Fen.X7 Fen.Y7 U A) : inspect U A F j≠true := by
  have w := r.eval
  rw [← u,← z] at w
  have i : (j:ℤ)^2+A-U=4*A*C := by linear_combination -u
  have l := index_eq e u
  simp only [inspect,l,ne_eq,not_true_eq_false,decide_false,Bool.false_or,
    i,Int.mul_ediv_cancel_left _ (mul_ne_zero (by decide : (4:ℤ)≠0) e),Bool.and_eq_true]
  intro h
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp w with t|t
  · exact cut_false e r g t.symm h.1
  exact cut_false e r g t.symm h.2

theorem examined (v : V≠0) (z : F^2=Fen.cubic (-1) Fen.X7 Fen.Y7 U V)
    (q : examine U V F=true) : ¬Fen.Live U V := by
  intro g
  obtain ⟨b,k,l,m,p,u,t,s,e⟩ := g.small v
  rw [Int.abs_eq_natAbs] at u
  have r : b.toNat/128 < 2*V.natAbs/128+1 := by omega
  have y := every_at (every_at q _ r) _ (Nat.mod_lt b.toNat (by decide : 0<128))
  rw [Nat.div_add_mod] at y
  apply inspect_false (j:=b.toNat) (C:=k) (D:=l) (E:=m) v _ _ _ z y
  all_goals rwa [Int.toNat_of_nonneg p]

end
end A366724.Junco
#print axioms A366724.Junco.inspect_false
#print axioms A366724.Junco.examined
end
