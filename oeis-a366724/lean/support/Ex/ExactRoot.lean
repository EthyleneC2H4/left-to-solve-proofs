import RetStop
import Connect2048
namespace A366724.Orbit
open Local OMA.S_oeis_a366724
theorem crossing2048 {k t : ℕ} (ok : safe t) (hk : 2048 ≤ k)
    (d : SkipData k (word t) t) (notEarly : ¬Early k) (h : HighSkip k t) :
    ∃ v x m i H, Crossing word k v x m i ∧ Phase word score k (start k) i H ∧
      Straight word (start k) i k v ∧ k ≤ 16*v^2 ∧ 16*H^2 < k := by
  obtain ⟨y,z,ty,yz,zt,ys,hy,trip,two⟩ := h
  have ex : ∃ i, i < z ∧ word (i+1)=word i+2 ∧ k ≤ 16*(word i)^2 :=
    ⟨y,yz,ys,hy⟩
  let i := Nat.find ex
  obtain ⟨iz,step,high⟩ : i < z ∧ word (i+1)=word i+2 ∧ k ≤ 16*(word i)^2 :=
    Nat.find_spec ex
  have before (j : ℕ) (ji : j < i) (up : word (j+1)=word j+2) : 16*(word j)^2 < k := by
    by_contra! bad
    exact Nat.find_min ex ji ⟨by omega,up,bad⟩
  have ti : t ≤ i := by
    by_contra! lt
    have q : word (i+1) ≤ word i+1 := safe_controlled ok i lt
    omega
  have hv : 2 ≤ word i := by
    by_contra! small
    have q := Nat.pow_le_pow_left (show word i ≤ 1 by omega) 2
    rw [one_pow] at q
    omega
  obtain ⟨m,hm,run⟩ := earlier_points step iz two before high
  have cap := not_early_bound d.hk notEarly
  have bk := d.earlier
  have top : word (start k)=k :=
    pos_single (Local.actual ok bk.le) (Or.inr ⟨k,0,d.hk,rfl,Or.inl ⟨rfl,rfl⟩⟩)
  have agrees : Agrees word t := fun a ha _ pos ↦ pos_single (Local.actual ok ha) pos
  have band : Strip word k (start k) (i+1) := by
    refine ⟨fun j _ le ↦ cap j (by omega),
      fun j lo _ l ↦ old_rises actual agrees bk.le lo l,?_⟩
    intro a b ba ab end' lt sm
    have := old_rises actual agrees bk.le (i:=b) (by omega) sm
    have := two a (by omega)
    omega
  have unit : Straight word (start k) i k (word i) := by
    intro j bj ji ij small
    have up := band.rise j bj (by omega) small
    have hi := two j (by omega)
    by_contra! bad
    have m' := Nat.pow_le_pow_left ij 2
    have := before j ji (by omega)
    omega
  have lt : word i < k := by have := cap (i+1) (by omega); omega
  have mixed := must_mix actual band unit rfl lt hm run
  let H := Nat.sqrt ((k-1)/16)
  have tiny : 16*H^2 < k := by
    have q : H^2 ≤ (k-1)/16 := Nat.sqrt_le' _
    omega
  have tail : TailUnit word k (start k) i H := by
    intro j _ ji high _
    have a := two j (by omega)
    by_contra! bad
    have n := before j ji (by omega)
    exact high.not_ge (Nat.le_sqrt'.mpr (by omega))
  have past (a : ℕ) (ha : a < start k) : Local.pos (word a) a := Local.actual ok (by omega)
  have fresh (a : ℕ) (ha : a < start k) : word a ≠ k :=
    (Local.before d.hk (past a ha) ha).ne
  have phase : Phase word score k (start k) i H :=
    ⟨actual,band,top,fun j hj ↦ two j (by omega),tail,fresh,
      fun _ _ _ _ top large ↦ witnessed fresh top large⟩
  let x := i-(word i+1)*m
  have reach := (run (word i+1) le_rfl).1
  have start : x < Local.start k := by unfold x; omega
  have vk : word i+2 ≤ k := by have := cap (i+1) (by omega); omega
  refine ⟨word i,x,m,i,H,⟨hv,hm,vk,start,by omega,by omega,Nat.sub_add_cancel reach,?_,past⟩,
    phase,unit,high,tiny⟩
  intro j hj
  have z' := (run (word i+1-j) (by omega)).2
  have := Nat.mul_le_mul_right m hj
  rw [Nat.sub_mul,show i-((word i+1)*m-j*m)=x+j*m by unfold x; omega] at z'
  exact z'

theorem first_out {t : ℕ} (ok : safe t) (bad : ¬safe (t+1)) :
    ∃ k, 2048 ≤ k ∧ SkipData k (word t) t ∧ Early k := by
  obtain ⟨k,_,d,z⟩ := early_or_high ok bad
  have l : 2048 ≤ k := by
    by_contra! lt
    have e := start_mono (by omega : k+1 ≤ 2048)
    have w := d.upper
    exact bad (safe_mono ((passes_iff (by decide : 2 ≤ 2048)).mp Step2048.valid) (by omega))
  refine ⟨k,l,d,?_⟩
  by_contra! late
  obtain ⟨v,x,m,i,H,c,p,u,high,small⟩ := crossing2048 ok l d late (z.resolve_left late)
  exact Return.stop c p u l high small

theorem exact_growth : (type_of% @OMA.S_oeis_a366724.main) ↔ Local.growth := by
  refine ⟨fun main ↦ ?_,from_local_growth⟩
  by_contra h
  obtain ⟨t,ok,bad⟩ := earliest_skip h
  obtain ⟨k,_,_,e⟩ := first_out ok bad
  exact early_failure e main

end A366724.Orbit
namespace A366724.Connected2048
open OMA.R_oeis_a366724_R2

theorem root_iff : (type_of% @OMA.S_oeis_a366724.main) ↔ H1 ∧ H2 ∧ H3 :=
  Orbit.exact_growth.trans Merged.tree_growth.symm

theorem exact_root : (type_of% @OMA.S_oeis_a366724.main) ↔
    (∀ b, Fiber.fires b=false) ∧ Dec19.OrdinaryRest ∧ QuadPath ∧ Sparse :=
  root_iff.trans tree

end A366724.Connected2048
#check @A366724.Orbit.first_out
#check @A366724.Connected2048.root_iff
#check @A366724.Connected2048.exact_root
#print axioms A366724.Orbit.crossing2048
#print axioms A366724.Orbit.first_out
#print axioms A366724.Orbit.exact_growth
#print axioms A366724.Connected2048.root_iff
#print axioms A366724.Connected2048.exact_root
