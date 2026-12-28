import ValeForm

namespace A366724.Vale
open A366724.Ark (Hits Mods select bits valid periodic_bit mod_lt read_mod)
variable {p i j m g u t r n h : ℕ} {x b k a c : ℤ} {w : Hits} {ps : Mods}

theorem survives (ok : valid g ps = true) (lj : j < n)
    (sq : norm (432*b+g*(x+j)) b (g*k)=(r:ℤ)*r) :
    (select b x n (parameters g k ps)).testBit j=true := by
  induction ps with
  | nil =>
    simp only [select,parameters,List.map_nil,bits,Nat.shiftLeft_eq,one_mul,
      Nat.testBit_two_pow_sub_one,decide_eq_true lj]
  | cons v ps ih =>
    obtain ⟨p,u⟩ := v
    simp only [valid,List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨l,z⟩,s⟩ := ok
    have hp : 0 < p := by omega
    simp only [parameters,List.map_cons,select,Nat.testBit_and,Bool.and_eq_true]
    refine ⟨?_,ih s⟩
    apply periodic_bit hp (mod_lt _ hp) lj
    apply page_bit (Nat.mod_lt _ hp) (Nat.mod_lt _ hp) (r:=r*u)
    apply rel_mod hp z sq
    rw [ZMod.natCast_mod,Nat.cast_add,read_mod _ hp,Int.cast_add,Int.cast_natCast]

theorem actual_square (h : norm a b c=(r:ℤ)*r) (e : 0 < r) : maybe a b c=true := by
  simp only [maybe,h,Int.natAbs_mul,Int.natAbs_natCast,Bool.and_eq_true,decide_eq_true_eq]
  have q : Nat.sqrt (r*r)=r := Nat.sqrt_eq r
  rw [q]
  exact ⟨rfl,by positivity⟩

end A366724.Vale
#print axioms A366724.Vale.survives
#print axioms A366724.Vale.actual_square
