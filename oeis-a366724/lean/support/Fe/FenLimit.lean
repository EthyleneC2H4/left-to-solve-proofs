import FenBound

/- FenRoot -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

abbrev Z37 := ZMod 37

theorem field37 : ∀ i j : Z37, cubic (-1) (X7:Z37) Y7 i j = 0 → i=0 ∧ j=0 := by
  decide +kernel

theorem nontorsion (o : Origin (-1) X7 Y7 u v w) : w≠0 := by
  intro h
  have s := congrArg (Int.cast (R:=Z37)) o.eqn
  unfold cubic at s
  rw [h] at s
  push_cast at s
  have z : cubic (-1) (X7:Z37) Y7 u v=0 := s.symm.trans (by decide)
  obtain ⟨f,e⟩ := field37 _ _ z
  obtain ⟨a,b,j⟩ := o.co
  have i := congrArg (Int.cast (R:=Z37)) j
  push_cast at i
  simp only [e,f,mul_zero,add_zero] at i
  exact (by decide : (0:Z37)≠1) i

structure Root (r : ℝ) : Prop where
  left : 92918 ≤ r
  right : r ≤ 92919
  hit : cubic (-1) (X7:ℝ) Y7 r 1 = 0

theorem has_root : ∃ r, Root r := by
  let f : ℝ → ℝ := fun t ↦ cubic (-1) (X7:ℝ) Y7 t 1
  have s : Continuous f := by unfold f cubic;fun_prop
  obtain ⟨r,⟨x,y⟩,e⟩ := intermediate_value_Icc
    (by norm_num : (92918:ℝ)≤92919) s.continuousOn
    (show (0:ℝ) ∈ Set.Icc (f 92918) (f 92919) by norm_num [f,cubic,X7,Y7])
  exact ⟨r,x,y,e⟩

end
end A366724.Fen
#print axioms A366724.Fen.field37
#print axioms A366724.Fen.nontorsion
#print axioms A366724.Fen.has_root
end

/- FenAbove -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {A B a b c d g h k l m p q r s t u v w x y z D H L X Y : ℝ}

theorem Root.range (h : Root r) :
    25064900000 ≤ der X7 r ∧ der X7 r ≤ 25065600000 ∧
    278753 ≤ tr r ∧ tr r ≤ 278756 ∧
    22556600000 ≤ height X7 r ∧ height X7 r ≤ 22557300000 := by
  have a := h.left
  have b := h.right
  have e : (92918:ℝ)^2 ≤ r^2 := pow_le_pow_left₀ (by norm_num) a 2
  have f : r^2 ≤ (92919:ℝ)^2 := pow_le_pow_left₀ (by linarith) b 2
  unfold height der tr X7
  push_cast
  constructor <;> [skip;repeat' apply And.intro]
  all_goals linarith only [a,b,e,f]

theorem Root.above (h : Root r) (z : 0 < cubic (-1) (X7:ℝ) Y7 u a)
    (p : 0 < a) : 0 < u-r*a := by
  have i := split_cubic h.hit a (u-r*a)
  rw [sub_add_cancel] at i
  have j : 0 < height X7 r := lt_of_lt_of_le (by norm_num) h.range.2.2.2.2.1
  have q : 0 < (u-r*a)^2+tr r*a*(u-r*a)+der X7 r*a^2 := by
    have g := mul_pos j (sq_pos_of_pos p)
    unfold height at g
    linarith only [g,sq_nonneg (2*(u-r*a)+tr r*a)]
  rw [i] at z
  exact pos_of_mul_pos_left z q.le

theorem above_int {u a w : ℤ} (h : Root r)
    (p : Origin (-1) X7 Y7 u a w) : 0 < (u:ℝ)-r*a := by
  apply h.above _ (by exact_mod_cast p.pos)
  have t := sq_pos_of_ne_zero (nontorsion p)
  rw [p.eqn] at t
  unfold cubic at *
  exact_mod_cast t

end
end A366724.Fen
#print axioms A366724.Fen.Root.range
#print axioms A366724.Fen.Root.above
#print axioms A366724.Fen.above_int
end

/- FenNarrow -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {c A B u v w k i j t x y z m n p q r s : ℤ}
variable {a b d e l : ℤ}

theorem Reduced.real_compatible (h : Reduced A B a b k l m) :
    phi a b k l m = A ∧ psi a b k l m = B := by
  have j := congrArg (Int.cast (R:=ℝ)) h.left
  have i := congrArg (Int.cast (R:=ℝ)) h.right
  push_cast at j i
  unfold phi psi
  exact ⟨by linear_combination -j,by linear_combination i⟩

theorem narrow {r : ℝ} (h : Root r)
    (o : Origin (-1) X7 Y7 u v w) (y : ∃ q : ℤ, v=q^2) :
    ∃ b k l m i j : ℤ, Frame (-1) X7 Y7 u v w b (4*k-1) (4*l) (16*m) ∧
    Eider.good i j ∧ Band X7 r (U v b k l m i j : ℤ) (V v b k l m i j : ℤ) ∧
    ∃ t : ℤ, t^2=cubic (-1) X7 Y7 (U v b k l m i j) (V v b k l m i j) := by
  obtain ⟨b,k,l,m,f⟩ := normalized o y
  obtain ⟨c,d⟩ := f.reduced.real_compatible
  have r₀ : 0 < der X7 r := lt_of_lt_of_le (by norm_num) h.range.1
  have r₁ : 0 < height X7 r := lt_of_lt_of_le (by norm_num) h.range.2.2.2.2.1
  have z : 0 < lead v b k-r*v := by
    have n := above_int h o
    rw [f.base] at n
    push_cast at n
    exact n
  obtain ⟨i,j,q,p⟩ := reduced_bound h.hit r₀ r₁ (by exact_mod_cast o.pos) z c d
  refine ⟨b,k,l,m,i,j,f,q,?_,f.reduced.square ?_⟩
  · unfold U V at *
    push_cast
    exact p
  by_contra! s
  obtain ⟨x,y,e⟩ := q
  simp [s.1,s.2] at e

end
end A366724.Fen
#print axioms A366724.Fen.Reduced.real_compatible
#print axioms A366724.Fen.narrow
end

/- FenLens -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {A B a b c d g h k l m p q r s t u v w x y z D H L X Y : ℝ}

def lens (t m : ℝ) := 0 ≤ m ∧ 9*t^2+3*22557300000*m ≤ 22557300000

theorem lens.norm (h : lens t m) : -(50064:ℝ)<t ∧ t<50064 := by
  obtain ⟨a,b⟩ := h
  constructor <;> nlinarith only [a,b]

theorem lens.edge (h : lens t m) (w : 0 ≤ L) (z : L ≤ 278756) :
    -59947 < t-L*m/2 ∧ t-L*m/2 < 50064 := by
  constructor
  · linarith only [h.2,mul_le_mul_of_nonneg_right z h.1,
      sq_nonneg (6*139378*t+22557300000)]
  linarith only [h.norm.2,mul_nonneg w h.1]

theorem lens.projection (h : lens t m) (p : Root r) :
    -4651896816 < r*t+(der X7 r-r*tr r/2)*m ∧
    r*t+(der X7 r-r*tr r/2)*m < 5378037084 := by
  obtain ⟨d,e,f,g,_⟩ := p.range
  have a : 0 ≤ r := by linarith [p.left]
  have b : 0 ≤ tr r := by linarith
  have w : 0 ≤ der X7 r-r*tr r/2 := by
    linarith only [d,mul_le_mul p.right g b (by norm_num)]
  have z : der X7 r-r*tr r/2 ≤ 12115014373 := by
    linarith only [e,mul_le_mul p.left f (by norm_num) a]
  have i : 0 < r := by linarith [p.left]
  have g₀ := mul_lt_mul_of_pos_left h.norm.1 i
  constructor
  · linarith only [p.right,g₀,mul_nonneg w h.1]
  have g₁ : r*t ≤ 92919*t+50064 := by
    linarith only [mul_nonneg (sub_nonneg.mpr p.right) (sub_nonneg.mpr h.norm.1.le),p.left]
  linarith only [h.2,mul_le_mul_of_nonneg_right z h.1,g₁,
    sq_nonneg (6*12115014373*t-92919*22557300000)]

end
end A366724.Fen
#print axioms A366724.Fen.lens.norm
#print axioms A366724.Fen.lens.edge
#print axioms A366724.Fen.lens.projection
end

/- FenZone -/
section
namespace A366724.Fen
open Finset 
noncomputable section

variable {A B a b c d g h k l m p q r s t u v w x y z D H L X Y : ℝ}

theorem Band.normalize (h : Band X7 r u v) (e : Root r) :
    ∃ t m : ℝ, lens t m ∧ v=t-tr r*m/2 ∧ u=r*t+(der X7 r-r*tr r/2)*m := by
  let D := der X7 r
  let H := height X7 r
  let m := (u-r*v)/D
  let t := v+tr r*m/2
  have d : 0 < D := lt_of_lt_of_le (by norm_num) e.range.1
  have p : 0 < H := lt_of_lt_of_le (by norm_num) e.range.2.2.2.2.1
  have q : H ≤ 22557300000 := e.range.2.2.2.2.2
  have g : u-r*v=D*m := (mul_div_cancel₀ _ d.ne').symm
  have z : 9*t^2+3*H*m ≤ H := by
    apply le_of_mul_le_mul_left _ (show 0 < 4*D^2 by positivity)
    have j := h.2
    rw [g] at j
    unfold t H D
    unfold D at j
    linear_combination j
  have w : 0 ≤ 1-3*m := by
    apply nonneg_of_mul_nonneg_right _ p
    linarith only [z,sq_nonneg t]
  refine ⟨t,m,⟨div_nonneg h.1 d.le,?_⟩,by unfold t;ring,?_⟩
  · linarith only [z,mul_le_mul_of_nonneg_right q w]
  unfold t
  unfold D at g
  linear_combination g

theorem Band.limits (h : Band X7 r u v) (e : Root r) :
    -59947 < v ∧ v < 50064 ∧ -4651896816 < u ∧ u < 5378037084 := by
  obtain ⟨t,m,y,s,f⟩ := h.normalize e
  have z := y.edge (by linarith [e.range.2.2.1] : 0 ≤ tr r) e.range.2.2.2.1
  rw [s,f]
  exact ⟨z.1,z.2,y.projection e⟩

def Zone (u v : ℤ) := -59947 < v ∧ v < 50064 ∧ -4651896816 < u ∧ u < 5378037084

theorem Band.zone {x y : ℤ} (h : Band X7 r x y) (e : Root r) : Zone x y := by
  unfold Zone
  exact_mod_cast h.limits e

end
end A366724.Fen
#print axioms A366724.Fen.Band.normalize
#print axioms A366724.Fen.Band.limits
#print axioms A366724.Fen.Band.zone
end
