import FermatProgression
import RaySmooth

namespace A366724.Descent
variable {a b c : ℚ}

theorem rational (h : a^4+c^4=2*b^4) : a^2=b^2 ∧ c^2=b^2 := by
  obtain ⟨w,n,i,j,k,_,x,y,z,_⟩ := Planes.denominator a b c 1
  have f : (i:ℚ)^4+(k:ℚ)^4=2*(j:ℚ)^4 := by
    rw [← x,← y,← z]
    linear_combination w^4*h
  obtain ⟨u,v⟩ := equal_squares (a:=i) (b:=j) (c:=k) (by exact_mod_cast f)
  have q : (i:ℚ)^2=(j:ℚ)^2 := by exact_mod_cast u
  have r : (k:ℚ)^2=(j:ℚ)^2 := by exact_mod_cast v
  rw [← x,← y,mul_pow,mul_pow] at q
  rw [← z,← y,mul_pow,mul_pow] at r
  exact ⟨mul_right_cancel₀ (pow_ne_zero 2 n) q,mul_right_cancel₀ (pow_ne_zero 2 n) r⟩

theorem no_ap (ab : a < b) (bc : b < c) (h : a^4+c^4=2*b^4) : False := by
  obtain ⟨u,v⟩ := rational h
  have r := (mul_eq_zero.mp (show (a-b)*(a+b)=0 by linarith only [u])).resolve_left
    (sub_ne_zero.mpr ab.ne)
  have s := (mul_eq_zero.mp (show (c-b)*(c+b)=0 by linarith only [v])).resolve_left
    (sub_ne_zero.mpr bc.ne')
  linarith only [r,s,ab,bc]

end A366724.Descent

namespace A366724.Pencil
variable {m d : ℕ} {x u : ℚ}

theorem direction_identity (x : ℚ) (mp : 1 ≤ m) (dp : 1 ≤ d) :
    let y := x+d+2*scale m d
    (y-2*(m+d:ℚ))^4+(y+2*m)^4-2*y^4 =
      -8*d*cubic (slope m d) x (scale m d) 0 := by
  have m0 : 0 < m := mp
  have d0 : 0 < d := dp
  dsimp only
  unfold slope scale cubic A B
  field_simp
  ring

theorem no_infinite (mp : 1 ≤ m) (dp : 1 ≤ d)
    (e : cubic (slope m d) x u 0=0) : x=0 ∧ u=0 := by
  rcases eq_or_ne u 0 with z|z
  · rw [z] at e
    simp [cubic] at e
    exact ⟨e,z⟩
  let t := scale m d/u
  have f : cubic (slope m d) (x*t) (scale m d) 0=0 := by
    have w : scale m d=u*t := by unfold t;field_simp
    rw [w]
    unfold cubic at e ⊢
    linear_combination t^3*e
  have k := direction_identity (x*t) mp dp
  rw [f,mul_zero,sub_eq_zero] at k
  have pm : 0 < (m:ℚ) := by exact_mod_cast (show 0 < m from mp)
  have pd : 0 < (d:ℚ) := by exact_mod_cast (show 0 < d from dp)
  exact (Descent.no_ap (by linarith only [pm,pd]) (by linarith only [pm]) k).elim

theorem no_root (mp : 1 ≤ m) (dp : 1 ≤ d) (x : ℚ) :
    x^3 + A (slope m d)*x-4*B (slope m d) ≠ 0 := by
  intro p
  have f := no_infinite (x:=x) (u:=1) mp dp (by simpa [cubic] using p)
  exact one_ne_zero f.2

end A366724.Pencil
#print axioms A366724.Descent.rational
#print axioms A366724.Pencil.no_infinite
#print axioms A366724.Pencil.no_root
