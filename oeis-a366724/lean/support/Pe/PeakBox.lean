import PeakProjection
namespace A366724.Peak.Binary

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
  exact ⟨g,l,Ark.strip_factor (by decide) t,Ark.strip_factor (by decide) k⟩

abbrev Z := ZMod 16
def X (a b u v : Z) : Z := a*u+422*b*v
def Y (a b u v : Z) : Z := a*v+b*u+848*b*v
def key (a b : Z) := a.val+16*b.val
def sqTable : ℕ := 0x808000000602000080800000124200008080000006020000808000000353
def table : ℕ := 0xaaaa888800003636aaaacccc00007373aaaa888800002626aaaacccc00007373
def Fits (x y : Z) : Prop :=
  (x.val%4=1 ∧ y.val%4=0) ∨ (x.val%8=2 ∧ y.val%8=4) ∨ (x.val%2=1 ∧ y.val%4=3)

instance (x y : Z) : Decidable (Fits x y) := by unfold Fits;infer_instance

theorem allSquares : ∀ a b : Fin 16,
    let x := (a.val:Z)
    let y := (b.val:Z)
    sqTable.testBit (key (X x y x y) (Y x y x y))=true := by decide +kernel

set_option maxHeartbeats 30000000 in
theorem mask : ∀ i j : Fin 16, Fits i.val j.val → ∀ a b : Fin 16,
    sqTable.testBit (key (X i.val j.val a.val b.val) (Y i.val j.val a.val b.val))=true →
    table.testBit (key a.val b.val)=true := by decide +kernel

end A366724.Peak.Binary
#print axioms A366724.Peak.Binary.mask
