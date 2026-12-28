import BayProjection
namespace A366724.Bay.Binary
open A366724.Ark (strip_factor)

variable {n m d u v x y a b : ℤ}

theorem Square.narrow (h : Square m x y) (e : d ∣ m) : Square d x y := by
  obtain ⟨r,s,t,k⟩ := h
  exact ⟨r,s,e.trans t,e.trans k⟩

theorem Square.descend (h : Square (4*m) (4*x) (4*y)) : Square m x y := by
  obtain ⟨r,s,t,k⟩ := h
  have p : (4:ℤ) ∣ left r s r s :=
    (dvd_sub_right (dvd_mul_right 4 x)).mp ((dvd_mul_right 4 _).trans t)
  have q : (4:ℤ) ∣ right r s r s :=
    (dvd_sub_right (dvd_mul_right 4 y)).mp ((dvd_mul_right 4 _).trans k)
  obtain ⟨⟨g,rfl⟩,l,rfl⟩ := parity p q
  rw [show 4*x-left (2*g) (2*l) (2*g) (2*l)=4*(x-left g l g l) by unfold left;ring] at t
  rw [show 4*y-right (2*g) (2*l) (2*g) (2*l)=4*(y-right g l g l) by unfold right;ring] at k
  exact ⟨g,l,strip_factor (by decide) t,strip_factor (by decide) k⟩

abbrev Z := ZMod 16
def X (a b u v : Z) : Z := a*u+465074887*b*v
def Y (a b u v : Z) : Z := a*v+b*u+3981441552*b*v
def key (a b : Z) := a.val+16*b.val
def sqTable : ℕ := 0x10000002828000000010000828300000001000028280000010000009293
def table (j : ℕ) : ℕ :=
  if j=4 then 0x4444000044444544444400004444000044440000444445444444000044440101 else
  if j=3 then 0xbaba000000000000baba000010110000baba000000000000baba00000001 else 0x1010000aaaa000001010000aaab000001010000aaaa000001010000babb

def Shape (n : ℕ) (x y : Z) : Prop :=
  if n=4 then x.val%4=2 ∧ y.val%8=1 else
  if n=3 then x.val%2=1 ∧ y.val=2 else
  if n=2 then x.val%2=1 ∧ y.val=4 else
  x.val%2=1 ∧ y.val=0

instance (e : ℕ) (x y : Z) : Decidable (Shape e x y) := by unfold Shape;infer_instance

theorem allSquares : ∀ a b : Fin 16,
    let x := (a.val:Z)
    let y := (b.val:Z)
    sqTable.testBit (key (X x y x y) (Y x y x y))=true := by decide +kernel

set_option maxHeartbeats 30000000 in
theorem mask0 : ∀ i j : Fin 16, Shape 0 i.val j.val → ∀ a b : Fin 16,
    sqTable.testBit (key (X i.val j.val a.val b.val) (Y i.val j.val a.val b.val))=true →
    (table 0).testBit (key a.val b.val)=true := by decide +kernel
set_option maxHeartbeats 30000000 in
theorem mask2 : ∀ i j : Fin 16, Shape 2 i.val j.val → ∀ a b : Fin 16,
    sqTable.testBit (key (X i.val j.val a.val b.val) (Y i.val j.val a.val b.val))=true →
    (table 2).testBit (key a.val b.val)=true := by decide +kernel
set_option maxHeartbeats 30000000 in
theorem mask3 : ∀ i j : Fin 16, Shape 3 i.val j.val → ∀ a b : Fin 16,
    sqTable.testBit (key (X i.val j.val a.val b.val) (Y i.val j.val a.val b.val))=true →
    (table 3).testBit (key a.val b.val)=true := by decide +kernel
set_option maxHeartbeats 30000000 in
theorem mask4 : ∀ i j : Fin 16, Shape 4 i.val j.val → ∀ a b : Fin 16,
    sqTable.testBit (key (X i.val j.val a.val b.val) (Y i.val j.val a.val b.val))=true →
    (table 4).testBit (key a.val b.val)=true := by decide +kernel

end A366724.Bay.Binary
#print axioms A366724.Bay.Binary.mask0
#print axioms A366724.Bay.Binary.mask2
#print axioms A366724.Bay.Binary.mask3
#print axioms A366724.Bay.Binary.mask4
