import TwigKernel

/- TwigFour -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {a b c d e f g i j k m n p q r s t u v : ℕ}

theorem small_share (hp : p.Prime) (fp : 0 < f) (low : f.gcd g ≤ 82) :
    f.gcd (p^i) ≤ 82 ∨ g.gcd (p^i) ≤ 82 := by
  obtain ⟨a,_,h⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right f (p^i))
  obtain ⟨z,_,e⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right g (p^i))
  have u := Nat.gcd_pos_of_pos_left g fp
  rcases le_total a z with l|l
  · left
    apply le_trans _ low
    apply Nat.le_of_dvd u
    have s : f.gcd (p^i) ∣ g.gcd (p^i) := by rw [h,e];exact Nat.pow_dvd_pow p l
    exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _) (s.trans (Nat.gcd_dvd_left _ _))
  right
  apply le_trans _ low
  apply Nat.le_of_dvd u
  have s : g.gcd (p^i) ∣ f.gcd (p^i) := by rw [h,e];exact Nat.pow_dvd_pow p l
  exact Nat.dvd_gcd (s.trans (Nat.gcd_dvd_left _ _)) (Nat.gcd_dvd_left _ _)


def FourDivisors (b : ℕ) := ∃ x y z t : ℕ,
  (x∣b ∧ b<x^15) ∧ (y∣b ∧ b<y^15) ∧ (z∣b ∧ b<z^15) ∧ (t∣b ∧ b<t^15) ∧
  x.gcd y≤82 ∧ x.gcd z≤82 ∧ x.gcd t≤82 ∧ y.gcd z≤82 ∧ y.gcd t≤82 ∧ z.gcd t≤82

theorem miss (low : 10^9990<b) (m₀ : 0<m) (k : f∣b) (h : b<f^15)
    (x : f.gcd (p^i) ≤ 82) (y : f.gcd (q^j) ≤ 82) (z : f.gcd (r^n) ≤ 82)
    (v : b ∣ p^i*q^j*r^n*m) : b < m^16 := by
  have fp := Nat.pos_of_dvd_of_pos k (lt_trans (by positivity) low)
  have P := Nat.gcd_pos_of_pos_left (p^i) fp
  have Q := Nat.gcd_pos_of_pos_left (q^j) fp
  have R := Nat.gcd_pos_of_pos_left (r^n) fp
  have M := Nat.gcd_pos_of_pos_left m fp
  have d := Nat.dvd_gcd (dvd_refl f) (k.trans v)
  have a : f ∣ (f.gcd (p^i)*f.gcd (q^j)*f.gcd (r^n))*f.gcd m := by
    refine d.trans ((gcd_mul_dvd_mul_gcd _ _ _).trans (mul_dvd_mul ?_ dvd_rfl))
    exact (gcd_mul_dvd_mul_gcd _ _ _).trans (mul_dvd_mul (gcd_mul_dvd_mul_gcd _ _ _) dvd_rfl)
  have l : f ≤ 551368*m := (Nat.le_of_dvd (by positivity) a).trans
    (Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul x y) z) (Nat.gcd_le_right _ m₀))
  have t := Nat.pow_lt_pow_left (h.trans_le (Nat.pow_le_pow_left l 15)) (by decide : 16≠0)
  rw [← pow_mul,mul_pow,show 15*16=16*15 by rfl,pow_mul m] at t
  have e : 551368^(16*15)<b :=
    lt_trans (by decide +kernel : (551368:ℕ)^(16*15)<10^9990) low
  by_contra! w
  have o := Nat.mul_le_mul e.le (Nat.pow_le_pow_left w 15)
  rw [←pow_succ'] at o
  exact t.not_ge o

end
end A366724.Twig
#print axioms A366724.Twig.small_share
#print axioms A366724.Twig.miss
end

/- TwigCount -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {a b c d e f g i j k m n p q r s t u v : ℕ}

theorem tri {A B C X Y Z : Prop} (ab : A∨B) (ac : A∨C) (bc : B∨C)
    (xy : X∨Y) (xz : X∨Z) (yz : Y∨Z) : (A ∧ X) ∨ (B ∧ Y) ∨ (C ∧ Z) := by
  tauto

theorem trio {A B C D : Prop} (ab : A∨B) (ac : A∨C) (ad : A∨D)
    (bc : B∨C) (bd : B∨D) (cd : C∨D) :
    (A∧B∧C) ∨ (A∧B∧D) ∨ (A∧C∧D) ∨ (B∧C∧D) := by
  classical
  by_cases x : A
  · by_cases y : B
    · rcases cd with z|z
      · exact .inl ⟨x,y,z⟩
      exact .inr (.inl ⟨x,y,z⟩)
    exact .inr (.inr (.inl ⟨x,bc.resolve_left y,bd.resolve_left y⟩))
  exact .inr (.inr (.inr ⟨ab.resolve_left x,ac.resolve_left x,ad.resolve_left x⟩))

theorem FourDivisors.strength (data : FourDivisors b) (low : 10^9990<b)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (m₀ : 0<m)
    (v : b ∣ p^i*q^j*r^n*m) : b < m^16 := by
  obtain ⟨A,B,C,D,a,b₁,c,d,ab,ac,ad,bc,bd,cd⟩ := data
  have high : 0<b := lt_trans (by positivity) low
  have collect (x y z : ℕ) (X : x∣b ∧ b<x^15) (Y : y∣b ∧ b<y^15)
      (Z : z∣b ∧ b<z^15) (xy : x.gcd y ≤ 82) (xz : x.gcd z ≤ 82) (yz : y.gcd z ≤ 82)
      (k : x.gcd (p^i) ≤ 82 ∧ y.gcd (p^i) ≤ 82 ∧ z.gcd (p^i) ≤ 82) : b < m^16 := by
    have x₀ := Nat.pos_of_dvd_of_pos X.1 high
    have y₀ := Nat.pos_of_dvd_of_pos Y.1 high
    have g := tri (small_share (i:=j) hq x₀ xy) (small_share hq x₀ xz) (small_share hq y₀ yz)
      (small_share (i:=n) hr x₀ xy) (small_share hr x₀ xz) (small_share hr y₀ yz)
    rcases g with ⟨g,h⟩|⟨g,h⟩|⟨g,h⟩
    · exact miss low m₀ X.1 X.2 k.1 g h v
    · exact miss low m₀ Y.1 Y.2 k.2.1 g h v
    exact miss low m₀ Z.1 Z.2 k.2.2 g h v
  have a₀ := Nat.pos_of_dvd_of_pos a.1 high
  have b₀ := Nat.pos_of_dvd_of_pos b₁.1 high
  have c₀ := Nat.pos_of_dvd_of_pos c.1 high
  have u := trio (small_share (i:=i) hp a₀ ab) (small_share hp a₀ ac) (small_share hp a₀ ad)
    (small_share hp b₀ bc) (small_share hp b₀ bd) (small_share hp c₀ cd)
  rcases u with g|g|g|g
  · exact collect A B C a b₁ c ab ac bc g
  · exact collect A B D a b₁ d ab ad bd g
  · exact collect A C D a c d ac ad cd g
  exact collect B C D b₁ c d bc bd cd g

end
end A366724.Twig
#print axioms A366724.Twig.FourDivisors.strength
end

/- TwigCollect -/
section
namespace A366724.Twig
open Finset 
noncomputable section

variable {a b c d e f g i j k m n p q r s t u v : ℕ}

theorem enlarge (_p : 1<b) (g : b^5<f^22) : b<f^15 := by
  by_contra! v
  have q : 1≤f := by
    by_contra! w
    have z : f=0 := by omega
    rw [z,zero_pow (by decide)] at g
    omega
  have w := Nat.pow_le_pow_left v 5
  rw [←pow_mul] at w
  exact g.not_ge ((Nat.pow_le_pow_right q (by decide : 22≤15*5)).trans w)

theorem smaller_gcd (x : a∣f) (z : 0<f) (g : f.gcd b ≤ 82) : a.gcd b ≤ 82 := by
  exact (Nat.le_of_dvd (Nat.gcd_pos_of_pos_left _ z)
    (Nat.dvd_gcd ((Nat.gcd_dvd_left a b).trans x) (Nat.gcd_dvd_right _ _))).trans g

theorem collect {z u : ℤ} (p : 1<b) (f : Both b c r z u)
    (q : (2*z).natAbs≤82) (q₀ : 0<(2*z).natAbs) (x : g∣b) (y : m∣b)
    (h : b^5<g^22) (w : b^10 < m^22)
    (i : (b.gcd (c+r)).gcd g ≤ 82) (l : (b.gcd (c+r)).gcd m ≤ 82)
    (k : g.gcd m ≤ 82) : FourDivisors b := by
  let X := branch b c r z u
  let Y := branch b c r z (-u)
  have A : X∣b.gcd (c+r) := Nat.gcd_dvd_left _ _
  have B : Y∣b.gcd (c+r) := Nat.gcd_dvd_left _ _
  have H := Nat.gcd_pos_of_pos_left (c+r) (Nat.zero_lt_of_lt p)
  refine ⟨X,Y,g,m,⟨A.trans (Nat.gcd_dvd_left _ _),f.1.1⟩,
    ⟨B.trans (Nat.gcd_dvd_left _ _),f.2.1.1⟩,⟨x,enlarge p h⟩,
    ⟨y,enlarge p ((Nat.pow_le_pow_right p.le (by decide : 5≤10)).trans_lt w)⟩,
    ?_,smaller_gcd A H i,smaller_gcd A H l,smaller_gcd B H i,smaller_gcd B H l,k⟩
  exact (Nat.le_of_dvd q₀ f.2.2).trans q

end
end A366724.Twig
#print axioms A366724.Twig.enlarge
#print axioms A366724.Twig.collect
end
