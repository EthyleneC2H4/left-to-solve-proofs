import ArkProjection
namespace A366724.Ark.Binary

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
def X (a b u v : Z) : Z := a*u+14022131*b*v
def Y (a b u v : Z) : Z := a*v+b*u+57925260*b*v
def key (a b : Z) := a.val+16*b.val
def sqTable : ℕ := 0x1000002828000000100000828300001000000028280000100000009293

def table (even : Bool) : ℕ := if even then
  0x1111000011114445111100001111000011110000111144451111000011110101
  else 0x10100000aaaa000010100000aaab000010100000aaaa000010100000babb

def Shape (e : Bool) (x y : Z) : Prop :=
  if e then x.val%4=0 ∧ y.val%8=5 else x.val%2=1 ∧ y.val%8=0

instance (e : Bool) (x y : Z) : Decidable (Shape e x y) := by unfold Shape;infer_instance

theorem allSquares : ∀ a b : Fin 16,
    let x := (a.val:Z)
    let y := (b.val:Z)
    sqTable.testBit (key (X x y x y) (Y x y x y))=true := by decide +kernel

set_option maxHeartbeats 30000000 in
theorem mask_even : ∀ i j : Fin 16, Shape true i.val j.val → ∀ a b : Fin 16,
    sqTable.testBit (key (X i.val j.val a.val b.val) (Y i.val j.val a.val b.val))=true →
    (table true).testBit (key a.val b.val)=true := by decide +kernel

set_option maxHeartbeats 30000000 in
theorem mask_odd : ∀ i j : Fin 16, Shape false i.val j.val → ∀ a b : Fin 16,
    sqTable.testBit (key (X i.val j.val a.val b.val) (Y i.val j.val a.val b.val))=true →
    (table false).testBit (key a.val b.val)=true := by decide +kernel

end A366724.Ark.Binary
#print axioms A366724.Ark.Binary.mask_even
#print axioms A366724.Ark.Binary.mask_odd
