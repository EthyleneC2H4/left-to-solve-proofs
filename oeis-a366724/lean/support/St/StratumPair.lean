import StratumLift
import HorizonCross

/-! Ordinary degree of a sum on the small branch, using only quadratic norms. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

namespace Pair
variable {R : Type} [CommRing R]
def add (p q : Pair R) : Pair R := ⟨p.a+q.a,p.b+q.b⟩
def shift (p : Pair R) (s : R) : Pair R := ⟨p.a+s,p.b⟩
def aux (p q : Pair R) (L : R) := p.a*q.b+q.a*p.b+L*p.b*q.b

theorem mixed (p q : Pair R) (L K : R) :
    p.cross q*p.aux q L=q.b^2*p.norm L K-p.b^2*q.norm L K := by
  unfold aux norm cross
  ring

theorem addition (p q : Pair R) (L K : R) :
    p.b*q.b*(p.add q).norm L K =
    (p.b+q.b)*(q.b*p.norm L K+p.b*q.norm L K)-(p.cross q)^2 := by
  unfold norm cross add
  ring

theorem shifting (p : Pair R) (s L K : R) :
    (p.shift s).norm L K = p.norm L K+s*(p.a+p.a+L*p.b)+s^2 := by
  unfold norm shift
  ring

variable {S : Type} [CommRing S]
def lift (p : Pair R) (f : R →+* S) : Pair S := ⟨f p.a,f p.b⟩

@[simp] theorem lift_norm (p : Pair R) (L K : R) (f : R →+* S) :
    f (p.norm L K)=(p.lift f).norm (f L) (f K) := by simp [norm,lift]
@[simp] theorem lift_scale (p : Pair R) (d : R) (f : R →+* S) :
    (p.scale d).lift f=(p.lift f).scale (f d) := by simp [scale,lift]
@[simp] theorem lift_add (p q : Pair R) (f : R →+* S) :
    (p.add q).lift f=(p.lift f).add (q.lift f) := by simp [add,lift]
@[simp] theorem lift_shift (p : Pair R) (d : R) (f : R →+* S) :
    (p.shift d).lift f=(p.lift f).shift (f d) := by simp [shift,lift]

end Pair

variable {R : Type} [CommRing R] [IsDomain R] {L K : R[X]} {g : R}
  {m n r t : ℕ} {p q : Pair R[X]} {b c x y : R}

/-- Leading value on the branch on which C grows at most linearly. -/
structure Gauge (L K : R[X]) (g : R) (m t : ℕ) (p : Pair R[X]) (b x : R) : Prop where
  main : Layer L 3 g
  base : g ≠ 0
  bn : b ≠ 0
  ac : p.a.natDegree ≤ m+2
  bc : Layer p.b m b
  val : Layer (p.norm L K) (m+3+t) (g*b*x)

namespace Gauge
theorem scale {z : R[X]} {a : R} (h : Gauge L K g m t p b x)
    (w : Layer z r a) (v : a ≠ 0) :
    Gauge L K g (m+r) (t+r) (p.scale z) (a*b) (a*x) := by
  refine ⟨h.main,h.base,mul_ne_zero v h.bn,?_,(w.mul h.bc).reindex (by omega),?_⟩
  · exact natDegree_mul_le.trans ((Nat.add_le_add w.le h.ac).trans (by omega))
  rw [Pair.norm_scale]
  exact ((w.sq.mul h.val).reindex (by omega)).rep (by ring)

omit [IsDomain R] in
theorem aux_layer (h : Gauge L K g m t p b x) (u : Gauge L K g n t q c y) :
    Layer (p.aux q L) (3+m+n) (g*b*c) := by
  have a : Layer (p.a*q.b+q.a*p.b) (3+m+n) 0 := by
    apply Layer.of_lt
    refine (natDegree_add_le _ _).trans_lt (max_lt ?_ ?_)
    · exact natDegree_mul_le.trans_lt ((Nat.add_le_add h.ac u.bc.le).trans_lt (by omega))
    exact natDegree_mul_le.trans_lt ((Nat.add_le_add u.ac h.bc.le).trans_lt (by omega))
  exact (a.add ((h.main.mul h.bc).mul u.bc)).rep (zero_add _)

theorem cross_bound (h : Gauge L K g m t p b x) (u : Gauge L K g n t q c y)
    (d : n ≤ m) : (p.cross q).natDegree ≤ m+t := by
  apply (h.aux_layer u).peel (mul_ne_zero (mul_ne_zero h.base h.bn) u.bn)
  rw [mul_comm,Pair.mixed]
  refine (natDegree_sub_le _ _).trans (max_le ?_ ?_)
  · exact (u.bc.sq.mul h.val).le.trans (by omega)
  exact (h.bc.sq.mul u.val).le.trans (by omega)

end Gauge
end
end A366724.Horizon
#print axioms A366724.Horizon.Gauge.cross_bound

