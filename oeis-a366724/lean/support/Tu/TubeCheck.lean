import TubeCore

namespace A366724.Tube
def lead (u v x : ℤ) := v*x+(v^2-2*u^2)
def offset (u v a d : ℤ) := v*a+(v^2-2*u^2)*d
def leading (u v t d : ℤ) :=
  t*(t^2+(v^4-12*(u*(u+v))^2)*d^2)-4*(u^2*(u+v)^2*(2*u+v)^2)*d^3

def test (u v N a d : ℤ) (r : ℕ) :=
  0 < d ∧ 64*N^2 ≤ d ∧ 253*64+100*u < 6400*u*(r:ℤ) ∧
  0 < offset u v a d ∧ leading u v (offset u v a d) d < 0 ∧
  0 < leading u v (offset u v (a+1) d) d

instance (u v N a d : ℤ) (r : ℕ) : Decidable (test u v N a d r) := by
  unfold test
  infer_instance

def verified (u v N : ℤ) :=
  ∃ (a d : ℤ) (r : ℕ), test u v N a d r ∧ Strip (data u v) r a d 10000 N

end A366724.Tube
