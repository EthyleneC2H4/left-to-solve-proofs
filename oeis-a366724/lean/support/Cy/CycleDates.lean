import CycleFinal
import OrbitDistribution
namespace A366724.Bay
open Contact Secant

variable {a b c m W : ℕ}

theorem date_formula (e : Hit a m m) :
    (m:ℤ)^2*J (2*a+1-(m:ℤ)) m=8*(total a m m:ℤ) := by
  have t := (A366724.Pair.Ray.square ⟨Or.inl rfl⟩ e)
  have k := congrArg (fun n : ℕ ↦ (n:ℤ)) t
  simp only [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Int.natCast_natAbs,abs_of_pos (j_pos e)] at k
  rw [gap_value]
  linear_combination -2*k

theorem on_ray (h : Hit a m m) :
    Cycle.Restrictions (2*a+1-(m:ℤ)) m (total a m m) := by
  have y := Filters.beyond h
  exact Cycle.exclude (actual_plane h) (by omega) (date_formula h)

theorem date_restrictions (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b-Q a=24*(W:ℤ)) (r : Q c-Q b=24*(W:ℤ)) (t : b-a=2*(c-b)) :
    ∀ z : ℤ,
    ((c:ℤ)-b ≠ z^2 ∧ (c:ℤ)-b ≠ z^3 ∧ (c:ℤ)-b ≠ z^5 ∧
      (c:ℤ)-b ≠ z^11 ∧ (c:ℤ)-b ≠ z^17) ∧
    ((W:ℤ) ≠ z^2 ∧ (W:ℤ) ≠ z^3 ∧ (W:ℤ) ≠ z^5) ∧
    (2*(a:ℤ)+1 ≠ z^2 ∧ 2*(a:ℤ)+1 ≠ z^3 ∧ 2*(b:ℤ)+1 ≠ z^2 ∧
      2*(b:ℤ)+1 ≠ z^3 ∧ 2*(c:ℤ)+1 ≠ z^3) := by
  intro z
  obtain ⟨d,m,rfl,rfl,e,rfl⟩ := recover ha ab bc l r
  have f : d=m := by omega
  subst d
  obtain ⟨p,q,y,u⟩ := on_ray e
  obtain ⟨v,w,h⟩ := p z
  have g := u z
  rw [show 2*(a:ℤ)+1-m+m=2*a+1 by ring,
      show 2*(a:ℤ)+1-m+5*m=2*(↑(a+(m+m)):ℤ)+1 by push_cast;ring,
      show 2*(a:ℤ)+1-m+7*m=2*(↑(a+(m+m)+m):ℤ)+1 by push_cast;ring] at g
  rw [show (↑(a+(m+m)+m):ℤ)-↑(a+(m+m))=m by omega]
  exact ⟨⟨v,w,h,y z⟩,q z,g⟩

end A366724.Bay
#check @A366724.Bay.date_restrictions
#print axioms A366724.Bay.date_restrictions
