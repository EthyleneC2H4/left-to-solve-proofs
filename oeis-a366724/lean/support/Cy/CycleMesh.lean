import OrbitLock
import Mathlib.FieldTheory.Finite.Basic

namespace A366724.Bay.Cycle

structure Mesh where
  a : ℤ
  b : ℤ
  r : ℤ
deriving DecidableEq

namespace Mesh

def Live (g : Mesh) := 0 < g.a ∧ 0 < g.b
instance (g : Mesh) : Decidable g.Live := by unfold Live;infer_instance

def x (g : Mesh) (i j : ℤ) := (i+g.r*(j/g.b))%g.a
def y (g : Mesh) (j : ℤ) := j%g.b
def place (g : Mesh) (i j : ℤ) : ℕ :=
  (g.x i j+g.a*g.y j).toNat

def Sub (g h : Mesh) := h.Live ∧ h.a ∣ g.a ∧ h.b ∣ g.b ∧
  h.a ∣ h.r*(g.b/h.b)-g.r
instance (g h : Mesh) : Decidable (g.Sub h) := by unfold Sub;infer_instance

variable {g h : Mesh}

theorem Sub.shift (s : g.Sub h) (i j u v : ℤ) :
    h.x (i+g.a*u-g.r*v) (j+g.b*v)=h.x i j ∧ h.y (j+g.b*v)=h.y j := by
  obtain ⟨⟨_,b⟩,⟨l,c⟩,p,⟨t,d⟩⟩ := s
  have e := Int.mul_ediv_cancel' p
  rw [show j+g.b*v=j+h.b*((g.b/h.b)*v) by rw [← mul_assoc,e]]
  refine ⟨?_,Int.add_mul_emod_self_left _ _ _⟩
  unfold x
  rw [Int.add_mul_ediv_left _ _ b.ne']
  rw [show i+g.a*u-g.r*v+h.r*(j/h.b+g.b/h.b*v)=
       i+h.r*(j/h.b)+h.a*(l*u+t*v) by linear_combination u*c+v*d]
  exact Int.add_mul_emod_self_left _ _ _

theorem Sub.reduce (s : g.Sub h) (i j u v : ℤ) :
    h.x (g.x i j+u) (g.y j+v)=h.x (i+u) (j+v) ∧ h.y (g.y j+v)=h.y (j+v) := by
  let m := j/g.b
  let n := (i+g.r*m)/g.a
  have t : g.x i j+u=i+u+g.a*(-n)-g.r*(-m) := by
    unfold x n m
    linear_combination Int.emod_add_mul_ediv (i+g.r*(j/g.b)) g.a
  have k : g.y j+v=j+v+g.b*(-m) := by
    unfold y m
    linear_combination Int.emod_add_mul_ediv j g.b
  rw [t,k]
  exact s.shift _ _ _ _

theorem Sub.at_place (s : g.Sub h) (i j u v : ℤ) :
    h.place (g.x i j+u) (g.y j+v)=h.place (i+u) (j+v) := by
  rw [place,(s.reduce i j u v).1,(s.reduce i j u v).2]
  rfl

theorem self (s : g.Live) : g.Sub g := by
  refine ⟨s,dvd_refl _,dvd_refl _,?_⟩
  rw [Int.ediv_self s.2.ne',mul_one,sub_self];exact dvd_zero _

theorem inside (s : g.Live) (i j : ℤ) :
    0 ≤ g.x i j ∧ g.x i j < g.a ∧ 0 ≤ g.y j ∧ g.y j < g.b :=
  ⟨Int.emod_nonneg _ s.1.ne',Int.emod_lt_of_pos _ s.1,
   Int.emod_nonneg _ s.2.ne',Int.emod_lt_of_pos _ s.2⟩

end Mesh
end A366724.Bay.Cycle
#print axioms A366724.Bay.Cycle.Mesh.Sub.at_place
