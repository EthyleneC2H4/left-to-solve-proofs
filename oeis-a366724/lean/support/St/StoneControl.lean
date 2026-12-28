import StoneRatio
namespace A366724.Stone

theorem lift_co {a b : ℕ} (h : a.Coprime b) : IsCoprime (a:ℤ) (b:ℤ) :=
  Int.isCoprime_iff_gcd_eq_one.mpr (by simpa only [Int.gcd_eq_natAbs,Int.natAbs_natCast] using h)

theorem cross {b g u v : ℤ} (co : IsCoprime u v)
    (eq : P (b-g*(u+v))+P (b+g*u)=2*P b) (h : ℤ) :
    (h ∣ (common (der (b-g*(u+v))) (der b) (der (b+g*u)):ℤ)) ↔
    (h ∣ (g.gcd (der b):ℤ)) := by
  have l : b-(b-g*(u+v))=g*(u+v) := by ring
  have r : b+g*u-b=g*u := by ring
  constructor
  · intro d
    obtain ⟨x,y,z⟩ := factor.mp d
    obtain ⟨m,n⟩ := forward eq x y z
    rw [l] at m
    rw [r] at n
    obtain ⟨i,j,e⟩ := co
    have k : h ∣ g := by
      have w := dvd_add (dvd_mul_of_dvd_right n i) (dvd_mul_of_dvd_right (dvd_sub m n) j)
      rwa [show i*(g*u)+j*(g*(u+v)-g*u)=g by linear_combination g*e] at w
    exact Int.dvd_coe_gcd k y
  intro d
  have f : h ∣ g := d.trans (Int.gcd_dvd_left _ _)
  have p : h ∣ der b := d.trans (Int.gcd_dvd_right _ _)
  apply factor.mpr
  refine ⟨transfer ?_ p,p,transfer ?_ p⟩
  · rw [show b-g*(u+v)-b= -(g*(u+v)) by ring,dvd_neg]
    exact dvd_mul_of_dvd_left f _
  rw [r]
  exact dvd_mul_of_dvd_left f _

theorem controlled {b : ℤ} {g u v : ℕ} (gp : 0 < g) (c : u.Coprime v)
    (eq : P (b-g*((u:ℤ)+v))+P (b+g*u)=2*P b) :
    let G := common (der (b-g*((u:ℤ)+v))) (der b) (der (b+g*u))
    let l := g/(g.gcd v)
    l ∣ 2*G ∧ G ∣ 224443*l := by
  intro G l
  let k := g.gcd v
  let w := v/k
  have kp : 0 < k := Nat.gcd_pos_of_pos_left _ gp
  have a : g=k*l := (Nat.mul_div_cancel' (Nat.gcd_dvd_left g v)).symm
  have t : v=k*w := (Nat.mul_div_cancel' (Nat.gcd_dvd_right g v)).symm
  have h := lift_co c
  have ng : (g:ℤ) ≠ 0 := by positivity
  obtain ⟨r,s⟩ := restrict (k:=(k:ℤ)) (l:=l) (w:=w) ng (by positivity)
    (lift_co (Nat.coprime_div_gcd_div_gcd kp)) h (by exact_mod_cast a) (by exact_mod_cast t) eq
  have id : G = Int.gcd (g:ℤ) (der b) := by
    apply Nat.dvd_antisymm
    · apply Int.ofNat_dvd.mp
      rw [← cross h eq]
    apply Int.ofNat_dvd.mp
    unfold G
    rw [cross h eq]
  rw [id]
  constructor
  · apply Int.ofNat_dvd.mp
    have z : (l:ℤ) ∣ 2*g := dvd_mul_of_dvd_right
      (by exact_mod_cast (show l ∣ g from a.symm ▸ dvd_mul_left _ _)) _
    have j := Int.dvd_coe_gcd z r
    rw [Int.gcd_mul_left] at j
    exact j
  apply Int.ofNat_dvd.mp
  rw [mul_comm (224443:ℕ),Nat.cast_mul,Nat.cast_ofNat]
  exact s _ (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)

end A366724.Stone
#print axioms A366724.Stone.controlled
