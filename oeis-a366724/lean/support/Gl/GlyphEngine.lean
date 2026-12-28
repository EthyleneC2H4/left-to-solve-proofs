import AmpleWitness

/- GlyphChar -/
section
namespace A366724.Glyph
open Finset 
noncomputable section

variable {a n b d k : ℕ} {x y q r : ℤ}

def chi (n : ℕ) : ℤ := if n%8=3 ∨ n%8=5 then -1 else 1

def flip (a b : ℕ) : ℤ := if a%4=3 ∧ b%4=3 then -1 else 1

def run : ℕ → ℕ → ℕ → ℤ
  | 0,_,_ => 0
  | k+1,a,n =>
    if n=1 then 1 else if a=0 then 0 else
    if a%2=0 then chi n*run k (a/2) n
    else flip a n*run k (n%a) a

theorem chi_eq (o : Odd n) : chi n=jacobiSym 2 n := by
  rw [jacobiSym.mod_right 2 o,show 4*Int.natAbs 2=8 by decide,chi]
  rw [Nat.odd_iff] at o
  rcases (show n%8=1 ∨ n%8=3 ∨ n%8=5 ∨ n%8=7 by omega) with e|e|e|e <;>
    rw [e] <;> norm_num

theorem flip_eq (v : Odd a) (o : Odd n) :
    flip a n*jacobiSym (↑(n%a):ℤ) a=jacobiSym a n := by
  rw [Int.natCast_mod,← jacobiSym.mod_left,flip]
  have s := jacobiSym.quadratic_reciprocity_if (Nat.odd_iff.mp v) (Nat.odd_iff.mp o)
  split
  · rename_i p
    rw [if_pos p] at s
    simpa only [neg_one_mul] using s
  rename_i p
  rw [if_neg p] at s
  simpa using s

theorem checked (k a n : ℕ) (o : Odd n) (p : run k a n ≠ 0) :
    run k a n=jacobiSym a n := by
  induction k generalizing a n with
  | zero => exact (p rfl).elim
  | succ k ih =>
    rw [run] at p ⊢
    split
    · rename_i h
      rw [h,jacobiSym.one_right]
    rename_i h
    rw [if_neg h] at p
    split
    · rename_i t
      simp [t] at p
    rename_i t
    rw [if_neg t] at p
    split
    · rename_i b
      rw [if_pos b] at p
      rw [ih _ _ o (right_ne_zero_of_mul p),chi_eq o,← jacobiSym.mul_left,
        ← Nat.cast_ofNat (n:=2),← Nat.cast_mul,show 2*(a/2)=a by omega]
    rename_i b
    rw [if_neg b] at p
    have j : Odd a := Nat.odd_iff.mpr (by omega)
    rw [ih _ _ j (right_ne_zero_of_mul p),flip_eq j o]

def result (q : ℤ) (n : ℕ) : ℤ := run 60 (q%n).toNat n

theorem result_eq (o : Odd n) (p : result q n ≠ 0) :
    result q n=jacobiSym q n := by
  have k := Nat.odd_iff.mp o
  unfold result at *
  rw [checked _ _ _ o p,Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega)),← jacobiSym.mod_left]

end
end A366724.Glyph
#print axioms A366724.Glyph.chi_eq
#print axioms A366724.Glyph.flip_eq
#print axioms A366724.Glyph.checked
#print axioms A366724.Glyph.result_eq
end

/- GlyphAnchor -/
section
namespace A366724.Glyph
open Finset 
noncomputable section

variable {a n b d k : ℕ} {x y q r : ℤ}
open Ample

structure Row where
  s : ℤ
  a : ℤ
  q : ℤ
  h : ℤ

def list : List Row := [
  ⟨1,-6,-2,48⟩,
  ⟨1,-3,-2,72⟩,
  ⟨1,-1,-2,48⟩,
  ⟨1,0,-1,48⟩,
  ⟨1,1,-1,24⟩,
  ⟨1,2,2,24⟩,
  ⟨1,5,1,144⟩,
  ⟨5,-32,1,48⟩,
  ⟨7,8,-2,648⟩,
  ⟨13,19,2,1536⟩]

def ks : List ℕ := [1,2,3,4,6,12]

def F (x y : ℤ) := x^4+2*x^3*y-13*x^2*y^2+82*x*y^3-96*y^4

def part (q : ℤ) := if q%4=0 then q/4 else q
def mul (q : ℤ) := if q%4=0 then (2:ℤ) else 1

def rowOK (w : Row) (k : ℕ) : Prop :=
  24*k*F w.a w.s=part (k*w.q)*(w.h*mul (k*w.q))^2 ∧
  (w.h*mul (k*w.q)) ∣ (6:ℤ)^11 ∧
  (part (k*w.q)).natAbs ∣ 6 ∧ w.a < 10*w.s ∧ 0 < w.s

instance (w : Row) (k : ℕ) : Decidable (rowOK w k) := by unfold rowOK;infer_instance

theorem correct : ∀ w ∈ list, ∀ k ∈ ks, rowOK w k := by decide +kernel

theorem diff (s a x : ℤ) : s*x-a ∣ s^4*R x-F a s := by
  refine ⟨(s*x)^3+(s*x)^2*a+(s*x)*a^2+a^3+
    2*s*((s*x)^2+(s*x)*a+a^2)-13*s^2*(s*x+a)+82*s^3,?_⟩
  unfold R F
  ring

variable {w : Row} {z : ℤ}

theorem anchor (e : R x=24*k*d*z^2) (h : rowOK w k) :
    w.s*x-w.a ∣ (24*k*d*w.s^2*z)^2 -
      (part (k*w.q)*d)*(w.h*mul (k*w.q))^2 := by
  have a := dvd_mul_of_dvd_right (diff w.s w.a x) (24*k*d:ℤ)
  rw [e] at a
  have t : (24*k*d*w.s^2*z)^2 - (part (k*w.q)*d)*(w.h*mul (k*w.q))^2 =
      (24*k*d:ℤ)*(w.s^4*(24*k*d*z^2)-F w.a w.s) := by
    linear_combination (d:ℤ) * h.1
  rw [t]
  exact a

end
end A366724.Glyph
#print axioms A366724.Glyph.correct
#print axioms A366724.Glyph.diff
#print axioms A366724.Glyph.anchor
end

/- GlyphSafe -/
section
namespace A366724.Glyph
open Finset 
noncomputable section

variable {a n b d k : ℕ} {x y q r : ℤ}
open Ample

variable {m z u v : ℤ}

theorem permitted (p : 0 < m) (o : m%2=1) (g : m%3 ≠ 0)
    (e : m ∣ u^2-q*v^2) (s : v ∣ 6^11) : jacobiSym q m.toNat ≠ -1 := by
  intro t
  obtain ⟨l,h,b,f⟩ := jacobiSym.eq_neg_one_at_prime_divisor_of_eq_neg_one t
  let : Fact l.Prime := ⟨h⟩
  have a := Int.ofNat_dvd.mpr b
  rw [Int.toNat_of_nonneg p.le] at a
  have r : (v:ZMod l) ≠ 0 := by
    intro w
    have j := ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp w).trans s
    have y : l ∣ 6^11 := by exact_mod_cast j
    have k : l ∣ 2*3 := h.dvd_of_dvd_pow y
    rcases h.dvd_or_dvd k with n|n
    · have := (Nat.prime_dvd_prime_iff_eq h (by decide)).mp n
      subst l
      norm_num at a
      omega
    have := (Nat.prime_dvd_prime_iff_eq h (by decide)).mp n
    subst l
    norm_num at a
    omega
  have w := (ZMod.intCast_zmod_eq_zero_iff_dvd _ l).mpr (a.trans e)
  push_cast at w
  apply ZMod.nonsquare_of_jacobiSym_eq_neg_one f
  refine ⟨(u:ZMod l)/(v:ZMod l),?_⟩
  rw [← sq,div_pow,eq_div_iff (pow_ne_zero 2 r)]
  exact (sub_eq_zero.mp w).symm

theorem mod_eq {u v : ℕ} (p : Odd u) (g : Odd v)
    (t : u ≡ v [MOD 24*d]) (l : q.natAbs ∣ 6*d) :
    jacobiSym q u=jacobiSym q v := by
  rw [jacobiSym.mod_right _ p,jacobiSym.mod_right _ g]
  have b := t.of_dvd (show 4*q.natAbs ∣ 24*d by
    rw [show 24*d=4*(6*d) by ring]
    exact mul_dvd_mul_left _ l)
  rw [show u%(4*q.natAbs)=v%(4*q.natAbs) from b]

end
end A366724.Glyph
#print axioms A366724.Glyph.permitted
#print axioms A366724.Glyph.mod_eq
end

/- GlyphCore -/
section
namespace A366724.Glyph
open Finset 
noncomputable section

variable {a n b d k : ℕ} {x y q r : ℤ}
open Ample

def check (q : ℤ) (n : ℕ) : Bool :=
  let r := n/(n.gcd 24)
  decide (r%2=1 ∧ r%3≠0 ∧ result q r= -1)

variable {m z u v : ℤ}

theorem sound (p : 0 < m) (l : q.natAbs ∣ 6*d)
    (e : m ∣ u^2-q*v^2) (s : v ∣ 6^11)
    (t : m ≡ (n:ℤ) [ZMOD 576*d]) : check q n=false := by
  by_contra! w
  let j := n.gcd 24
  let r := n/j
  have c : r%2=1 ∧ r%3≠0 ∧ result q r= -1 :=
    of_decide_eq_true (Bool.eq_true_of_not_eq_false w)
  have j₁ : j ∣ 24 := Nat.gcd_dvd_right _ _
  have j₂ : (j:ℤ) > 0 := by exact_mod_cast Nat.pos_of_dvd_of_pos j₁ (by decide)
  have y : (j:ℤ)*r=n := by exact_mod_cast Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  obtain ⟨k,h⟩ := t.symm.dvd
  obtain ⟨b,hb⟩ := j₁
  have l₁ : (24:ℤ)=j*b := by exact_mod_cast hb
  let z := (r:ℤ)+24*d*((b:ℤ)*k)
  have a : m=j*z := by
    unfold z
    linear_combination h + 24*(d:ℤ)*k*l₁ - y
  have zp : 0 < z := pos_of_mul_pos_right (a ▸ p) j₂.le
  have i : z.toNat ≡ r [MOD 24*d] := by
    apply Nat.modEq_iff_dvd.mpr
    rw [Int.toNat_of_nonneg zp.le]
    push_cast
    refine ⟨-((b:ℤ)*k),?_⟩
    unfold z
    ring
  have z₁ := i.of_dvd (dvd_mul_of_dvd_left (by decide : 2 ∣ 24) d)
  have z₂ := i.of_dvd (dvd_mul_of_dvd_left (by decide : 3 ∣ 24) d)
  change z.toNat%2=r%2 at z₁
  change z.toNat%3=r%3 at z₂
  apply permitted (u:=u) zp (by omega) (by omega) ((show z ∣ m by rw [a];exact dvd_mul_left _ _).trans e) s
  rw [mod_eq (Nat.odd_iff.mpr (z₁.trans c.1)) (Nat.odd_iff.mpr c.1) i l,
    ← result_eq (Nat.odd_iff.mpr c.1) (by rw [c.2.2];decide)]
  exact c.2.2

end
end A366724.Glyph
#print axioms A366724.Glyph.sound
end

/- GlyphRows -/
section
namespace A366724.Glyph
open Finset 
noncomputable section

variable {a n b d k : ℕ} {x y q r : ℤ}
open Ample

def strike (d k y : ℕ) (w : Row) : Bool :=
  check (part (k*w.q)*d) ((w.s*y-w.a)%(576*d:ℤ)).toNat

theorem keep (w : Row) (u : w ∈ list) (g : k ∈ ks) (p : 0 < d) (l : 10 ≤ x)
    (e : R x=24*k*d*y^2) (t : x ≡ (n:ℤ) [ZMOD 576*d]) : strike d k n w=false := by
  have h := correct w u k g
  have b : 0 < w.s*x-w.a := by
    have v := mul_le_mul_of_nonneg_left l h.2.2.2.2.le
    linarith only [h.2.2.2.1,v]
  refine sound (d:=d) b ?_ (anchor e h) h.2.1 ?_
  · rw [Int.natAbs_mul,Int.natAbs_natCast]
    exact mul_dvd_mul_right h.2.2.1 _
  rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by positivity : (576:ℤ)*d ≠ 0))]
  exact ((t.mul_left w.s).sub_right w.a).trans (Int.mod_modEq _ _).symm

def choices (d k n : ℕ) : Bool :=
  let r := (R (n:ℤ)%576).toNat
  let v := 24*k*d
  decide (r=0 ∨ r=v%576 ∨ r=4*v%576 ∨ r=9*v%576 ∨ r=12*v%576 ∨ r=16*v%576)

theorem check_choices (t : x ≡ (n:ℤ) [ZMOD 576*d]) (e : R x=24*k*d*y^2) :
    choices d k n=true := by
  have v : R ((n:ℤ)) ≡ 24*k*d*y^2 [ZMOD 576] := by
    rw [← e]
    have u := t.symm.of_dvd (dvd_mul_right (576:ℤ) d)
    unfold R
    exact ((((u.pow 4).add ((Int.ModEq.refl 2).mul (u.pow 3))).sub
      ((Int.ModEq.refl 13).mul (u.pow 2))).add ((Int.ModEq.refl 82).mul u)).sub (Int.ModEq.refl 96)
  have z : (y:ZMod 24)^2=0 ∨ (y:ZMod 24)^2=1 ∨ (y:ZMod 24)^2=4 ∨
      (y:ZMod 24)^2=9 ∨ (y:ZMod 24)^2=12 ∨ (y:ZMod 24)^2=16 :=
    (show ∀ a : ZMod 24, a^2=0 ∨ a^2=1 ∨ a^2=4 ∨ a^2=9 ∨ a^2=12 ∨ a^2=16 by decide +kernel) _
  have reg (b : ℕ) (h : (y:ZMod 24)^2=b) :
      (R (n:ℤ)%576).toNat=b*(24*k*d)%576 := by
    have a := ((ZMod.intCast_eq_intCast_iff (y^2) b 24).mp (by push_cast;exact h)).dvd
    obtain ⟨r,g⟩ := a
    have w : R (n:ℤ) ≡ ((b*(24*k*d):ℕ):ℤ) [ZMOD 576] := by
      apply v.trans
      apply Int.modEq_iff_dvd.mpr
      refine ⟨(k:ℤ)*d*r,?_⟩
      push_cast
      linear_combination 24*(k:ℤ)*d*g
    change R (n:ℤ)%576=_ at w
    rw [w]
    omega
  unfold choices
  dsimp only
  rw [decide_eq_true_eq]
  rcases z with h|h|h|h|h|h
  · exact Or.inl (by simpa using reg 0 (by simpa))
  · exact Or.inr (Or.inl (by simpa using reg 1 (by simpa)))
  · exact Or.inr (Or.inr (Or.inl (reg 4 (by simpa))))
  · exact Or.inr (Or.inr (Or.inr (Or.inl (reg 9 (by simpa)))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (reg 12 (by simpa))))))
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (reg 16 (by simpa))))))

end
end A366724.Glyph
#print axioms A366724.Glyph.keep
#print axioms A366724.Glyph.check_choices
end

/- GlyphProbe -/
section
namespace A366724.Glyph
open Finset 
noncomputable section

variable {a n b d k : ℕ} {x y q r : ℤ}
open Ample

def row (d k b j : ℕ) :=
  let n := b+j*d
  choices d k n && !(list.any (strike d k n))

def possible (d k b : ℕ) := (List.range 576).any (row d k b)
def survives (d k : ℕ) : Bool := (List.range d).any fun b ↦
  decide (R (b:ℤ)%d=0) && possible d k b

theorem insert {z : ℤ} (h : k ∈ ks) (p : 0 < d) (l : 10 ≤ x)
    (e : R x=24*k*d*z^2) : survives d k=true := by
  let b := x.toNat%d
  let a := x.toNat/d
  let j := a%576
  have y : (b:ℤ)+(a:ℤ)*d=x := by
    exact_mod_cast (show (b:ℤ)+(a:ℤ)*d=x from by
      have h : b+a*d=x.toNat := Nat.mod_add_div' _ _
      rw [← Nat.cast_mul,← Nat.cast_add,h,Int.toNat_of_nonneg (by omega)])
  have t : x ≡ ((b+j*d:ℕ):ℤ) [ZMOD 576*d] := by
    apply Int.modEq_iff_dvd.mpr
    refine ⟨-((a/576:ℕ):ℤ),?_⟩
    simp only [Nat.cast_add,Nat.cast_mul]
    have r : (j:ℤ)=(a:ℤ)-576*((a/576:ℕ):ℤ) := by unfold j;omega
    rw [r]
    linear_combination y
  have g : x ≡ (b:ℤ) [ZMOD d] := by
    apply Int.modEq_iff_dvd.mpr
    exact ⟨-(a:ℤ),by linear_combination y⟩
  have r : R (b:ℤ)%d=0 := by
    have s := g.symm
    have w : R (b:ℤ) ≡ R x [ZMOD d] :=
      ((((s.pow 4).add ((Int.ModEq.refl 2).mul (s.pow 3))).sub
        ((Int.ModEq.refl 13).mul (s.pow 2))).add ((Int.ModEq.refl 82).mul s)).sub (Int.ModEq.refl 96)
    rw [show R (b:ℤ)%d=R x%d from w,e]
    exact Int.emod_eq_zero_of_dvd (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  apply List.any_eq_true.mpr
  refine ⟨b,List.mem_range.mpr (Nat.mod_lt _ p),Bool.and_eq_true_iff.mpr ⟨decide_eq_true r,?_⟩⟩
  apply List.any_eq_true.mpr
  refine ⟨j,List.mem_range.mpr (Nat.mod_lt _ (by decide)),Bool.and_eq_true_iff.mpr
    ⟨check_choices t e,?_⟩⟩
  cases f : list.any (strike d k (b+j*d)) with
  | false => rfl
  | true =>
    exfalso
    obtain ⟨w,a,v⟩ := List.any_eq_true.mp f
    exact Bool.false_ne_true ((keep w a h p l e t).symm.trans v)

end
end A366724.Glyph
#print axioms A366724.Glyph.insert
end
