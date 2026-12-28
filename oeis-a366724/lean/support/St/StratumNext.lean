import StratumMix

/-! The step D G_{i+1} - E G_i and its leading polynomial on the small branch. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

variable {c : Chords} {m : ℕ} {p q : Pair V}

def diff (p q : Pair V) := (q.scale D).sub (p.scale X)
def advanced (c : Chords) (i : ℕ) (p q : Pair V) :=
  (diff p q).scale (scalar (c.mult i))

theorem from_diff {i : ℕ} (s : Shell m (diff p q) ((c.top (i+1)).sub ((c.top i).scale X)))
    (e : m=i) (v : q.a.coeff 0=0)
    (l : (liftAt 1 ((diff p q).norm L K)).natDegree ≤ m+4) (hi : 1 ≤ i) :
    ∃ f, Raw c m (advanced c i p q) f := by
  subst m
  have a : Shell i (advanced c i p q) (c.top (i+2)) := by
    rw [c.top_step hi]
    exact s.scale (layer_scalar 2 _)
  have b : (advanced c i p q).a.coeff 0=0 := by
    simp [advanced,diff,Pair.scale,Pair.sub,v]
  have g : (liftAt 1 ((advanced c i p q).norm L K)).natDegree ≤ i+4 := by
    rw [advanced,Pair.norm_scale,map_mul,map_pow,lift_scalar,← map_pow]
    exact (natDegree_C_mul_le _ _).trans l
  obtain ⟨f,w⟩ := exists_row a g
  exact ⟨f,a,b,w⟩

theorem minus_layer : Layer (liftAt 1 (-X)) 1 (-X) := by
  rw [show liftAt 1 (-X)=C (-X)*X^1 by rw [map_neg,lift_X,map_neg];ring]
  exact Layer.monom _ _

theorem advance_row (u : Simple c m p) (v : Simple c (m+1) q) :
    ∃ f, Raw c (m+2) (advanced c (m+2) p q) f := by
  apply from_diff _ rfl v.van _ (by omega)
  · have w := (v.skin.scale (layer_D 2)).minus (u.skin.scale (layer_E 2))
    have y : (c.top (m+1+2)).scale 1=c.top (m+1+2) := by simp [Pair.scale]
    rw [y] at w
    exact w
  have z := (Gauge.scale v.row (layer_D 1) one_ne_zero).sum
    (Gauge.scale u.row minus_layer (neg_ne_zero.mpr X_ne_zero)) (by omega) (by decide)
  have e : 1*(X:U)^(m+1+2) + -X*X^(m+2)=0 := by ring
  rw [e] at z
  have a := (z.val.rep (mul_zero _)).down
  have eq : diff p q=(q.scale D).add (p.scale (-X)) := by
    simp [diff,Pair.scale,Pair.add,Pair.sub,sub_eq_add_neg]
    constructor <;> ring
  rw [eq,Pair.lift_norm,Pair.lift_add,Pair.lift_scale,Pair.lift_scale]
  exact a

def firstRow : Pair V := ⟨X,0⟩
def secondRow (c : Chords) : Pair V := ⟨0,scalar (c.q 1)⟩

theorem third (v : Simple c 0 q) :
    ∃ f, Raw c 1 (advanced c 1 firstRow q) f := by
  apply from_diff _ rfl v.van _ (by decide)
  · have w := v.skin.scale (layer_D 2)
    have y : (c.top (0+2)).scale 1=c.top (0+2) := by simp [Pair.scale]
    rw [y] at w
    apply w.minus
    change Shell 1 (firstRow.scale X) ((c.top 1).scale X)
    rw [Chords.top]
    constructor <;> simp only [firstRow,Pair.scale,map_mul,mul_zero,map_zero]
    · exact (layer_E 2).mul (layer_E 2)
    exact Layer.zero _
  have e : Layer (liftAt 1 (-(X*X))) 2 (-(X*X)) := by
    rw [show -(X*X:V)=(-X)*X by ring,map_mul]
    exact (minus_layer.mul (layer_E 1)).rep (by ring)
  have z := (Gauge.scale v.row (layer_D 1) one_ne_zero).shift e (by decide)
  rw [show 1*(X:U)^(0+2) + -(X*X)=0 by ring] at z
  have a := (z.val.rep (mul_zero _)).down
  have eq : diff firstRow q=(q.scale D).shift (-(X*X)) := by
    simp [diff,firstRow,Pair.scale,Pair.shift,Pair.sub,sub_eq_add_neg]
  rw [eq,Pair.lift_norm,Pair.lift_shift,Pair.lift_scale]
  exact a

end
end A366724.Horizon
#print axioms A366724.Horizon.advance_row
#print axioms A366724.Horizon.third
