import PairFirst

namespace A366724.Pair
open Secant Contact

variable {a m d u v p q z c k : ℕ} {data : Sheet}

theorem parts (w : z ∣ c.lcm (v*target)) :
    ∃ k : ℕ, k ∣ c.lcm v ∧ (z=k ∨ z=k*target) := by
  have t : z ∣ target*c.lcm v := by
    apply w.trans
    apply Nat.lcm_dvd
    · exact (Nat.dvd_lcm_left _ _).trans (dvd_mul_left _ _)
    rw [mul_comm v]
    exact mul_dvd_mul (dvd_refl _) (Nat.dvd_lcm_right _ _)
  have b : z ∣ z.gcd target*c.lcm v := dvd_gcd_mul_of_dvd_mul t
  rcases prime.eq_one_or_self_of_dvd (z.gcd target) (Nat.gcd_dvd_right _ _) with h|h
  · rw [h,one_mul] at b
    exact ⟨z,b,.inl rfl⟩
  have r := Nat.gcd_dvd_left z target
  rw [h] at r b
  obtain ⟨k,rfl⟩ := r
  exact ⟨k,Nat.dvd_of_mul_dvd_mul_left prime.pos b,.inr (mul_comm _ _)⟩

def rightOK (u v q : ℕ) (data : Sheet) :=
  let l := (C u v).lcm v
  every (fun k ↦ if 0 < k ∧ k ∣ l ∧ ¬q ∣ k then
    clear ⟨u,v,0,q,1,k,0⟩ (byKey data 0 k) &&
    clear ⟨u,v,0,q,1,k*target,0⟩ (byKey data 0 (k*target))
  else true) (l+1)

def Second (u v q : ℕ) : Prop := ∀ p : ℕ, Double u v p q

theorem right_close (ok : rightOK u v q data=true) : Second u v q := by
  intro p a m d e h t
  subst u v
  obtain ⟨z,j,zp,zq,jp,b,f⟩ := e.shape_J
  obtain ⟨k,l,g⟩ := parts f
  have d1 : k ∣ z := g.elim (fun a ↦ dvd_of_eq a.symm)
    (fun a ↦ (dvd_mul_right _ target).trans (dvd_of_eq a.symm))
  have k0 := Nat.pos_of_dvd_of_pos d1 zp
  have kq : ¬q ∣ k := fun r ↦ zq (r.trans d1)
  have kl := Nat.le_of_dvd (Nat.lcm_pos (Cpos e.shape) e.shape.vp) l
  have w := every_spec (i:=k) ok (Nat.lt_succ_of_le kl)
  rw [if_pos (And.intro k0 (And.intro l kq)),Bool.and_eq_true] at w
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero jp.ne'
  rcases g with a1|a1
  · rw [a1] at b
    exact sound w.1 a (common m d) (jval a m d).natAbs 0 j
      ⟨view e.hit,by simp,fun _ ↦ b,by simp⟩
  rw [a1] at b
  exact sound w.2 a (common m d) (jval a m d).natAbs 0 j
    ⟨view e.hit,by simp,fun _ ↦ b,by simp⟩

end A366724.Pair
#print axioms A366724.Pair.parts
#print axioms A366724.Pair.right_close
