import PairDouble
namespace A366724.Pair
open Secant Contact
variable {a m d p q u v g y i j r z : ℕ} {data : Sheet}

theorem last_prime : Double 3 2 5 487 :=
  both (data:=[(1,1,[(2,1,1,1,1)]),(1,2,[(19,9,6,9,6)])]) (by decide +kernel)

theorem no487 (e : Sources a m d 5 q) (h : U m d=3) (t : V m d=2) :
    (jval a m d).natAbs%487 ≠ 0 := by
  intro b
  have k : 487 ∣ (jval a m d).natAbs := Nat.dvd_of_mod_eq_zero b
  obtain ⟨z,j,_,_,_,w,f⟩ := e.shape_J
  rw [w] at k
  have pr : Nat.Prime 487 := by norm_num
  rw [h,t] at f
  rcases pr.dvd_mul.mp k with l|l
  · have g := (Nat.prime_dvd_prime_iff_eq pr e.hq).mp (pr.dvd_of_dvd_pow l)
    subst q
    exact last_prime _ _ _ e h t
  exact (by decide +kernel : ¬ 487 ∣ (C 3 2).lcm (2*target)) (l.trans f)

def gate (u v p : ℕ) := if u=3 ∧ v=2 ∧ p=5 then 487 else 0

def firstOK (u v p : ℕ) (data : Sheet) :=
  every (fun r ↦ if baseOK u v p r then
    clear ⟨u,v,p,0,r,1,gate u v p⟩ (byKey data r 0)
  else true) 25

def First (u v p : ℕ) : Prop := ∀ q : ℕ, Double u v p q

theorem first_close (ok : firstOK u v p data=true) : First u v p := by
  intro q a m d e h t
  obtain ⟨r,i,rp,r24,r2,rn,_,ip,w⟩ := e.base
  rw [h,t] at r2
  have f : baseOK u v p r := ⟨rp,r24,r2,rn⟩
  have b := every_spec (i:=r) ok (Nat.lt_succ_of_le (Nat.le_of_dvd (by decide : 0 < 24) r24))
  rw [if_pos f] at b
  obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero ip.ne'
  apply sound b a (common m d) (jval a m d).natAbs i 0
  refine ⟨?_,fun _ ↦ w,by simp,?_⟩
  · change Node u v a _ _
    rw [← h,← t]
    exact view e.hit
  change 0 < gate u v p → (jval a m d).natAbs % gate u v p ≠ 0
  unfold gate
  split
  · next y =>
      rcases y with ⟨rfl,rfl,rfl⟩
      exact fun _ ↦ no487 e h t
  omega

end A366724.Pair
#print axioms A366724.Pair.last_prime
#print axioms A366724.Pair.first_close
