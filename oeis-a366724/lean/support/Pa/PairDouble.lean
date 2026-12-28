import PairWalk
namespace A366724.Pair
open Secant Contact

abbrev Sheet := List (ℕ × ℕ × Plan)

def byKey (data : Sheet) (r z : ℕ) : Plan :=
  match data with
  | [] => []
  | (x,y,f)::ds => if x=r ∧ y=z then f else byKey ds r z

def baseOK (u v p r : ℕ) : Prop :=
  0 < r ∧ r ∣ 24 ∧ r^2 ∣ C u v ∧ ¬ p ∣ r

instance (u v p r : ℕ) : Decidable (baseOK u v p r) := by
  unfold baseOK
  infer_instance

def bothOK (u v p q : ℕ) (data : Sheet) :=
  decide (¬ p ∣ v*target) &&
  every (fun r ↦ if baseOK u v p r ∧ ¬q ∣ r then
    every (fun z ↦ if 0 < z ∧ r^2*z ∣ C u v ∧ ¬ q ∣ z then
      clear ⟨u,v,p,q,r,z,0⟩ (byKey data r z)
    else true) (C u v+1)
  else true) 25

variable {a m d p q u v r z : ℕ} {data : Sheet}

theorem Cpos (s : Size u v) : 0 < C u v := by
  have f : 0 < 24*v := Nat.mul_pos (by decide) s.vp
  exact Nat.div_pos (Nat.le_of_dvd f (Nat.gcd_dvd_right _ _)) (fine_pos s.vp)

theorem both_close (ok : bothOK u v p q data = true)
    (e : Sources a m d p q) (h : U m d=u) (t : V m d=v) : False := by
  subst u v
  rw [bothOK,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨r,i,rp,r24,r2,x,y,ip,g⟩ := e.base
  obtain ⟨z,j,zp,zq,jp,b,_⟩ := e.shape_J
  have l := e.both_bound ok.1 g x y b zq
  have h1 := every_spec (n:=25) (i:=r) ok.2 (Nat.lt_succ_of_le
    (Nat.le_of_dvd (by decide : 0 < 24) r24))
  have c : baseOK (U m d) (V m d) p r := ⟨rp,r24,r2,x⟩
  rw [if_pos (And.intro c y)] at h1
  have zb := Nat.le_of_dvd (Cpos e.shape) ((dvd_mul_left z _).trans l)
  have h2 := every_spec (i:=z) h1 (Nat.lt_succ_of_le zb)
  rw [if_pos (And.intro zp (And.intro l zq))] at h2
  obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero ip.ne'
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero jp.ne'
  exact sound h2 a (common m d) (jval a m d).natAbs i j
    ⟨view e.hit,fun _ ↦ g,fun _ ↦ b,by simp⟩

def Double (u v p q : ℕ) : Prop :=
  ∀ a m d : ℕ, Sources a m d p q → U m d=u → V m d=v → False

theorem both (ok : bothOK u v p q data=true) : Double u v p q :=
  fun _ _ _ ↦ both_close ok

end A366724.Pair
#print axioms A366724.Pair.both
