import FjordFinal

/- LarchCoeff -/
section
namespace A366724.Larch
open Finset 
noncomputable section

open Ample Cairn Chart
variable {a b c d m n p k i x : ℕ}

structure Q where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ
  deriving DecidableEq

def Q.val (f : Q) (z : ZMod p) : ZMod p := f.a+f.b*z+f.c*z^2+f.d*z^3

def Q.cm (p : ℕ) (f : Q) : Q := ⟨f.a%p,f.b%p,f.c%p,f.d%p⟩
def Q.add (f g : Q) : Q := ⟨f.a+g.a,f.b+g.b,f.c+g.c,f.d+g.d⟩
def Q.scale (v : ℕ) (f : Q) : Q := ⟨v*f.a,v*f.b,v*f.c,v*f.d⟩
def Q.shift (p : ℕ) (f : Q) : Q :=
  ⟨96*f.d,f.a+82*(p-1)*f.d,f.b+13*f.d,f.c+2*(p-1)*f.d⟩

def mul (p : ℕ) (f g : Q) : Q :=
  (f.scale g.a |>.add ((f.scale g.b |>.add ((f.scale g.c |>.add
    ((f.scale g.d).shift p)).shift p)).shift p)).cm p

theorem reduce (n : ℕ) : ((n%p:ℕ):ZMod p)=n :=
  (ZMod.natCast_eq_natCast_iff _ _ _).mpr (by rw [Nat.ModEq,Nat.mod_mod])

theorem neg (h : 0 < p) : ((p-1:ℕ):ZMod p)= -1 := by
  rw [Nat.cast_sub h,Nat.cast_one,ZMod.natCast_self,zero_sub]

theorem Q.cm_val (f : Q) (z : ZMod p) : (f.cm p).val z=f.val z := by
  simp only [Q.val,Q.cm,reduce]

theorem Q.add_val (f g : Q) (z : ZMod p) : (f.add g).val z=f.val z+g.val z := by
  simp only [Q.val,Q.add,Nat.cast_add]
  ring

theorem Q.scale_val (f : Q) (v : ℕ) (z : ZMod p) : (f.scale v).val z=v*f.val z := by
  simp only [Q.val,Q.scale,Nat.cast_mul]
  ring

theorem Q.shift_val (f : Q) (h : 0 < p) {z : ZMod p} (v : R z=0) :
    (f.shift p).val z=z*f.val z := by
  simp only [Q.val,Q.shift,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,neg h]
  unfold R at v
  linear_combination -(f.d:ZMod p)*v

theorem val_mul (f g : Q) (h : 0 < p) {z : ZMod p} (v : R z=0) :
    (mul p f g).val z=f.val z*g.val z := by
  simp only [mul,Q.cm_val,Q.add_val,Q.shift_val _ h v,Q.scale_val]
  unfold Q.val
  ring

end
end A366724.Larch
#print axioms A366724.Larch.reduce
#print axioms A366724.Larch.neg
#print axioms A366724.Larch.Q.cm_val
#print axioms A366724.Larch.Q.add_val
#print axioms A366724.Larch.Q.scale_val
#print axioms A366724.Larch.Q.shift_val
#print axioms A366724.Larch.val_mul
end

/- LarchPower -/
section
namespace A366724.Larch
open Finset 
noncomputable section

open Ample Cairn Chart
variable {a b c d m n p k i x : ℕ}

def power (p : ℕ) : ℕ → ℕ → Q
  | 0,_ => ⟨1,0,0,0⟩
  | j+1,n =>
    if n=0 then ⟨1,0,0,0⟩ else
    let b := power p j (n/2)
    let c := mul p b b
    if n%2=0 then c else (c.shift p).cm p

theorem val_power (h : 0 < p) {z : ZMod p} (v : R z=0) (j : ℕ) (t : n < 2^j) :
    (power p j n).val z=z^n := by
  induction j generalizing n with
  | zero =>
    have : n=0 := by omega
    simp [this,power,Q.val]
  | succ j ih =>
    rw [power]
    split
    · rename_i x
      simp [x,Q.val]
    have s : n/2 < 2^j := by rw [pow_succ] at t;omega
    dsimp only
    split
    · rw [val_mul _ _ h v,ih s,← pow_add,show n/2+n/2=n by omega]
    rw [Q.cm_val,Q.shift_val _ h v,val_mul _ _ h v,ih s,← pow_add,← pow_succ',
      show n/2+n/2+1=n by omega]

def linear (p a : ℕ) : Q := ⟨(p-1)*a,1,0,0⟩

theorem val_linear (h : 0 < p) (z : ZMod p) (a : ℕ) :
    (linear p a).val z=z-a := by
  simp only [linear,Q.val,Nat.cast_mul,neg h,Nat.cast_one,Nat.cast_zero]
  ring

def norm (p : ℕ) (f : Q) :=
  mul p (mul p (linear p f.a) (linear p f.b))
    (mul p (linear p f.c) (linear p f.d))

def congruent (p : ℕ) (u f : Q) : Bool :=
  decide (mul p ((power p 14 p).add ⟨0,p-1,0,0⟩) u=norm p f)

def options (p : ℕ) (f : Q) : List ℕ :=
  [f.a%p,f.b%p,f.c%p,f.d%p]

theorem from_norm (h : p.Prime) (v : R (x:ZMod p)=0) (f : Q)
    (t : (norm p f).val (x:ZMod p)=0) : x%p ∈ options p f := by
  let : Fact p.Prime := ⟨h⟩
  simp only [norm,val_mul _ _ h.pos v,val_linear h.pos,
    mul_eq_zero,sub_eq_zero,ZMod.natCast_eq_natCast_iff,Nat.ModEq] at t
  simp only [options,List.mem_cons,List.not_mem_nil,or_false]
  tauto

theorem zero_aux (h : p.Prime) (v : R (x:ZMod p)=0) (u w : Q)
    (s : w.val (x:ZMod p)=(x:ZMod p)^p) :
    (mul p (w.add ⟨0,p-1,0,0⟩) u).val (x:ZMod p)=0 := by
  let : Fact p.Prime := ⟨h⟩
  have e : Q.val ⟨0,p-1,0,0⟩ (x:ZMod p)= -(x:ZMod p) := by simp [Q.val,neg h.pos]
  rw [val_mul _ _ h.pos v,Q.add_val,s,e,ZMod.pow_card,add_neg_cancel,zero_mul]

theorem fermat (h : p.Prime) (l : p < 16384) (v : R (x:ZMod p)=0) (u f : Q)
    (t : congruent p u f=true) : x%p ∈ options p f := by
  apply from_norm h v
  unfold congruent at t
  have e := of_decide_eq_true t
  rw [← e]
  exact zero_aux h v u _ (val_power h.pos v 14 l)

end
end A366724.Larch
#print axioms A366724.Larch.val_power
#print axioms A366724.Larch.val_linear
#print axioms A366724.Larch.from_norm
#print axioms A366724.Larch.zero_aux
#print axioms A366724.Larch.fermat
end

/- LarchVerify -/
section
namespace A366724.Larch
open Finset 
noncomputable section

open Ample Cairn Chart
variable {a b c d m n p k i x : ℕ}

def read4 (a : ℕ) : Q :=
  ⟨a%16384,(a>>>14)%16384,(a>>>28)%16384,(a>>>42)%16384⟩

def cert (w p : ℕ) := congruent p (read4 (w>>>56)) (read4 w)

def divisors (d : ℕ) : List ℕ :=
  ((List.range 108).map fun i ↦ i+2).filter fun q ↦ decide (q^2 ≤ d ∧ q ∣ d)

theorem primal (pos : 2 ≤ d) (l : d < 11963) (h : divisors d=[]) : d.Prime := by
  by_contra v
  have a := Nat.minFac_sq_le_self (by omega) v
  have k := (Nat.minFac_prime (show d ≠ 1 by omega)).two_le
  have y : d.minFac < 110 := by nlinarith
  have m : d.minFac ∈ divisors d := List.mem_filter.mpr
    ⟨List.mem_map.mpr ⟨d.minFac-2,List.mem_range.mpr (by omega),by omega⟩,
      decide_eq_true ⟨a,Nat.minFac_dvd d⟩⟩
  simp [h] at m

def composites (d q : ℕ) : List ℕ :=
  ((Cairn.roots q).flatMap fun i ↦
    (List.range (d/q+1)).map fun j ↦ i+q*j).filter (Cairn.root d)

theorem split (t : x < d) (v : R (x:ℤ)%d=0)
    (m : 0 < p) (pq : p ∣ d) : x ∈ composites d p := by
  have u := (Int.ofNat_dvd.mpr pq).trans (Int.dvd_of_emod_eq_zero v)
  have y : R (↑(x%p:ℕ):ℤ)%p=0 := by
    rw [← (Fjord.modR (Fjord.cm x p)).eq]
    exact Int.emod_eq_zero_of_dvd u
  refine List.mem_filter.mpr ⟨List.mem_flatMap.mpr ⟨x%p,
    List.mem_filter.mpr ⟨List.mem_range.mpr (Nat.mod_lt _ m),yes_root y⟩,
    List.mem_map.mpr ⟨x/p,List.mem_range.mpr ?_,Nat.mod_add_div x p⟩⟩,yes_root v⟩
  exact Nat.lt_succ_of_le (Nat.div_le_div_right t.le)

def shortlist (w d : ℕ) :=
  match divisors d with
  | [] => if d < 2 ∨ cert w d=false then Cairn.roots d
    else (options d (read4 w)).filter (Cairn.root d)
  | q::_ => composites d q

theorem covered (w : ℕ) (l : d < 11963) (t : x < d) (v : R (x:ℤ)%d=0) :
    x ∈ shortlist w d := by
  unfold shortlist
  split
  · rename_i u
    split
    · exact List.mem_filter.mpr ⟨List.mem_range.mpr t,yes_root v⟩
    rename_i j
    have h := primal (by omega) l u
    have y := (ZMod.intCast_zmod_eq_zero_iff_dvd _ d).mpr (Int.dvd_of_emod_eq_zero v)
    unfold R at y
    push_cast at y
    have s := fermat h (by omega) (x:=x) y (read4 (w>>>56)) (read4 w)
      (show cert w d=true by simp at j;exact j.2)
    rw [Nat.mod_eq_of_lt t] at s
    exact List.mem_filter.mpr ⟨s,yes_root v⟩
  rename_i q l' e
  have u : q ∈ divisors d := by rw [e];exact List.mem_cons_self
  obtain ⟨_,r⟩ := List.mem_filter.mp u
  have a : q^2 ≤ d ∧ q ∣ d := of_decide_eq_true r
  apply split t v _ a.2
  exact Nat.pos_of_dvd_of_pos a.2 (by omega)

end
end A366724.Larch
#print axioms A366724.Larch.primal
#print axioms A366724.Larch.split
#print axioms A366724.Larch.covered
end


