import PoolSound
namespace A366724.Depot
open Local Quartic
variable {v k b t m x y a K i : ℕ} {u : ℕ → ℕ}

def floor24 (k : ℕ) := (k-1)*(k^3+3*k^2+72-10*k)
def width24 (v k : ℕ) :=
  if v=1 then if k=1 then 24 else 0 else 4*v*(v+1)*(3*k+2-2*v)
def ceil24 (v k : ℕ) := floor24 k+width24 v k

structure Occ (v k x : ℕ) : Prop where
  level : v ≤ k
  lo : floor24 k ≤ x
  hi : x ≤ ceil24 v k

theorem cast_floor (h : 1 ≤ k) : (floor24 k : ℤ)=P k := by
  have z : 10*k ≤ k^3+3*k^2+72 := by nlinarith [sq_nonneg ((k:ℤ)-2)]
  rw [floor24,Nat.cast_mul,Nat.cast_sub h,Nat.cast_sub z]
  push_cast
  unfold P
  ring

theorem floor_order (ha : 1 ≤ a) (ak : a ≤ k) : floor24 a ≤ floor24 k := by
  apply Int.ofNat_le.mp
  rw [cast_floor ha,cast_floor (by omega)]
  exact p_strict.monotone ak

theorem ceil_order (hv : 1 ≤ v) (va : v ≤ a) (ak : a ≤ k) : ceil24 v a ≤ ceil24 v k := by
  have e := floor_order (show 1 ≤ a by omega) ak
  unfold ceil24 width24
  split
  · by_cases one : a=1
    · by_cases one' : k=1
      · rw [one,one']
      have z := floor_order (by decide : 1 ≤ 2) (by omega : 2 ≤ k)
      rw [show floor24 2=72 by decide] at z
      rw [one,if_pos rfl,if_neg one',show floor24 1=0 by decide]
      omega
    rw [if_neg one];omega
  exact Nat.add_le_add e (Nat.mul_le_mul_left _ (by omega))

theorem one_position (h : pos 1 x) : ∃ k, Occ 1 k (24*x) := by
  rcases packed_one h with e|⟨k,hk,hx⟩
  · subst x;exact ⟨1,by decide,by decide,by decide⟩
  have y : 24*x=floor24 k := by
    apply Int.ofNat_inj.mp
    rw [Nat.cast_mul,cast_floor hk]
    exact hx
  exact ⟨k,hk,y.ge,by rw [ceil24,y];omega⟩

theorem converted (hv : 2 ≤ v) (h : Cross.located v x k) : Occ v k (24*(x+1)) := by
  have vk := (as_pos h).2.1
  obtain ⟨l,r⟩ := Rigid.slot_cap hv h
  have b := cast_floor (show 1 ≤ k by omega)
  have eq : (width24 v k:ℤ)=Rigid.W v k := by
    rw [width24,if_neg (by omega),Nat.cast_mul,Nat.cast_sub (by omega)]
    push_cast;unfold Rigid.W;ring
  refine ⟨vk,?_,?_⟩
  · apply Int.ofNat_le.mp
    rw [b]
    exact_mod_cast l
  apply Int.ofNat_le.mp
  rw [ceil24,Nat.cast_add,b,eq]
  exact_mod_cast r

/-- x is the last scaled position and y its predecessor. -/
structure Endpoints (v K b x y : ℕ) : Prop where
  final : Occ v K x
  prev : Occ v b y
  older : ∀ i ≤ v, 1 ≤ i → ∃ z j, Occ v j z ∧ z+i*x=(i+1)*y

theorem endings (hv : 2 ≤ v) (p : Cross.path v x m u) :
    Endpoints v (u (v+1)) (u v) (24*(x+(v+1)*m+1)) (24*(x+v*m+1)) := by
  refine ⟨converted hv (p _ le_rfl),converted hv (p _ (by omega)),?_⟩
  intro i le _
  refine ⟨_,_,converted hv (p (v-i) (by omega)),?_⟩
  rw [Nat.sub_mul]
  have a := Nat.mul_le_mul_right m le
  have e : v*m-i*m+i*m=v*m := Nat.sub_add_cancel a
  linarith only [e]

theorem pair_one (t m : ℕ) (g : ∀ i < 1+2, i*m ≤ t ∧ pos 1 (t-i*m)) :
    ∃ K b, Endpoints 1 K b (24*t) (24*(t-m)) := by
  have a := (g 0 (by decide)).2
  rw [zero_mul,Nat.sub_zero] at a
  have b := (g 1 (by decide)).2
  rw [one_mul] at b
  obtain ⟨K,x⟩ := one_position a
  obtain ⟨c,y⟩ := one_position b
  refine ⟨K,c,x,y,?_⟩
  intro i l u
  have d := g 2 (by decide)
  obtain ⟨k,f⟩ := one_position d.2
  exact ⟨24*(t-2*m),k,f,by rw [show i=1 by omega];omega⟩
end A366724.Depot
#print axioms A366724.Depot.endings
#print axioms A366724.Depot.pair_one
