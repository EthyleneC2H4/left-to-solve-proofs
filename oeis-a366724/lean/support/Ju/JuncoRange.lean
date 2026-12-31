import JuncoWheel

/- JuncoJoin -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}
open Ark (reduce read_mod mod_lt)

theorem residues (hq : 0<q) (g : a%q=reduce q U) : (q:ℤ) ∣ U-a := by
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd,Int.cast_sub,Int.cast_natCast,
    ← ZMod.natCast_mod a q,g,read_mod _ hq,sub_self]

theorem bundleDvd (f : (5:ℤ)∣U) (g : (7:ℤ)∣U) (i : (9:ℤ)∣U) (j : (64:ℤ)∣U) :
    (M:ℤ) ∣ U := by
  have x := (show IsCoprime (5:ℤ) 7 from Int.isCoprime_iff_gcd_eq_one.mpr (by decide)).mul_dvd f g
  have y := (show IsCoprime (9:ℤ) 64 from Int.isCoprime_iff_gcd_eq_one.mpr (by decide)).mul_dvd i j
  exact (show IsCoprime (5*7:ℤ) (9*64) from Int.isCoprime_iff_gcd_eq_one.mpr (by decide)).mul_dvd x y

theorem compose (e : z%M=0) (a₀ : a%5=reduce 5 U) (a₁ : M/5∣a)
    (b₀ : b%7=reduce 7 U) (b₁ : M/7∣b)
    (c₀ : x%9=reduce 9 U) (c₁ : M/9∣x)
    (d₀ : y%64=reduce 64 U) (d₁ : M/64∣y) :
    (M:ℤ) ∣ U-uAt (z+a+b+x+y) := by
  have m : (M:ℤ) ∣ (z:ℤ)-K := dvd_sub
    (Int.natCast_dvd_natCast.mpr (Nat.dvd_iff_mod_eq_zero.mpr e)) (by decide)
  obtain ⟨w,g⟩ := m
  obtain ⟨a',ra⟩ := (show (4032:ℤ)∣(a:ℤ) from Int.natCast_dvd_natCast.mpr a₁)
  obtain ⟨b',rb⟩ := (show (2880:ℤ)∣(b:ℤ) from Int.natCast_dvd_natCast.mpr b₁)
  obtain ⟨x',rx⟩ := (show (2240:ℤ)∣(x:ℤ) from Int.natCast_dvd_natCast.mpr c₁)
  obtain ⟨y',ry⟩ := (show (315:ℤ)∣(y:ℤ) from Int.natCast_dvd_natCast.mpr d₁)
  change (z:ℤ)-K=20160*w at g
  rw [uz]
  push_cast
  apply bundleDvd
  · obtain ⟨i,j⟩ := residues (by decide) a₀
    refine ⟨i-4032*w-576*b'-448*x'-63*y',?_⟩
    linear_combination j-g-rb-rx-ry
  · obtain ⟨i,j⟩ := residues (by decide) b₀
    refine ⟨i-2880*w-576*a'-320*x'-45*y',?_⟩
    linear_combination j-g-ra-rx-ry
  · obtain ⟨i,j⟩ := residues (by decide) c₀
    refine ⟨i-2240*w-448*a'-320*b'-35*y',?_⟩
    linear_combination j-g-ra-rb-ry
  · obtain ⟨i,j⟩ := residues (by decide) d₀
    refine ⟨i-315*w-63*a'-45*b'-35*x',?_⟩
    linear_combination j-g-ra-rb-rx

theorem number (f : uAt (z+4*M)≤U) (g : U<uAt (z+M*n))
    (i : z≤x) (j : x≤z+4*M) (d : (M:ℤ)∣U-uAt x) :
    ∃ k : ℕ, k<n ∧ U=uAt (x+M*k) := by
  obtain ⟨k,y⟩ := d
  simp only [uz,M,K] at f g i j y
  refine ⟨k.toNat,?_,?_⟩
  · omega
  rw [uz]
  unfold M K
  omega

end
end A366724.Junco
#print axioms A366724.Junco.residues
#print axioms A366724.Junco.bundleDvd
#print axioms A366724.Junco.compose
#print axioms A366724.Junco.number
end

/- JuncoFence -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}

def Fence (u v : ℤ) :=
  ∃ r : ℝ, Fen.Root r ∧ Fen.Band Fen.X7 r u v

theorem lower_real (v : ℤ) (x : ℝ) (h : Fen.Root x) :
    ((min (92918*v) (92919*v) : ℤ):ℝ) ≤ x*v ∧
    x*v ≤ ((max (92918*v) (92919*v) : ℤ):ℝ) := by
  have t := h.left
  have f := h.right
  rcases le_total 0 v with e|e
  · have j : (0:ℝ)≤v := by exact_mod_cast e
    rw [min_eq_left (by omega),max_eq_right (by omega)]
    push_cast
    exact ⟨mul_le_mul_of_nonneg_right t j,mul_le_mul_of_nonneg_right f j⟩
  have j : (v:ℝ) ≤ 0 := by exact_mod_cast e
  rw [min_eq_right (by omega),max_eq_left (by omega)]
  push_cast
  exact ⟨mul_le_mul_of_nonpos_right f j,mul_le_mul_of_nonpos_right t j⟩

theorem range_center {v c : ℤ} {y : ℝ} (j : 0≤c) (x : discr v ≤ c^2)
    (a : 0≤y) (h : 9*((v:ℝ)+139378*y)^2+3*22557300000*y ≤ 22557800000) :
    ((max 0 (-lin v-c):ℤ):ℝ) ≤ (scale:ℝ)*y ∧
      (scale:ℝ)*y ≤ ((-lin v+c:ℤ):ℝ) := by
  have t : ((scale:ℝ)*y+lin v)^2 ≤ (discr v:ℝ) := by
    unfold discr lin scale
    push_cast
    linarith only [h]
  have s : ((scale:ℝ)*y+lin v)^2 ≤ (c:ℝ)^2 := t.trans (by exact_mod_cast x)
  have g : |(scale:ℝ)*y+lin v| ≤ (c:ℝ) := by
    apply le_of_sq_le_sq _ (by exact_mod_cast j : 0 ≤ (c:ℝ))
    rwa [sq_abs]
  have u := abs_le.mp g
  have r : 0 ≤ (scale:ℝ)*y := mul_nonneg (by norm_num [scale]) a
  push_cast
  exact ⟨max_le r (by linarith only [u.1]),by linarith only [u.2]⟩

theorem fence {c : ℤ} (g : Fence U V) (k : 0≤c) (d : discr V ≤ c^2) :
    lower V c ≤ scale*U ∧ scale*U ≤ upper V c := by
  obtain ⟨r,i,h⟩ := g
  obtain ⟨m,p,_,e,l⟩ := Fen.Live.range i h
  have j : (0:ℝ) < scale := by norm_num [scale]
  have w := mul_nonneg j.le p
  have t := range_center k d p l
  have u := lower_real V r i
  push_cast at t u
  have a := mul_le_mul_of_nonneg_right i.range.1 w
  have b := mul_le_mul_of_nonneg_right i.range.2.1 w
  have y : (lower V c:ℝ) ≤ (scale:ℝ)*U := by
    unfold lower
    rw [e]
    push_cast
    linarith only [a,t.1,mul_le_mul_of_nonneg_left u.1 j.le]
  have z : (scale:ℝ)*U ≤ (upper V c:ℝ) := by
    unfold upper
    rw [e]
    push_cast
    linarith only [b,t.2,mul_le_mul_of_nonneg_left u.2 j.le]
  exact_mod_cast And.intro y z

end
end A366724.Junco
#print axioms A366724.Junco.lower_real
#print axioms A366724.Junco.range_center
#print axioms A366724.Junco.fence
end
