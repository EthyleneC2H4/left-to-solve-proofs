import CycleMesh
import RidgeLines
namespace A366724.Bay.Cycle

abbrev Mark := ℕ
def full (g : Mesh) (f : ℤ → ℤ → Bool) :=
  Ridge.batch (fun v ↦ Ridge.batch (fun u ↦ f u v) g.a.toNat) g.b.toNat

theorem full_spec {g : Mesh} {f : ℤ → ℤ → Bool} (h : full g f=true)
    {i j : ℤ} (a : 0 ≤ i) (b : i < g.a) (c : 0 ≤ j) (d : j < g.b) : f i j=true := by
  unfold full at h
  have k := Ridge.take h (i:=j.toNat) (by omega)
  have l := Ridge.take k (i:=i.toNat) (by omega)
  rwa [Int.toNat_of_nonneg a,Int.toNat_of_nonneg c] at l

structure Grid where
  g : Mesh
  code : ℕ

namespace Grid
open A366724.Bay.Orbit
def read (q : Grid) (i j : ℤ) := (q.code >>> (16*q.g.place i j)) &&& 65535
def vec (p : ℕ) (q : Grid) (i j : ℤ) : Pair (ZMod p) :=
  let t := q.read i j
  if t=0 then ⟨1,0⟩ else ⟨((t:ZMod p)-1),1⟩

def edge (p : ℕ) [Fact p.Prime] (q : Grid) (a b i j : ℤ) :=
  let v := vec p q i j
  let s := vec p q a b
  let u := vec p q (i+a) (j+b)
  let w := vec p q (i-a) (j-b)
  Lock v s u w ∧ Lock v s w u

instance (p : ℕ) [Fact p.Prime] (q : Grid) (a b i j : ℤ) :
    Decidable (edge p q a b i j) := by unfold edge Lock force;infer_instance

def pulse (p : ℕ) [Fact p.Prime] (q : Grid) (a b : ℤ) :=
  full q.g (fun i j ↦ decide (edge p q a b i j))

variable {q : Grid} {p : ℕ} [Fact p.Prime] {a b : ℤ}
omit [Fact p.Prime] in
theorem reduce (live : q.g.Live) (i j a b : ℤ) :
    q.vec p (q.g.x i j+a) (q.g.y j+b)=q.vec p (i+a) (j+b) := by
  simp only [vec,read,(Mesh.self live).at_place]
  rfl

theorem safe (live : q.g.Live) (h : pulse p q a b=true) (i j : ℤ) :
    edge p q a b i j := by
  obtain ⟨r,s,t,u⟩ := Mesh.inside live i j
  have f : edge p q a b (q.g.x i j) (q.g.y j) := of_decide_eq_true
    (full_spec h r s t u)
  have k := reduce (p:=p) live i j 0 0
  simp only [add_zero] at k
  simp only [edge,k,sub_eq_add_neg,reduce live] at f ⊢
  exact f

end Grid
end A366724.Bay.Cycle
#print axioms A366724.Bay.Cycle.Grid.safe
