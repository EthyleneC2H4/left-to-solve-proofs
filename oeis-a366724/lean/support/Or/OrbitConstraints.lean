import OrbitBridge
namespace A366724.Bay.Orbit
open WeierstrassCurve WeierstrassCurve.Affine MW

theorem raw_link {P : W.Point} {n d : ℤ} (v : 0 < d) (y : 2*d < n)
    (h : coord P=(n:ℚ)/d-2) : d*((raw P).a+2*(raw P).b)=n*(raw P).b := by
  have u : 0 < (d:ℚ) := by exact_mod_cast v
  cases P with
  | zero =>
    have e : (2:ℚ)*d < n := by exact_mod_cast y
    exact ((sub_pos.mpr ((lt_div_iff₀ u).mpr e)).ne h).elim
  | some x t f =>
    change x=(n:ℚ)/d-2 at h
    have e : (x.num:ℚ)/x.den=(n:ℚ)/d-2 := x.num_div_den.trans h
    have a : (x.den:ℚ) ≠ 0 := by exact_mod_cast x.den_nz
    field_simp at e
    have j : (d:ℚ)*(x.num+2*x.den)=n*x.den := by linarith only [e]
    simp only [raw]
    exact_mod_cast j

variable {p : ℕ} {x m i j n d : ℤ} {P : W.Point} {k : Pair (ZMod p)}

theorem link (v : 0 < d) (y : 2*d < n)
    (h : coord P=(n:ℚ)/d-2) (z : Red P k) : (d:ZMod p)*(k.a+2*k.b)=n*k.b := by
  have b := congrArg (Int.castRingHom (ZMod p)) (raw_link v y h)
  simp only [map_add,map_mul,map_ofNat,Int.coe_castRingHom] at b
  obtain ⟨u,rfl⟩ := z
  simp only [Pair.byVal,residue,Pair.map,Int.coe_castRingHom]
  linear_combination u*b

def Consistent (p : ℕ) (l : Table) (w : ℤ) (r s : ZMod p) :=
  let a := vec p l w
  let b := vec p l (w+1)
  (5*r+126*s-318)*(a.a+2*a.b)=2*(25577*r-103590*s-206658)*a.b ∧
  (71*r+394*s-433)*(b.a+2*b.b)=2*(69184*r+111346*s-116989)*b.b

variable {l : Table} {t : ℤ} [Fact p.Prime]

theorem both (r : Ready p l t) (e : plane x m=0) (s : 6 ≤ m)
    (f : point e s=word i j) :
    Consistent p l (i+t*j) x m := by
  have b : Red (point e s) (vec p l (i+t*j)) := f.symm ▸ all_words r i j
  have c : Red (point e s+A) (vec p l (i+t*j+1)) := by
    rw [f,show word i j+A=word (i+1) j by rw [word,word,add_zsmul,one_zsmul];abel,
      show i+t*j+1=i+1+t*j by ring]
    exact all_words r _ _
  have y := (MW.between e s).1
  have h := project e s
  have v := link h.1 (n:=num x m) (by omega) (P:=point e s) rfl b
  have z := link (d:=D1 x m) (n:=N1 x m)
      (by unfold D1;omega) (by unfold D1 N1;omega) (fixed e s) c
  unfold den num at v
  unfold D1 N1 at z
  push_cast at v z
  exact ⟨v,z⟩

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.both
