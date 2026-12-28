import FourCheck

/-! A366724. EthyleneC2H4 with Codex. The final result is conditional. -/

/- StripSamples -/
/-! Thin a width-5/4 integer strip on 1025 sites without using a coloring
theorem. The transverse error may take arbitrary values in the strip. -/
namespace A366724.Lanes
open Finset

theorem choose_stride {T : ℤ} (tp : 0 < T) (V : ℤ) :
    ∃ (h : ℕ) (p : ℤ), 1 ≤ h ∧ h ≤ 64 ∧ 64*|V*h-T*p| ≤ T := by
  let r (i : ℕ) := V*i%T
  let part (i : ℕ) := 64*r i/T
  have rl (i) : 0 ≤ r i := Int.emod_nonneg _ tp.ne'
  have ru (i) : r i < T := Int.emod_lt_of_pos _ tp
  let index (i : Fin 65) : Fin 64 :=
    ⟨(part i).toNat,by
      have l := rl i
      have u := ru i
      have g : part i < 64 := (Int.ediv_lt_iff_lt_mul tp).mpr (by linarith)
      omega⟩
  obtain ⟨a,b,ne,eq⟩ := Fintype.exists_ne_map_eq_of_card_lt index (by simp)
  have ex : ∃ i j : ℕ, j < i ∧ i ≤ 64 ∧ part i=part j := by
    have ga : 0 ≤ part a := Int.ediv_nonneg (by linarith [rl a]) tp.le
    have gb : 0 ≤ part b := Int.ediv_nonneg (by linarith [rl b]) tp.le
    have e : (part a).toNat=(part b).toNat := congrArg Fin.val eq
    have n : a.val ≠ b.val := fun ee ↦ ne (Fin.ext ee)
    rcases lt_or_gt_of_ne n with l|l
    · exact ⟨b.val,a.val,l,by omega,by omega⟩
    exact ⟨a.val,b.val,l,by omega,by omega⟩
  obtain ⟨i,j,lt,cap,e⟩ := ex
  refine ⟨i-j,V*i/T-V*j/T,by omega,by omega,?_⟩
  have small (n : ℕ) : 0 ≤ 64*r n - T*part n ∧ 64*r n-T*part n < T := by
    rw [show 64*r n - T*part n = 64*r n%T by
      unfold part; linarith only [Int.emod_add_mul_ediv (64*r n) T]]
    exact ⟨Int.emod_nonneg _ tp.ne',Int.emod_lt_of_pos _ tp⟩
  have s := small i
  rw [e] at s
  have t := small j
  have id : V*((i-j:ℕ):ℤ)-T*(V*i/T-V*j/T)=r i-r j := by
    rw [Nat.cast_sub lt.le]
    unfold r
    linarith only [Int.emod_add_mul_ediv (V*i) T,Int.emod_add_mul_ediv (V*j) T]
  rw [id]
  rcases le_total (r i) (r j) with l|l
  · rw [abs_of_nonpos (by omega : r i-r j ≤ 0)]; omega
  rw [abs_of_nonneg (by omega : 0 ≤ r i-r j)]; omega

def Strip (f : ℕ → ℤ) (T V : ℤ) : Prop :=
  ∀ i ≤ 1024, ∀ j ≤ 1024, 4*(T*(f i-f j)-V*((i:ℤ)-j)) ≤ 5*T

theorem band {f : ℕ → ℤ} {T V : ℤ} (tp : 0 < T) (s : Strip f T V)
    {h : ℕ} {p : ℤ} (hu : h ≤ 64) (a : 64*|V*h-T*p| ≤ T)
    {i j : ℕ} (l : i ≤ 16) (u : j ≤ 16) :
    f (h*i)-p*i ≤ f (h*j)-p*j + 1 := by
  have lo : h*i ≤ 1024 := Nat.mul_le_mul hu l
  have hi : h*j ≤ 1024 := Nat.mul_le_mul hu u
  have e := s _ lo _ hi
  push_cast at e
  have d : |(i:ℤ)-j| ≤ 16 := by rw [abs_le]; omega
  have z : 64*|(V*h-T*p)*((i:ℤ)-j)| ≤ T*16 := by
    rw [abs_mul,← mul_assoc]
    exact mul_le_mul a d (abs_nonneg _) tp.le
  by_contra! bad
  have b := mul_le_mul_of_nonneg_left
    (show f (h*j)-p*j + 2 ≤ f (h*i)-p*i by omega) tp.le
  linarith only [z,le_abs_self ((V*h-T*p)*((i:ℤ)-j)),e,b,tp]

theorem extract {f : ℕ → ℤ} {T V : ℤ} (tp : 0 < T) (s : Strip f T V) :
    ∃ (h : ℕ) (p z : ℤ) (I : Finset ℕ),
      1 ≤ h ∧ h ≤ 64 ∧ 64*|V*h-T*p| ≤ T ∧ |z-f 0| ≤ 1 ∧ 9 ≤ #I ∧
      ∀ j ∈ I, j ≤ 16 ∧ f (h*j) = z+p*j := by
  obtain ⟨h,p,l,u,a⟩ := choose_stride tp V
  let g j := f (h*j)-p*j
  let E := range 17
  have low i (hi : i ∈ E) : i ≤ 16 := Nat.le_of_lt_succ (mem_range.mp hi)
  have all i (hi : i ∈ E) j (hj : j ∈ E) : g i ≤ g j + 1 :=
    band tp s u a (low _ hi) (low _ hj)
  have z : 0 ∈ E := by simp [E]
  obtain ⟨r,mem,mn⟩ := exists_min_image E g ⟨0,z⟩
  have f0 : g 0=f 0 := by simp [g]
  have bound := all _ z _ mem
  have below := mn _ z
  have size := card_filter_add_card_filter_not (s:=E) (fun i ↦ g i=g r)
  rw [show #E=17 by simp [E]] at size
  by_cases large : 9 ≤ #(E.filter (fun i ↦ g i=g r))
  · refine ⟨h,p,g r,_,l,u,a,by rw [abs_le]; omega,large,?_⟩
    intro j hj
    obtain ⟨e,hj'⟩ := mem_filter.mp hj
    exact ⟨low _ e,(sub_eq_iff_eq_add.mp hj')⟩
  refine ⟨h,p,g r+1,E.filter (fun i ↦ ¬g i=g r),l,u,a,by rw [abs_le]; omega,by omega,?_⟩
  intro j hj
  obtain ⟨e,hj'⟩ := mem_filter.mp hj
  have eq : g j=g r+1 := by have := mn _ e;have := all _ e _ mem;omega
  exact ⟨low _ e,(sub_eq_iff_eq_add.mp eq)⟩

end A366724.Lanes

/- QuotientFit -/
namespace A366724.Lanes
open Finset Mesh Polynomial

variable {D Z : ℝ → ℝ} {d r u w q h : ℝ} {m n : ℕ}

noncomputable def divTwice (d r : ℝ) (D Z : ℝ → ℝ) (t : ℝ) :=
  r + (Z t-D t*r)*(2*d-D t)*(d^2)⁻¹

theorem twice_degree (d r : ℝ) (hd : Fits m D) (hz : Fits n Z) (mn : m ≤ n) :
    Fits (n+m) (divTwice d r D Z) := by
  have a := hz.sub ((hd.mul (fixed r)).up (by omega))
  have b := ((fixed (2*d)).up (Nat.zero_le _)).sub hd
  exact ((fixed r).up (Nat.zero_le _)).add
    (((a.mul b).mul (fixed ((d^2)⁻¹))).up (by omega))

theorem exact_error (dp : d ≠ 0) (t : ℝ) (id : D t*q=Z t) :
    (q-divTwice d r D Z t)*d^2=(D t-d)^2*(q-r) := by
  unfold divTwice
  rw [← id]
  field_simp
  ring

variable {I : Finset ℕ} {A B k J : ℝ} {g : ℕ → ℤ}

set_option maxHeartbeats 650000 in
theorem fit_quot (hd : Fits m D) (hz : Fits n Z) (mn : m ≤ n)
    (size : ∀ i ∈ I, i ≤ 16) (dp : 0 < d) (kp : 0 < k) (jp : 0 < J)
    (low : k ≤ J*d) (dist : ∀ i ∈ I, |D i-d| ≤ A)
    (vary : ∀ i ∈ I, |(g i:ℝ)-r| ≤ B*k)
    (prod : ∀ i ∈ I, D i*g i=Z i)
    (cap : A^2*B*J^2*price (n+m) 0 16 < k) :
    ∃ Q, Fits (n+m) Q ∧ ∀ i ∈ I, (g i:ℝ)=Q i := by
  refine recover_line (I:=fun i ↦ i ∈ I) 0 g (twice_degree d r hd hz mn)
    (by norm_num : (1:ℝ) ≤ 16) ?_ ?_
  · intro i hi
    rw [Nat.cast_zero,sub_zero,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) i)]
    exact_mod_cast size i hi
  intro i hi
  have eq := congrArg abs (exact_error (r:=r) dp.ne' i (prod _ hi))
  rw [abs_mul,abs_mul,abs_pow,abs_pow,abs_of_pos dp] at eq
  have main := mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) (dist i hi) 2)
    (vary i hi) (abs_nonneg _) (sq_nonneg _)
  rw [← eq] at main
  have pp := price_pos (n+m) 0 (show (1:ℝ) ≤ 16 by norm_num)
  have upper := mul_le_mul_of_nonneg_right main
    (show 0 ≤ J^2*price (n+m) 0 16 by positivity)
  have scaled := mul_lt_mul_of_pos_right cap kp
  have sq := pow_le_pow_left₀ kp.le low 2
  apply lt_of_mul_lt_mul_right _ (by positivity : 0 ≤ (J*d)^2)
  linarith only [upper,scaled,sq]

theorem diff_quot {f x z c : ℝ} (kp : 0 < k) (jp : 0 < J) (lp : k ≤ J*f)
    (pq : f*q=z) (base : d*r=x)
    (diff : |z-x| ≤ A*k^2) (shift : |f-d| ≤ B) (sz : |r| ≤ c*k^2) :
    |q-r| ≤ J*(A+B*c)*k := by
  have fp : 0 < f := pos_of_mul_pos_right (kp.trans_le lp) jp.le
  have id : f*(q-r)=(z-x)-(f-d)*r := by rw [← pq,← base]; ring
  have e := (abs_sub (z-x) ((f-d)*r)).trans (add_le_add diff (smallProduct shift sz))
  rw [← id,abs_mul,abs_of_pos fp] at e
  apply le_of_mul_le_mul_left _ kp
  linarith only [mul_le_mul_of_nonneg_left e jp.le,
    mul_le_mul_of_nonneg_right lp (abs_nonneg (q-r))]

end A366724.Lanes

/- Oblique -/
namespace A366724.Lanes
open Mesh Polynomial Finset

noncomputable def bowl (u p h x : ℝ) := u+p*x+h^2*x^2
noncomputable def stage (a b k h x : ℝ) :=
  a+b*(h*x)+(6*k^2+18*k-1)*(h*x)^2+(4*k+6)*(h*x)^3+(h*x)^4

theorem bowl_fits (u p h : ℝ) : Fits 2 (bowl u p h) :=
  (((fixed u).up (by decide : 0 ≤ 2)).add ((arg.scale p).up (by decide))).add
    (((arg.pow 2).scale (h^2)).up (by decide))

theorem stage_fits (a b k h : ℝ) : Fits 4 (stage a b k h) := by
  have x := arg.scale h
  exact (((((fixed a).up (by decide : 0 ≤ 4)).add ((x.scale b).up (by decide))).add
    (((x.pow 2).scale _).up (by decide))).add (((x.pow 3).scale _).up (by decide))).add
    ((x.pow 4).up (by decide))

variable {a b k u p h : ℝ} {Q : ℝ → ℝ} {s : Finset ℕ}

theorem not_line (hh : 1 ≤ h) : ¬ Fits 1 (bowl u p h) := by
  intro e
  obtain ⟨c,eq⟩ := e.components
  have comp (v) : bowl u p h v=c 0+c 1*v := by
    rw [eq]; norm_num [sum_range_succ]
  have n := comp 0
  have m := comp 1
  have l := comp 2
  unfold bowl at n m l
  linarith only [n,m,l,show 0 < h^2 by positivity]

theorem no_linear_remainder (hh : 1 ≤ h) (ne : a ≠ 0) (g : Fits 6 Q) (ct : 9 ≤ #s)
    (e : ∀ j ∈ s, bowl u p h j*Q j=a-b*j) : False := by
  obtain ⟨x,dx,ex⟩ := bowl_fits u p h
  obtain ⟨y,dy,ey⟩ := g
  obtain ⟨z,dz,ez⟩ := line a b
  have full : x*y=z := by
    apply eq_of_degrees_lt_of_eval_index_eq (v:=fun i : ℕ ↦ (i:ℝ)) s
      (fun i _ j _ t ↦ by change (i:ℝ)=j at t; exact_mod_cast t)
      (Fits.bound_degree (natDegree_mul_le.trans (Nat.add_le_add dx dy)) (by omega))
      (Fits.bound_degree dz (by omega))
    intro i hi
    rw [eval_mul,ex,ey,ez,e _ hi]
  have nz : z ≠ 0 := by
    intro ze
    have v := ez 0
    simp [ze] at v
    exact ne v.symm
  have nx : x ≠ 0 := by intro xe;apply nz;rw [← full,xe,zero_mul]
  have ny : y ≠ 0 := by intro ye;apply nz;rw [← full,ye,mul_zero]
  rw [← full,natDegree_mul nx ny] at dz
  exact not_line (u:=u) (p:=p) hh ⟨x,by omega,ex⟩

theorem incompatible (huge : 10^7 ≤ k) (hh : 1 ≤ h) (hu : h ≤ 64)
    (ps : |p| ≤ 1000) (ul : 45*k ≤ 100*u) (uu : u ≤ k)
    (small : 10*a ≤ 21*k^3) (g : Fits 6 Q) (ct : 9 ≤ #s)
    (same : ∀ i ∈ s, bowl u p h i*Q i=stage a b k h i) : False := by
  let B := (4*k+6)*h-p
  let A := (6*k^2+18*k-1)-u-p*B/h^2
  have kp : 0 < k := by linarith
  have h2 : 1 ≤ h^2 := one_le_pow₀ hh
  have bnd : |B| ≤ 512*k := by
    unfold B
    apply (abs_sub _ _).trans
    rw [abs_of_nonneg (by positivity : 0 ≤ (4*k+6)*h)]
    linarith only [huge,ps,mul_le_mul_of_nonneg_left hu (by positivity : 0 ≤ 4*k+6)]
  have term : p*B/h^2 ≤ 512000*k := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [smallProduct ps bnd,le_abs_self (p*B),mul_le_mul_of_nonneg_left h2 kp.le]
  have Apos : 5*k^2 ≤ A := by
    unfold A
    linarith only [term,uu,huge,mul_le_mul_of_nonneg_right huge kp.le]
  have rem : a-u*A ≠ 0 := by
    have up : 0 < u := by linarith
    have gt : a < u*A := by
      linarith only [small,mul_le_mul_of_nonneg_right ul (sq_nonneg k),
        mul_le_mul_of_nonneg_left Apos up.le,show 0 < k^3 by positivity]
    exact sub_ne_zero.mpr gt.ne
  have cf : h^2*A = h^2*(6*k^2+18*k-1-u)-p*B := by
    unfold A
    field_simp
  have bh : B+p=(4*k+6)*h := by unfold B;ring
  apply no_linear_remainder (p:=p) (u:=u) (b:=p*A+u*B-b*h) hh rem
    (g.sub ((bowl_fits A B h).up (by decide))) ct
  intro i hi
  rw [mul_sub,same i hi]
  unfold bowl stage
  linear_combination - (i:ℝ)^2*cf - (i:ℝ)^3*h^2*bh
end A366724.Lanes

/- Curved -/
namespace A366724.Lanes
open Finset Mesh

def quartic (a b k i : ℤ) :=
  a+b*i+(6*k^2+18*k-1)*i^2+(4*k+6)*i^3+i^4

theorem short_change {a b k i : ℤ} (lg : 10^7 ≤ k) (limit : |b| ≤ 7*k^2)
    (ip : 0 ≤ i) (hi : i ≤ 1024) : |quartic a b k i-a| ≤ 10^8*k^2 := by
  have e : |i| ≤ 1024 := by rwa [abs_of_nonneg ip]
  have cs : |6*k^2+18*k-1| ≤ 7*k^2 := by
    have := mul_le_mul_of_nonneg_right lg (by omega : 0 ≤ k)
    rw [abs_le]; constructor <;> linarith
  have ds : |4*k+6| ≤ 5*k := by rw [abs_of_nonneg (by omega : 0 ≤ 4*k+6)];omega
  have bound (j : ℕ) : |i^j| ≤ 1024^j := by
    rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) e _
  have z {m n c d : ℤ} (x : |m| ≤ c) (y : |n| ≤ d) : |m*n| ≤ c*d := by
    rw [abs_mul];exact mul_le_mul x y (abs_nonneg _) ((abs_nonneg _).trans x)
  rw [quartic,show a+b*i+(6*k^2+18*k-1)*i^2+(4*k+6)*i^3+i^4-a=
    b*i+(6*k^2+18*k-1)*i^2+(4*k+6)*i^3+i^4 by ring]
  apply (abs_add_le _ _).trans
  apply (add_le_add (abs_add_le _ _) (bound 4)).trans
  apply (add_le_add (add_le_add (abs_add_le _ _) (z ds (bound 3))) le_rfl).trans
  linarith only [z limit e,z cs (bound 2),lg,mul_le_mul_of_nonneg_right lg (by omega : 0 ≤ k)]

theorem row_quotient {a b k : ℤ} {f g : ℕ → ℤ}
    (lg : 10^7 ≤ k) (limit : |b| ≤ 7*k^2)
    (prod : ∀ i ≤ 1024, f i*g i=quartic a b k i)
    (positive : ∀ i ≤ 1024, k ≤ 3*f i)
    (moved : ∀ i ≤ 1024, |f i-f 0| ≤ 10^8)
    (sz : |g 0| ≤ 32*k^2) {i : ℕ} (hi : i ≤ 1024) :
    |(g i:ℝ)-g 0| ≤ 10^11*k := by
  have kp : (0:ℝ) < k := by exact_mod_cast (show (0:ℤ) < k by omega)
  have turning := short_change (a:=a) lg limit (by omega : 0 ≤ (i:ℤ)) (by omega)
  have zero : f 0*g 0=a := by simpa [quartic] using prod 0 (by decide)
  apply le_trans (diff_quot kp (by norm_num : (0:ℝ) < 3)
    (by exact_mod_cast positive i hi : (k:ℝ) ≤ 3*f i)
    (by exact_mod_cast prod _ hi : (f i:ℝ)*g i=quartic a b k i)
    (by exact_mod_cast zero : (f 0:ℝ)*g 0=a)
    (by exact_mod_cast turning : |(quartic a b k i:ℝ)-a| ≤ 10^8*(k:ℝ)^2)
    (by exact_mod_cast moved i hi : |(f i:ℝ)-f 0| ≤ 10^8)
    (by exact_mod_cast sz : |(g 0:ℝ)| ≤ 32*(k:ℝ)^2))
  linarith only [kp]

set_option maxHeartbeats 1100000 in
theorem quadratic_strip {a b k : ℤ} {f g : ℕ → ℤ}
    (lg : 10^120 ≤ k) (limit : |b| ≤ 7*k^2)
    (prod : ∀ i ≤ 1024, f i*g i=quartic a b k i)
    (positive : ∀ i ≤ 1024, k ≤ 3*f i)
    (moved : ∀ i ≤ 1024, |f i-f 0| ≤ 10^8)
    (sz : |g 0| ≤ 32*k^2) (mid : 46*k ≤ 100*f 0) (cap : f 0+1 ≤ k)
    (left : 10*a ≤ 21*k^3)
    (strip : Strip (fun i ↦ f i-(i:ℤ)^2) (6*k^2) (b-3*k^2)) : False := by
  have kp : 0 < k := by omega
  have tp : 0 < 6*k^2 := by positivity
  obtain ⟨h,p,z,I,hl,hu,ph,z0,ct,same⟩ := extract tp strip
  simp only [Nat.cast_zero,zero_pow (by decide : 2 ≠ 0),sub_zero] at z0
  have ps : |p| ≤ 1000 := by
    have lo : 0 ≤ (h:ℤ) := by omega
    have high : (h:ℤ) ≤ 64 := by omega
    have x : |(b-3*k^2)*h| ≤ 10*k^2*64 := by
      rw [abs_mul,abs_of_nonneg lo]
      exact mul_le_mul ((abs_sub _ _).trans (by
        rw [abs_of_nonneg (by positivity : (0:ℤ) ≤ 3*k^2)]
        linarith only [limit])) high lo (by positivity)
    have e := abs_sub ((b-3*k^2)*h) ((b-3*k^2)*h-6*k^2*p)
    rw [sub_sub_cancel,abs_mul,abs_of_pos tp] at e
    apply le_of_mul_le_mul_left _ tp
    linarith only [e,x,ph,tp]
  let D := bowl z p h
  let Z := stage a b k h
  have site (j) (hj : j ∈ I) : h*j ≤ 1024 := Nat.mul_le_mul hu (same j hj).1
  have val (j) (hj : j ∈ I) : D j=(f (h*j):ℝ) := by
    have e := (same _ hj).2
    have u : z+p*(j:ℤ)+(h:ℤ)^2*(j:ℤ)^2=f (h*j) := by
      rw [Nat.cast_mul] at e
      linarith only [e]
    unfold D bowl
    exact_mod_cast u
  have equal (j) (hj : j ∈ I) : D j*(g (h*j):ℝ)=Z j := by
    rw [val _ hj]
    have id := prod _ (site j hj)
    unfold quartic at id
    rw [Nat.cast_mul] at id
    unfold Z stage
    exact_mod_cast id
  have kp' : (0:ℝ) < k := by exact_mod_cast kp
  have dp : (0:ℝ) < f 0 := by exact_mod_cast (show 0 < f 0 by omega)
  have low : (k:ℝ) ≤ 3*f 0 := by exact_mod_cast positive 0 (by decide)
  have cost : ((10:ℝ)^8)^2*10^11*3^2*price (4+2) 0 16 < k := by
    have hi : (10:ℝ)^120 ≤ k := by exact_mod_cast lg
    apply lt_of_lt_of_le _ hi
    norm_num [price,Mesh.cost]
  obtain ⟨Q,hQ,eq⟩ := fit_quot (D:=D) (Z:=Z) (I:=I) (g:=fun i ↦ g (h*i)) (r:=g 0)
    (bowl_fits z p h) (stage_fits a b k h) (by decide)
    (fun j hj ↦ (same j hj).1) dp kp' (by norm_num : (0:ℝ) < 3) low
    (by intro j hj; rw [val j hj]; exact_mod_cast moved _ (site _ hj))
    (fun j hj ↦ row_quotient (by omega) limit prod positive moved sz (site j hj)) equal cost
  obtain ⟨l,r⟩ := abs_le.mp z0
  apply incompatible (a:=a) (b:=b) (k:=k) (u:=z) (p:=p) (h:=h)
    (by exact_mod_cast (show (10:ℤ)^7 ≤ k by omega)) (by exact_mod_cast hl)
    (by exact_mod_cast hu) (by exact_mod_cast ps)
    (by exact_mod_cast (show 45*k ≤ 100*z by omega)) (by exact_mod_cast (show z ≤ k by omega))
    (by exact_mod_cast left) hQ ct
  intro j hj
  rw [← eq j hj];exact equal _ hj
end A366724.Lanes

/- Lateral -/
namespace A366724.Lanes

def G (k d : ℤ) := (3*k+2)*d+3*k*d^2-2*d^3

structure Row (k F d q : ℤ) : Prop where
  lo : 1 ≤ d
  hi : d ≤ k
  exact : d*q=F
  fromLeft : F < 4*G k d
  into : 4*G k d-F ≤ 24*d*(k+1-d)

theorem center_id (k d : ℤ) :
    4*G k d - 2*k^3 = (2*d-k)*(3*k^2-(2*d-k)^2)+(12*k+8)*d := by
  unfold G; ring

theorem center_diff (k d e : ℤ) :
    4*G k d-4*G k e =
      (6*k^2+12*k+8-2*((2*d-k)^2+(2*d-k)*(2*e-k)+(2*e-k)^2))*(d-e) := by
  unfold G;ring

variable {k a b i d e f q : ℤ}

theorem cap_noise (lg : 10^120 ≤ k) (ip : 0 ≤ i) (hi : i ≤ 1024)
    (r : Row (k+i) f d q) :
    0 ≤ 4*G (k+i) d-f ∧ 100*(4*G (k+i) d-f) ≤ 601*k^2 := by
  have upper := pow_le_pow_left₀ (by omega : 0 ≤ k+i+1) (by omega : k+i+1 ≤ k+1025) 2
  have u : 10^9 ≤ k := by omega
  exact ⟨by linarith only [r.fromLeft],by
    linarith only [r.into,sq_nonneg (k+i+1-2*d),upper,
      mul_le_mul_of_nonneg_right u (show 0 ≤ k by omega),u]⟩

theorem location (lg : 10^120 ≤ k) (ip : 0 ≤ i) (hi : i ≤ 1024)
    (r : Row (k+i) (quartic a b k i) d q)
    (near : 10^16*|a-2*k^3| ≤ k^3) (limit : |b| ≤ 7*k^2) :
    10^15*|2*d-k| ≤ k := by
  have lo := r.lo
  have dk := r.hi
  have kp : 0 < k := by omega
  have small : 10*|2*d-k| ≤ 11*k := by
    rcases le_total 0 (2*d-k) with h|h
    · rw [abs_of_nonneg h];omega
    rw [abs_of_nonpos h];omega
  have mid : k^2 ≤ 3*k^2-(2*d-k)^2 := by
    have w := pow_le_pow_left₀ (by positivity : 0 ≤ 10*|2*d-k|) small 2
    rw [mul_pow, sq_abs] at w
    linarith only [w,sq_nonneg k]
  have cb : 12*i*(d*(d+1)) ≤ 10^5*k^2 := by
    have t := mul_le_mul (by omega : 12*i ≤ 12*1024)
      (mul_le_mul (by omega : d ≤ 2*k) (by omega : d+1 ≤ 2*k) (by omega) (by omega))
      (by positivity) (by norm_num)
    linarith only [t,sq_nonneg k]
  have cd : (12*k+8)*d ≤ 40*k^2 := by
    have u := mul_le_mul (by omega : 12*k+8 ≤ 20*k) (by omega : d ≤ 2*k) (by omega) (by omega)
    linarith only [u]
  have gap : 4*G (k+i) d=4*G k d+12*i*(d*(d+1)) := by unfold G;ring
  have dev := abs_le.mp (short_change (a:=a) (by omega) limit ip hi)
  have havePos : 0 ≤ 12*i*(d*(d+1)) := by positivity
  have pos : 0 ≤ (12*k+8)*d := by positivity
  have far := cap_noise lg ip hi r
  have bound : |(2*d-k)*(3*k^2-(2*d-k)^2)| ≤ |a-2*k^3|+10^9*k^2 := by
    rw [abs_le]
    constructor <;> linarith only [gap,center_id k d,cb,cd,havePos,pos,dev.1,dev.2,far.1,far.2,
      le_abs_self (a-2*k^3),neg_le_abs (a-2*k^3),sq_nonneg k]
  rw [abs_mul,abs_of_nonneg ((sq_nonneg k).trans mid)] at bound
  have scale := mul_le_mul_of_nonneg_left mid (abs_nonneg (2*d-k))
  apply le_of_mul_le_mul_right _ (by positivity : 0 < k^2)
  have base := mul_le_mul_of_nonneg_right (by omega : (10:ℤ)^26 ≤ k) (sq_nonneg k)
  linarith only [bound,scale,base,near,sq_nonneg k]

theorem remainder (lg : 10^120 ≤ k) (ip : 0 ≤ i) (hi : i ≤ 1024)
    (de : 10^15*|2*d-k| ≤ k) (ee : 10^15*|2*e-k| ≤ k) :
    ∃ C R : ℤ, 10^20*|C| ≤ k^2 ∧ 10^9*|R| ≤ k^2 ∧
      4*G (k+i) d - 4*G k e = (6*k^2+C)*(d-e)+3*k^2*i+R := by
  let u := 2*d-k
  let v := 2*e-k
  let C := 12*k+8-2*(u^2+u*v+v^2)
  let R := i*(3*u*(2*d+k)+12*d)
  have h (x : ℤ) (hx : 10^15*|x| ≤ k) : 10^30*x^2 ≤ k^2 := by
    have h := pow_le_pow_left₀ (by positivity : 0 ≤ 10^15*|x|) hx 2
    rw [mul_pow,sq_abs] at h
    linarith only [h]
  have kp : 0 ≤ k := by omega
  have c : 10^20*|C| ≤ k^2 := by
    have hx : 10^30*u^2 ≤ k^2 := h _ de
    have hy : 10^30*v^2 ≤ k^2 := h _ ee
    have big := mul_le_mul_of_nonneg_right (by omega : 10^23 ≤ k) kp
    have le : |(10:ℤ)^20*C| ≤ k^2 := by
      rw [abs_le]
      unfold C
      constructor <;> linarith only [hx,hy,big,lg,kp,sq_nonneg (u-v),sq_nonneg (u+v)]
    rwa [abs_mul,abs_of_pos (by norm_num : (0:ℤ) < 10^20)] at le
  have r : 10^9*|R| ≤ k^2 := by
    have lo : 0 ≤ d := by linarith [neg_le_abs (2*d-k)]
    have up : d ≤ k := by linarith [le_abs_self (2*d-k)]
    have large := mul_le_mul_of_nonneg_right (by omega : 10^16 ≤ k) kp
    have w := mul_le_mul de (by omega : 2*d+k ≤ 3*k) (by omega) kp
    have z := abs_add_le (3*u*(2*d+k)) (12*d)
    simp only [abs_mul,abs_of_pos (by norm_num : (0:ℤ) < 3),
      abs_of_nonneg (by omega : 0 ≤ 2*d+k),abs_of_nonneg lo,abs_of_pos (by norm_num : (0:ℤ) < 12)] at z
    rw [show R=i*(3*u*(2*d+k)+12*d) by rfl,abs_mul,abs_of_nonneg ip]
    have bound := mul_le_mul_of_nonneg_right hi (abs_nonneg (3*u*(2*d+k)+12*d))
    change 10^15*|u| * (2*d+k) ≤ k*(3*k) at w
    linarith only [w,large,bound,z,up,sq_nonneg k]
  refine ⟨C,R,c,r,?_⟩
  unfold C R u v G;ring
end A366724.Lanes

/- CurveBan -/
namespace A366724.Lanes
variable {k a b i d e q c : ℤ}

theorem quartic_error (lg : 10^120 ≤ k) (ip : 0 ≤ i) (hi : i ≤ 1024) :
    100*|quartic a b k i - a - b*i - 6*k^2*i^2| ≤ k^2 := by
  have n (j : ℕ) : i^j ≤ 1024^j := pow_le_pow_left₀ ip hi j
  have p : 0 ≤ k := by omega
  have u := mul_le_mul_of_nonneg_left (n 2) p
  have v := mul_le_mul_of_nonneg_left (n 3) p
  rw [quartic,show a+b*i+(6*k^2+18*k-1)*i^2+(4*k+6)*i^3+i^4-a-b*i-6*k^2*i^2 =
    (18*k-1)*i^2+(4*k+6)*i^3+i^4 by ring,abs_of_nonneg
      (add_nonneg (add_nonneg (mul_nonneg (by omega) (sq_nonneg i)) (by positivity)) (by positivity))]
  linarith only [u,v,n 4,n 3,sq_nonneg i,lg,
    mul_le_mul_of_nonneg_right (by omega : 10^16 ≤ k) p]

set_option maxHeartbeats 750000 in
theorem lean_lanes (lg : 10^120 ≤ k) (ip : 0 ≤ i) (hi : i ≤ 1024)
    (r : Row (k+i) (quartic a b k i) d q) (s : Row k a e c)
    (near : 10^16*|a-2*k^3| ≤ k^3) (limit : |b| ≤ 7*k^2) :
    |d-e| ≤ 10^8 ∧
    let Y := 6*k^2*(d-i^2-e)-(b-3*k^2)*i+(4*G k e-a); -k^2 ≤ 10*Y ∧ 10*Y ≤ 62*k^2 := by
  have kp : 0 < k := by omega
  have de := location lg ip hi r near limit
  have u : Row (k+0) (quartic a b k 0) e c := by simpa [quartic] using s
  have ee := location lg le_rfl (by decide) u near limit
  obtain ⟨C,R,cs,rs,eq⟩ := remainder lg ip hi de ee
  have fst := cap_noise lg ip hi r
  have snd : 0 ≤ 4*G k e-a ∧ 100*(4*G k e-a) ≤ 601*k^2 :=
    by simpa [quartic] using cap_noise lg le_rfl (by decide) u
  have var := short_change (a:=a) (by omega) limit ip hi
  have small : |d-e| ≤ 10^8 := by
    have up := mul_le_mul_of_nonneg_right hi (sq_nonneg k)
    have lo := mul_nonneg ip (sq_nonneg k)
    have co : 5*k^2 ≤ 6*k^2+C := by
      linarith only [cs,neg_le_abs C,sq_nonneg k]
    have guard : |(6*k^2+C)*(d-e)| ≤ 2*10^8*k^2 := by
      rw [abs_le]
      constructor <;> linarith only [eq,fst.1,fst.2,snd.1,snd.2,
        le_abs_self (quartic a b k i-a),neg_le_abs (quartic a b k i-a),
        var,rs,neg_le_abs R,le_abs_self R,lo,up,sq_nonneg k]
    rw [abs_mul,abs_of_nonneg (le_trans (by positivity) co)] at guard
    apply le_of_mul_le_mul_left _ (by positivity : 0 < k^2)
    linarith only [guard,mul_le_mul_of_nonneg_right co (abs_nonneg (d-e)),sq_nonneg k]
  refine ⟨small,?_⟩
  have cb : 100*|C*(d-e)| ≤ k^2 := by
    rw [abs_mul]
    linarith only [cs,mul_le_mul_of_nonneg_left small (abs_nonneg C),abs_nonneg C]
  have qe := quartic_error (a:=a) (b:=b) lg ip hi
  dsimp only
  constructor <;> linarith only [cb,le_abs_self (C*(d-e)),neg_le_abs (C*(d-e)),
    eq,rs,le_abs_self R,neg_le_abs R,qe,le_abs_self (quartic a b k i-a-b*i-6*k^2*i^2),
    neg_le_abs (quartic a b k i-a-b*i-6*k^2*i^2),fst.1,fst.2,sq_nonneg k]

set_option maxHeartbeats 700000 in
theorem exclude_curve {f g : ℕ → ℤ} (lg : 10^120 ≤ k)
    (near : 10^16*|a-2*k^3| ≤ k^3) (limit : |b| ≤ 7*k^2)
    (all : ∀ i : ℕ, i ≤ 1024 → Row (k+i) (quartic a b k i) (f i) (g i)) : False := by
  have kp : 0 < k := by omega
  have start : Row k a (f 0) (g 0) := by simpa [quartic] using all 0 (by decide)
  have near0 (i : ℕ) (hi : i ≤ 1024) := location lg (by omega : 0 ≤ (i:ℤ)) (by omega)
    (all i hi) near limit
  have z (i : ℕ) (hi : i ≤ 1024) := lean_lanes lg (by omega : 0 ≤ (i:ℤ)) (by omega)
    (all i hi) start near limit
  have down (i : ℕ) (hi : i ≤ 1024) : k ≤ 3*f i := by
    linarith only [near0 i hi,neg_le_abs (2*f i-k),kp]
  have bound : |g 0| ≤ 32*k^2 := by
    have ap : 0 < a := by
      linarith only [near,neg_le_abs (a-2*k^3),show 0 < k^3 by positivity]
    have lo : 0 < f 0 := start.lo
    have gg : 0 < g 0 := pos_of_mul_pos_right (by rw [start.exact]; exact ap : 0 < f 0*g 0) lo.le
    rw [abs_of_pos gg]
    apply le_of_mul_le_mul_left _ kp
    linarith only [start.exact,mul_le_mul_of_nonneg_right (down 0 (by decide)) gg.le,
      near,le_abs_self (a-2*k^3),show 0 < k^3 by positivity]
  have c0 := near0 0 (by decide)
  have temp := le_abs_self (2*f 0-k)
  have temp2 := neg_le_abs (2*f 0-k)
  apply quadratic_strip (k:=k) (a:=a) (b:=b) (f:=f) (g:=g) lg limit
    (fun i hi ↦ (all i hi).exact) down (fun i hi ↦ (z i hi).1) bound
    (by omega) (by omega) (by linarith only [near,le_abs_self (a-2*k^3),show 0 < k^3 by positivity])
  intro i hi j hj
  obtain ⟨l,u⟩ := (z i hi).2
  obtain ⟨l',u'⟩ := (z j hj).2
  linarith only [u,l',sq_nonneg k]

end A366724.Lanes

/- HitCoordinates -/
namespace A366724.Lanes
open Local

def height (v k y : ℕ) := 4*Edge.coord v k y

theorem height_eq (v k y : ℕ) :
    height v k y = 24*((start k:ℤ)+Local.span k k+v-y) := by
  unfold height Edge.coord
  rw [Local.span_step,show k+1-k=1 by omega]
  push_cast
  ring

theorem height_start {k : ℕ} (hk : 2 ≤ k) (v y : ℕ) :
    height v k y = Quartic.P (k+1)+24*((v:ℤ)-4-y) := by
  rw [height_eq,start_agree (by omega),start_step k hk]
  push_cast
  ring

theorem width_formula (k : ℕ) :
    24*(Local.span k k:ℤ) = 4*(k:ℤ)^3+12*(k:ℤ)^2-16*k := by
  have e := Cross.span_closed k k (by omega)
  rw [Local.span_agree]
  linarith only [e]

theorem in_middle {v k y : ℕ} (big : 100 ≤ k) (vk : v ≤ k)
    (l : (k:ℤ)^3 ≤ height v k y) (u : height v k y ≤ 3*(k:ℤ)^3) :
    start k < y ∧ y < start k+Local.span k k := by
  have k1 : (100:ℤ) ≤ k := by exact_mod_cast big
  have sq := mul_le_mul_of_nonneg_right k1 (Nat.cast_nonneg k)
  have ku := mul_le_mul_of_nonneg_right k1 (sq_nonneg (k:ℤ))
  have lk : (v:ℤ) ≤ k := by exact_mod_cast vk
  rw [height_eq] at l u
  constructor
  · exact_mod_cast (show (start k:ℤ) < y by
      linarith only [u,width_formula k,sq,ku,k1,Nat.cast_nonneg (α:=ℤ) v])
  · exact_mod_cast (show (y:ℤ) < (start k:ℤ)+Local.span k k by
      linarith only [l,lk,sq,ku,k1])

theorem row_of_hit {v k y : ℕ} (big : 100 ≤ k) (vk : v ≤ k)
    (l : (k:ℤ)^3 ≤ height v k y) (u : height v k y ≤ 3*(k:ℤ)^3)
    (hit : pos v y) : ∃ d q : ℤ, Row k (height v k y) d q := by
  obtain ⟨lo,hi⟩ := in_middle big vk l u
  have end' := start_step k (by omega)
  obtain ⟨o,eq,h⟩ := same_phase (k:=k) (by omega) lo.le (by omega) hit
  rcases row_rep h with z|⟨j,r,hj,jk,_,step,cap⟩
  · omega
  have lr : r+1 ≤ j := by
    rw [span_step,step] at cap
    exact Nat.le_of_mul_le_mul_right (Nat.le_of_add_le_add_left cap) (by omega)
  let d : ℤ := (k:ℤ)+1-j
  let q := 4*(Edge.quad k d-6*(r+1))
  have dp : 1 ≤ d := by unfold d; omega
  have top : d ≤ k := by unfold d; omega
  have shift : (y:ℤ)+((k:ℤ)-v)= (start k:ℤ)+Local.span k j+((r:ℤ)+1)*d := by
    have t := congrArg (fun t : ℕ ↦ (t:ℤ)) step
    rw [Nat.cast_add,Nat.cast_sub vk,Nat.cast_add,Nat.cast_mul,Nat.cast_sub (by omega : j ≤ k+1)] at t
    push_cast at t
    unfold d;rw [eq,Nat.cast_add];linarith only [t]
  have prod : d*q = height v k y := by
    have e := Edge.row_total k j jk
    change 6*((Local.span k (k+1):ℤ)-Local.span k j)=d*Edge.quad k d at e
    unfold q height Edge.coord;linarith only [e,shift]
  have gap : 4*G k d-height v k y=24*d*((r:ℤ)+1) := by
    rw [← prod];unfold G q Edge.quad;ring
  refine ⟨d,q,dp,top,prod,?_,?_⟩
  · have t : 0 < 24*d*((r:ℤ)+1) := by positivity
    linarith only [gap,t]
  rw [gap]
  exact mul_le_mul_of_nonneg_left (by unfold d;omega) (by positivity)

theorem along_change {k : ℕ} (hk : 2 ≤ k) (v y m n i : ℕ) :
    height v (k+i) (y+i*(n*m)) =
      quartic (height v k y)
        (4*(k:ℤ)^3+18*(k:ℤ)^2-2*k+66-24*n*m) k i := by
  rw [height_start (by omega),height_start hk]
  unfold quartic Quartic.P
  push_cast
  ring
end A366724.Lanes

/- Rates -/
namespace A366724.Lanes
open Local A366724.Arc

variable {v A K x m n : ℕ}

theorem narrow_width (huge : 10^140 ≤ v) (_vk : v ≤ K)
    (width : (K-v)^5 ≤ 2^96*v^4) : 10^22*(K-v) ≤ v := by
  by_contra! bad
  have hi := Nat.pow_lt_pow_left bad (by decide : (5:ℕ) ≠ 0)
  have sm : ((10:ℕ)^22)^5*2^96 ≤ v := le_trans (by decide +kernel) huge
  have l := Nat.mul_le_mul_right (v^4) sm
  have r := Nat.mul_le_mul_left (((10:ℕ)^22)^5) width
  rw [mul_pow] at hi
  linarith only [hi,l,r]

theorem slow_rate (huge : 10^140 ≤ v) (vk : v ≤ K)
    (width : 10^22*(K-v) ≤ v) : 5*rate K ≤ v^3 := by
  have vk' : (100:ℤ)*K ≤ 101*v := by omega
  have n : (1000:ℤ) ≤ v := by omega
  have ap : (0:ℤ) ≤ K := by omega
  have eq := rate_closed (by omega : 2 ≤ K)
  unfold Quartic.Q at eq
  have sq := pow_le_pow_left₀ (by positivity) vk' 2
  have cub := pow_le_pow_left₀ (by positivity) vk' 3
  have r := mul_le_mul_of_nonneg_right n (sq_nonneg (v:ℤ))
  have s := mul_le_mul_of_nonneg_right n (Nat.cast_nonneg v)
  exact_mod_cast (show (5:ℤ)*rate K ≤ (v:ℤ)^3 by linarith only [eq,sq,cub,r,s,ap,n])

theorem fine_step (huge : 10^140 ≤ v) (va : v ≤ A) (ak : A < K)
    (width : 10^22*(K-v) ≤ v) (lo : start A ≤ x)
    (hi : x+(v+1)*m < start (K+1)) : 5*m ≤ (K-A+1)*v^2 := by
  have h (d j : ℕ) (j0 : 2 ≤ j) (cap : j+d ≤ K+1) :
      start (j+d) ≤ start j+d*rate K := by
    induction d with
    | zero => simp
    | succ d ih =>
      have pre := ih (by omega)
      have mono : rate (j+d) ≤ rate K := by
        have e := slope (v:=2) (K:=K) (a:=j+d) (b:=K) (by decide) (by omega)
          (by omega) (by omega)
        omega
      rw [← Nat.add_assoc,inc_start (by omega : 2 ≤ j+d),Nat.succ_mul]
      omega
  have e := h (K-A+1) A (by omega) (by omega)
  rw [show A+(K-A+1)=K+1 by omega] at e
  have small : v*m ≤ (K-A+1)*rate K := by rw [Nat.succ_mul] at hi; omega
  apply Nat.le_of_mul_le_mul_right _ (show 0 < v by omega)
  linarith only [Nat.mul_le_mul_left (K-A+1) (slow_rate huge (by omega) width),small]

theorem bracket {a b k : ℕ} (ab : a ≤ b)
    (lo : rate a < k) (hi : k ≤ rate b) :
    ∃ j, a ≤ j ∧ j < b ∧ rate j ≤ k ∧ k ≤ rate (j+1) := by
  induction b,ab using Nat.le_induction with
  | base => omega
  | succ j l ih =>
    rcases le_or_gt k (rate j) with small|large
    · obtain ⟨r,c,d,e,f⟩ := ih small
      exact ⟨r,c,by omega,e,f⟩
    exact ⟨j,l,by omega,large.le,hi⟩

theorem choose_lane (huge : 10^140 ≤ v) (va : v ≤ A) (wide : 10000 ≤ K-A)
    (step : 5*m ≤ (K-A+1)*v^2) (pos : 1 ≤ m) :
    ∃ k n : ℕ, A < k ∧ k+1024 < K ∧ 1 ≤ n ∧ rate k ≤ n*m ∧ n*m ≤ rate (k+1) := by
  let n := rate (A+1)/m+1
  have vp : 2 ≤ v := by omega
  have lc : rate (A+1) < n*m := (Nat.div_lt_iff_lt_mul pos).mp (Nat.lt_succ_self _)
  have uc : n*m ≤ rate (A+1)+m := by
    unfold n; rw [Nat.succ_mul]; exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  have grow := (slope (v:=v) (a:=A+1) (b:=K-1024) (K:=K) vp (by omega)
    (by omega) (by omega)).1
  have enough : 2*m ≤ (K-1024-(A+1))*v^2 := by
    have base := Nat.mul_le_mul_right (v^2)
      (show 2*(K-A+1) ≤ 5*(K-1024-(A+1)) by omega)
    linarith only [step,base]
  obtain ⟨k,a,b,c,d⟩ := bracket (by omega : A+1 ≤ K-1024) lc (by omega)
  exact ⟨k,n,a,by omega,Nat.succ_pos _,c,d⟩

end A366724.Lanes

/- Transversal -/
/-! Follow an arithmetic transversal through 1,025 full phases. -/
namespace A366724.Lanes
open Local A366724.Arc

variable {v k x m n y K i : ℕ}

theorem transversal_slope (big : 10^120 ≤ k) (lo : rate k ≤ n*m) (hi : n*m ≤ rate (k+1)) :
    |4*(k:ℤ)^3+18*(k:ℤ)^2-2*k+66-24*n*m| ≤ 7*(k:ℤ)^2 := by
  have lower := rate_closed (by omega : 2 ≤ k)
  have upper := rate_closed (by omega : 2 ≤ k+1)
  unfold Quartic.Q at lower upper
  push_cast at upper
  have a : (rate k:ℤ) ≤ (n:ℤ)*m := by exact_mod_cast lo
  have b : (n:ℤ)*m ≤ rate (k+1) := by exact_mod_cast hi
  have t : (1000:ℤ) ≤ k := by omega
  have u := mul_le_mul_of_nonneg_right t (Nat.cast_nonneg k)
  rw [abs_le]
  constructor <;> linarith only [a,b,lower,upper,t,u]

theorem transversal_range {a b j : ℤ} (lg : 10^120 ≤ k)
    (close : 10^16*|a-2*(k:ℤ)^3| ≤ (k:ℤ)^3)
    (lim : |b| ≤ 7*(k:ℤ)^2) (l : 0 ≤ j) (r : j ≤ 1024) :
    ((k:ℤ)+j)^3 ≤ quartic a b k j ∧ quartic a b k j ≤ 3*((k:ℤ)+j)^3 := by
  have kp : (10:ℤ)^120 ≤ k := by exact_mod_cast lg
  have grow := mul_le_mul_of_nonneg_right (by omega : (10:ℤ)^12 ≤ k) (sq_nonneg (k:ℤ))
  have nearby := abs_le.mp (short_change (a:=a) (by omega) lim l r)
  have low := pow_le_pow_left₀ (Nat.cast_nonneg (α:=ℤ) k)
    (show (k:ℤ) ≤ k+j by omega) 3
  have high := pow_le_pow_left₀ (by omega : 0 ≤ (k:ℤ)+j)
    (show (k:ℤ)+j ≤ k+1024 by omega) 3
  have sq := mul_le_mul_of_nonneg_right (by omega : (10:ℤ)^12 ≤ k) (Nat.cast_nonneg k)
  have l1 := le_abs_self (a-2*(k:ℤ)^3)
  have l2 := neg_le_abs (a-2*(k:ℤ)^3)
  constructor <;> linarith only [low,high,nearby.1,nearby.2,kp,grow,sq,l1,l2,close]

theorem transversal_center (big : 10^120 ≤ k) (vk : v ≤ k)
    (gap : 10^20*m ≤ k^3) (l : start k+k^3/12 ≤ y)
    (r : y ≤ start k+k^3/12+m) : 10^16*|height v k y-2*(k:ℤ)^3| ≤ (k:ℤ)^3 := by
  have hi : (10:ℤ)^120 ≤ k := by exact_mod_cast big
  have d := mul_le_mul_of_nonneg_right (by omega : (10:ℤ)^21 ≤ k) (sq_nonneg (k:ℤ))
  have sq := mul_le_mul_of_nonneg_right (by omega : (100:ℤ) ≤ k) (Nat.cast_nonneg k)
  have c : 10^20*(m:ℤ) ≤ (k:ℤ)^3 := by exact_mod_cast gap
  have left : 12*(start k:ℤ)+(k:ℤ)^3 ≤ 12*(y:ℤ)+12 := by
    exact_mod_cast (show 12*start k+k^3 ≤ 12*y+12 by omega)
  have right : 12*(y:ℤ) ≤ 12*(start k:ℤ)+(k:ℤ)^3+12*(m:ℤ) := by
    exact_mod_cast (show 12*y ≤ 12*start k+k^3+12*m by omega)
  have up : (v:ℤ) ≤ k := by omega
  rw [height_eq,← abs_of_pos (by norm_num : (0:ℤ) < 10^16),← abs_mul,abs_le]
  constructor <;> linarith only [hi,sq,d,c,left,right,width_formula k,up,Nat.cast_nonneg (α:=ℤ) v]

set_option maxHeartbeats 1000000 in
theorem prefix_lane {A : ℕ} (hv : 10^140 ≤ v) (va : v ≤ A) (wide : 10000 ≤ K-A)
    (close : 10^22*(K-v) ≤ v) (hm : 1 ≤ m) (p : ∀ j : ℕ, x+j*m < start K → pos v (x+j*m))
    (l : start A ≤ x) (r : x < start (A+1))
    (_enter : start K ≤ x+(v+1)*m) (last : x+(v+1)*m < start (K+1)) : False := by
  have rateBound := fine_step hv va (by omega : A < K) close l last
  obtain ⟨k,n,e,fit,_,lo,hi⟩ := choose_lane hv va wide rateBound hm
  have vk : v ≤ k := by omega
  have big : 10^120 ≤ k := by omega
  have low := r.trans_le (start_mono e)
  have small : 10^20*m ≤ k^3 := by
    have w : 10^20*(K-A+1) ≤ v := by omega
    linarith only [mul_le_mul_of_nonneg_right w (Nat.zero_le (v^2)),rateBound,Nat.pow_le_pow_left vk 3]
  let y := start k+k^3/12
  let q := (y-x)/m+1
  have xl : x ≤ y := by unfold y;omega
  have lower : y ≤ x+q*m := by
    have h : y-x < q*m := (Nat.div_lt_iff_lt_mul hm).mp (Nat.lt_succ_self _)
    omega
  have upper : x+q*m ≤ y+m := by
    unfold q
    rw [Nat.succ_mul]
    have := Nat.div_mul_le_self (y-x) m
    omega
  let w := x+q*m
  let a := height v k w
  let b := 4*(k:ℤ)^3+18*(k:ℤ)^2-2*k+66-24*n*m
  have smallA : 10^16*|a-2*(k:ℤ)^3| ≤ (k:ℤ)^3 :=
    transversal_center big vk small lower upper
  have smallB : |b| ≤ 7*(k:ℤ)^2 := transversal_slope big lo hi
  have hits (i : ℕ) (h : i ≤ 1024) :
      ∃ f g, Row ((k:ℤ)+i) (quartic a b k i) f g := by
    let z := w+i*(n*m)
    have eq : height v (k+i) z = quartic a b k i := along_change (by omega) _ _ _ _ _
    obtain ⟨front,back⟩ := transversal_range big smallA smallB (Nat.cast_nonneg i) (by omega)
    rw [← eq,← Nat.cast_add] at front back
    have good := in_middle (by omega : 100 ≤ k+i) (by omega) front back
    have reach := start_mono (by omega : k+i+1 ≤ K)
    have len := start_step (k+i) (by omega)
    have id : z = x+(q+i*n)*m := by unfold z w;ring
    have atz : pos v z := by rw [id]; exact p _ (by omega)
    rw [← eq,← Nat.cast_add]
    exact row_of_hit (by omega) (by omega) front back atz
  choose f g hg using (fun i ↦ hits (min i 1024) (min_le_right _ _))
  apply exclude_curve (f:=f) (g:=g) (by exact_mod_cast big : (10:ℤ)^120 ≤ k) smallA smallB
  intro i h
  simpa only [min_eq_left h] using hg i

theorem across_many {A : ℕ} (hv : 10^140 ≤ v) (va : v ≤ A) (wide : 10000 ≤ K-A)
    (close : 10^22*(K-v) ≤ v) (hm : 1 ≤ m) (p : Local.line v x m)
    (l : start A ≤ x) (r : x < start (A+1))
    (enter : start K ≤ x+(v+1)*m) (last : x+(v+1)*m < start (K+1)) : False := by
  apply prefix_lane hv va wide close hm _ l r enter last
  intro i hi
  exact p i (Nat.le_of_mul_le_mul_right (show i*m ≤ (v+1)*m by omega) hm)

end A366724.Lanes

/- ParallelCell -/
namespace A366724.Lanes
open Finset Mesh

variable {k a b x y c d f g t : ℤ}

/-- d is an interior period, so the row slope is uniformly positive. -/
def Deep (k d : ℤ) := k ≤ 10^7*d ∧ k ≤ 10^7*(k-d)

theorem product_floor (pk : 0 < k) (hd : Deep k d) :
    k^2 ≤ 10^14*(d*(k-d)) := by
  obtain ⟨l,u⟩ := hd
  have b := mul_le_mul l u pk.le (pk.le.trans l)
  linarith only [b]

theorem period_move (pk : 10^140 ≤ k) (dx : Deep k x) (dy : Deep k y)
    (r : Row k f x c) (s : Row k g y d)
    (short : |f-g| ≤ 10^17*k^2) : |x-y| ≤ 10^31 := by
  have kp : 0 < k := by omega
  have u : Row (k+0) f x c := by simpa using r
  have v : Row (k+0) g y d := by simpa using s
  have er := cap_noise (by omega) le_rfl (by decide) u
  have es := cap_noise (by omega) le_rfl (by decide) v
  rw [add_zero] at er es
  have product := product_floor kp dx
  have product' := product_floor kp dy
  let z := 6*k^2+12*k+8-2*((2*x-k)^2+(2*x-k)*(2*y-k)+(2*y-k)^2)
  have low : k^2 ≤ 10^13*z := by
    unfold z
    linarith only [product,product',sq_nonneg (x-y),kp,sq_nonneg k]
  have zp : 0 ≤ z := by linarith only [low,sq_nonneg k]
  have up : |4*G k x-4*G k y| ≤ 2*10^17*k^2 := by
    rw [abs_le]
    constructor <;> linarith only [short,le_abs_self (f-g),neg_le_abs (f-g),
      er.1,er.2,es.1,es.2,sq_nonneg k]
  rw [center_diff] at up
  change |z*(x-y)| ≤ _ at up
  rw [abs_mul,abs_of_nonneg zp] at up
  apply le_of_mul_le_mul_left _ (by positivity : 0 < k^2)
  linarith only [up,mul_le_mul_of_nonneg_right low (abs_nonneg (x-y)),sq_nonneg k]

theorem period_error (pk : 10^140 ≤ k) (dx : Deep k x) (dy : Deep k y)
    (s : |x-y| ≤ 10^31) : let T := 24*y*(k-y)
    20*|4*G k x-4*G k y-T*(x-y)| ≤ T ∧ 20*(24*x*(k+1-x)-T) ≤ T := by
  obtain ⟨l,u⟩ := dx
  have ky := dy.2
  have ly := dy.1
  have kp : 0 < k := by omega
  let T := 24*y*(k-y)
  have low : k^2 ≤ 10^14*T := by
    unfold T
    linarith only [product_floor kp dy,sq_nonneg k]
  have cover : 10^90*k ≤ T := by
    have z := mul_le_mul_of_nonneg_right pk kp.le
    linarith only [z,low,kp]
  have ax : |k-x-y| ≤ k := by rw [abs_le];omega
  have small : |(x-y)*(k-x-y)| ≤ 10^31*k := by
    rw [abs_mul]
    exact mul_le_mul s ax (abs_nonneg _) (by norm_num)
  change 20*|4*G k x-4*G k y-T*(x-y)| ≤ T ∧ 20*(24*x*(k+1-x)-T) ≤ T
  constructor
  · rw [show 4*G k x-4*G k y-T*(x-y)=
        (12*k+8+12*(x-y)*(k-x-y)+4*(x-y)^2)*(x-y) by unfold T G;ring,
        abs_mul]
    have sq := pow_le_pow_left₀ (abs_nonneg _) s 2
    rw [sq_abs] at sq
    have m : |(12*k+8)+12*(x-y)*(k-x-y)+4*(x-y)^2| ≤ 10^35*k := by
      rw [abs_le]
      constructor <;> linarith only [sq,sq_nonneg (x-y),le_abs_self ((x-y)*(k-x-y)),
        neg_le_abs ((x-y)*(k-x-y)),small,pk]
    linarith only [cover,kp,mul_le_mul m s (abs_nonneg _) (by positivity)]
  · have right : x ≤ k := by omega
    have ident : 24*x*(k+1-x)-T=24*(x+(x-y)*(k-x-y)) := by unfold T;ring
    rw [ident]
    linarith only [cover,kp,le_abs_self ((x-y)*(k-x-y)),small,right]

theorem fixed_strip {F G' : ℕ → ℤ}
    (lg : 10^140 ≤ k) (gp : 0 ≤ b) (gu : b ≤ 10^13*k^2)
    (deep : ∀ i ≤ 1024, Deep k (F i))
    (rows : ∀ i : ℕ, i ≤ 1024 → Row k (a-b*i) (F i) (G' i)) :
    Strip F (24*F 0*(k-F 0)) (-b) ∧
    (∀ i ≤ 1024, |F i-F 0| ≤ 10^31) := by
  let T := 24*F 0*(k-F 0)
  have ref : Row k a (F 0) (G' 0) := by simpa using rows 0 (by decide)
  have kp : 0 < k := by omega
  have t0 : 0 ≤ T := by
    have x := deep 0 (by decide)
    unfold T; obtain ⟨l,r⟩ := x
    exact mul_nonneg (by omega) (by omega)
  have tight (i : ℕ) (hi : i ≤ 1024) : |F i-F 0| ≤ 10^31 := by
    apply period_move lg (deep i hi) (deep 0 (by decide)) (rows i hi) ref
    rw [sub_sub_cancel_left,abs_neg,abs_of_nonneg (by positivity : 0 ≤ b*(i:ℤ))]
    linarith only [mul_le_mul gu (by omega : (i:ℤ) ≤ 1024)
      (by omega : 0 ≤ (i:ℤ)) (by positivity),sq_nonneg k]
  have close (i : ℕ) (hi : i ≤ 1024) :
      let Y := T*(F i-F 0) + b*i + 4*G k (F 0)-a; -T ≤ 20*Y ∧ 20*Y ≤ 22*T := by
    have h := period_error lg (deep i hi) (deep 0 (by decide)) (tight i hi)
    change 20*|4*G k (F i)-4*G k (F 0)-T*(F i-F 0)| ≤ T ∧
      20*(24*F i*(k+1-F i)-T) ≤ T at h
    let D := 4*G k (F i)-4*G k (F 0)-T*(F i-F 0)
    have er : 20*|D| ≤ T := h.1
    have upper := (rows i hi).into
    have lower := (rows i hi).fromLeft
    dsimp only
    constructor <;> linarith only [er,h.2,le_abs_self D,neg_le_abs D,upper,lower]
  refine ⟨?_,tight⟩
  intro i hi j hj
  obtain ⟨l,r⟩ := close i hi
  obtain ⟨u,v⟩ := close j hj
  change 4*(T*(F i-F j)- -b*((i:ℤ)-j)) ≤ 5*T
  linarith only [r,u,t0]

end A366724.Lanes

/- Horizontal -/
namespace A366724.Lanes
open Finset Mesh

set_option maxHeartbeats 950000 in
theorem no_flat {k a b : ℤ} {f g : ℕ → ℤ}
    (lg : 10^140 ≤ k) (bp : 0 ≤ b) (ub : b ≤ 10^13*k^2)
    (deep : ∀ i ≤ 1024, Deep k (f i))
    (rows : ∀ i : ℕ, i ≤ 1024 → Row k (a-b*i) (f i) (g i))
    (size : |g 0| ≤ 32*k^2)
    (distinct : ∀ i ≤ 1024, ∀ j ≤ 1024, i < j → f i ≠ f j ∧ g i ≠ g j) :
    False := by
  obtain ⟨s,mv⟩ := fixed_strip lg bp ub deep rows
  have kp : 0 < k := by omega
  have kp' : (0:ℝ) < k := by exact_mod_cast kp
  obtain ⟨l,r⟩ := deep 0 (by decide)
  have tp : 0 < 24*f 0*(k-f 0) := mul_pos (by omega) (by omega)
  obtain ⟨h,p,z,I,hl,hu,_,_,ct,same⟩ := extract tp s
  let D (x : ℝ) := z+p*x
  let Z (x : ℝ) := a-(b:ℝ)*h*x
  have site (j) (hj : j ∈ I) : h*j ≤ 1024 := Nat.mul_le_mul hu (same j hj).1
  have dim : Fits 1 D := ((fixed (z:ℝ)).up (by decide)).add (arg.scale _)
  have bound (i) (hi : i ≤ 1024) : (k:ℝ) ≤ 10^7*(f i:ℝ) := by
    exact_mod_cast (deep i hi).1
  have val (j) (hj : j ∈ I) : D j=(f (h*j):ℝ) := by
    unfold D
    exact_mod_cast (same j hj).2.symm
  have pr (i) (hi : i ≤ 1024) : (f i:ℝ)*g i=a-(b:ℝ)*i :=
    by exact_mod_cast (rows i hi).exact
  have useP (j) (hj : j ∈ I) : D j*(g (h*j):ℝ)=Z j := by
    rw [val j hj,pr _ (site _ hj)]
    unfold Z;push_cast;ring
  have vary (j) (hj : j ∈ I) : |(g (h*j):ℝ)-g 0| ≤ 10^40*(k:ℝ) := by
    have sh : |a-b*((h*j:ℕ):ℤ)-a| ≤ 10^17*k^2 := by
      have sh := site j hj
      rw [sub_sub_cancel_left,abs_neg,abs_of_nonneg (by positivity : 0 ≤ b*((h*j:ℕ):ℤ))]
      linarith only [mul_le_mul ub (by omega : ((h*j:ℕ):ℤ) ≤ 1024)
        (by positivity) (by positivity),sq_nonneg k]
    have q0 : (f 0:ℝ)*g 0=a := by simpa using pr 0 (by decide)
    apply le_trans (diff_quot kp' (by norm_num : (0:ℝ) < 10^7) (bound _ (site _ hj))
      (pr _ (site _ hj)) q0 (by exact_mod_cast sh :
        |(a:ℝ)-b*((h*j:ℕ):ℝ)-a| ≤ 10^17*(k:ℝ)^2)
      (by exact_mod_cast mv _ (site _ hj) : |(f (h*j):ℝ)-f 0| ≤ 10^31)
      (by exact_mod_cast size : |(g 0:ℝ)| ≤ 32*(k:ℝ)^2))
    linarith only [kp']
  have cost : ((10:ℝ)^31)^2*10^40*(10^7)^2*price (1+1) 0 16 < k := by
    have hi : (10:ℝ)^140 ≤ k := by exact_mod_cast lg
    apply lt_of_lt_of_le _ hi
    norm_num [price,Mesh.cost]
  obtain ⟨Q,deg,eq⟩ := fit_quot (D:=D) (Z:=Z) (I:=I) (g:=fun i ↦ g (h*i))
    (r:=g 0) dim (line a ((b:ℝ)*h)) le_rfl (fun j hj ↦ (same j hj).1)
    (by exact_mod_cast (show 0 < f 0 by omega)) kp'
    (by norm_num : (0:ℝ) < 10^7) (bound 0 (by decide))
    (by intro j hj; rw [val j hj]; exact_mod_cast mv _ (site _ hj)) vary useP cost
  obtain ⟨i,hi,j,hj,ne⟩ := one_lt_card.mp (show 1 < #I by omega)
  have both : f (h*i) ≠ f (h*j) ∧ g (h*i) ≠ g (h*j) := by
    rcases lt_or_gt_of_ne ne with t|t
    · exact distinct _ (site _ hi) _ (site _ hj) (Nat.mul_lt_mul_of_pos_left t hl)
    have y := distinct _ (site _ hj) _ (site _ hi) (Nat.mul_lt_mul_of_pos_left t hl)
    exact ⟨y.1.symm,y.2.symm⟩
  apply two_factors (s:=I) (a:=a) (b:=(b:ℝ)*h) dim deg (by omega)
  · exact ⟨i,hi,j,hj,by rw [val _ hi,val _ hj]; exact_mod_cast both.1⟩
  · exact ⟨i,hi,j,hj,by rw [← eq _ hi,← eq _ hj];exact_mod_cast both.2⟩
  intro t ht
  rw [← eq t ht]
  exact useP _ ht

end A366724.Lanes

/- NoNear -/
namespace A366724.Lanes
open A366724.Edge A366724.Grid Local

/- Reuse the row representation of Edge.make_cell, retaining the one-sided
rounding error as well as the absolute bound. -/
theorem entered {v k t y : ℕ} {side : Bool} (tp : 1 ≤ t) (big : 4096*t^5 ≤ k)
    (zone : Zone k t y side) (p : pos v y) :
    ∃ d q, Cell v k t y side d q ∧ Row k (height v k y) d (4*q) := by
  obtain ⟨j,r,hj,jk,_,vk,hr,rj,eq,up⟩ := inner_row tp big zone p
  obtain ⟨jl,dl,wherej⟩ := row_sizes tp big zone hj jk (by omega) up
  let d : ℤ := (k:ℤ)+1-j
  let q := quad k d-6*(r:ℤ)
  have high : (t:ℤ)^5 ≤ d := by
    have dl' : t^5+j ≤ k+1 := by omega
    have e : (t:ℤ)^5+j ≤ k+1 := by exact_mod_cast dl'
    unfold d; omega
  have low : d+(t:ℤ)^5 ≤ k := by
    have e : (t:ℤ)^5 < j := by exact_mod_cast jl
    unfold d; omega
  have loc : if side then 7*(k:ℤ) ≤ 8*d else 2*d ≤ k := by
    unfold d
    split <;> split at wherej <;> first | contradiction | omega
  have pos : 1 ≤ d := by unfold d; omega
  have kd : d ≤ k := by unfold d; omega
  have t₀ : (2:ℤ) ≤ k := by omega
  have near : |quad k d-q| ≤ 6*(k:ℤ) := by
    unfold q
    rw [abs_le]
    omega
  have area : 0 ≤ quad k d ∧ quad k d ≤ 8*(k:ℤ)^2 := by
    unfold quad
    have a := mul_le_mul (show d+1 ≤ 2*(k:ℤ) by omega)
      (show 3*(k:ℤ)+2-2*d ≤ 4*k by omega) (by omega) (by omega)
    exact ⟨mul_nonneg (by omega) (by omega),by linarith only [a]⟩
  have cell : Cell v k t y side d q := by
    refine ⟨high,low,loc,near,?_,?_,?_⟩
    · rw [abs_le]
      unfold q
      constructor <;> nlinarith
    · rw [show cubic k d-d*q=d*(quad k d-q) by unfold cubic quad; ring,
        abs_mul,abs_of_pos (by omega : 0 < d)]
      have e := mul_le_mul kd near (abs_nonneg _) (by omega)
      linarith only [e]
    · have base := row_total k j jk
      have id : (y:ℤ)+((k:ℤ)-v) = start k+(Local.span k j:ℤ)+r*d := by
        have h := congrArg (fun a : ℕ ↦ (a:ℤ)) eq
        rw [Nat.cast_add,Nat.cast_sub vk,Nat.cast_add,Nat.cast_mul,
          Nat.cast_sub (by omega : j ≤ k+1)] at h
        push_cast at h
        exact h
      change 6*((Local.span k (k+1):ℤ)-Local.span k j) = d*quad k d at base
      unfold coord q
      linarith only [base,id]
  have vq : height v k y=d*(4*q) := by rw [height,cell.eq];ring
  have err : 4*G k d-height v k y=24*d*r := by
    rw [vq]
    unfold G q quad;ring
  refine ⟨d,q,cell,pos,kd,vq.symm,?_,?_⟩
  · have t : 0 < 24*d*(r:ℤ) := by positivity
    linarith only [t,err]
  rw [err]
  exact mul_le_mul_of_nonneg_left (by unfold d;omega) (by positivity)

variable {v K A k t x m y : ℕ}

set_option maxHeartbeats 800000 in
theorem along_one {side : Bool} (large : 10^140 ≤ v) (vk : v ≤ k) (kl : k ≤ 16*v)
    (tp : 1 ≤ t) (big : 4096*t^5 ≤ v) (high : v ≤ 131072*t^5)
    (gap : v^2 < 4096*m) (small : m ≤ 2000*v^2)
    (points : ∀ i ≤ 1024, Zone k t (y+i*(stride*m)) side ∧ pos v (y+i*(stride*m))) :
    False := by
  have kb := big.trans vk
  let Y i := y+i*(stride*m)
  have all i : ∃ d q, Cell v k t (Y (min i 1024)) side d q ∧
      Row k (height v k (Y (min i 1024))) d (4*q) :=
    entered tp kb (points _ (min_le_right _ _)).1 (points _ (min_le_right _ _)).2
  choose f g e using all
  have h (i : ℕ) (hi : i ≤ 1024) : Cell v k t (Y i) side (f i) (g i) ∧
      Row k (height v k (Y i)) (f i) (4*g i) := by simpa only [min_eq_left hi] using e i
  let B := 24*(stride:ℤ)*m
  have bp : 0 ≤ B := by unfold B;positivity
  have upper : B ≤ 10^13*(k:ℤ)^2 := by
    have bound : 24*stride*m ≤ 10^13*k^2 := by
      unfold stride
      linarith only [small,Nat.pow_le_pow_left vk 2,Nat.zero_le (v^2)]
    unfold B
    exact_mod_cast bound
  have sep : 4*(192*(k:ℤ)^2) < B := by
    have high : 4*(192*k^2) < 24*stride*m := by
      unfold stride
      linarith only [gap,Nat.pow_le_pow_left kl 2]
    unfold B
    exact_mod_cast high
  have eq (i : ℕ) : height v k (Y i) = height v k y-B*i := by
    unfold Y B height coord
    push_cast
    ring
  apply no_flat (f:=f) (g:=fun i ↦ 4*g i) (a:=height v k y)
    (by exact_mod_cast large.trans vk : (10:ℤ)^140 ≤ k) bp upper
  · intro i hi
    have bound : (k:ℤ) ≤ 10^7*(t:ℤ)^5 := by
      exact_mod_cast (show k ≤ 10^7*t^5 by omega)
    have a := (h i hi).1
    unfold Deep; constructor <;> linarith only [bound,a.lower,a.upper]
  · intro i hi
    rw [← eq]
    exact (h _ hi).2
  · have gg := (h 0 (by decide)).1.qsize
    rw [abs_mul,abs_of_pos (by decide : (0:ℤ) < 4)]
    linarith only [gg]
  · intro i hi j hj lt
    have ze : 192*(k:ℤ)^2 < coord v k (Y i)-coord v k (Y j) := by
      have le := mul_le_mul_of_nonneg_left (show (i:ℤ)+1 ≤ j by omega) bp
      unfold height at eq
      linarith only [eq i,eq j,sep,le]
    obtain ⟨a,b⟩ := Edge.distinct (by omega) (h i hi).1 (h j hj).1 ze
    exact ⟨a,by omega⟩

set_option maxHeartbeats 800000 in
theorem across_few (hv : 10^140 ≤ v) (va : v ≤ A) (ak : A < K)
    (early : K ≤ 16*v) (hm : 1 ≤ m) (p : Local.line v x m)
    (gap : v^2 < 4096*m) (small : m ≤ 2000*v^2) (l : x < start (A+1))
    (r : start K ≤ x+(v+1)*m) : False := by
  obtain ⟨t,tp,big,high⟩ := Edge.scale (by decide : 1 ≤ 1)
    (by omega : 4096*1^5 ≤ v)
  have top := (start_mono ak).trans r
  obtain ⟨k,side,vk,kl,lo,hi⟩ := edge_segment tp big gap va ak early l top
  have fit : (1024*stride+1)*m ≤ margin k t := by
    have h := Nat.pow_le_pow_left high 2
    have a := Nat.mul_le_mul_right (t^10) (hv.trans vk)
    unfold margin stride
    linarith only [h,small,a,Nat.zero_le (t^10)]
  obtain ⟨y,hits⟩ := subgrid hm p lo hi fit
  exact along_one hv vk (kl.trans early) tp big high gap small hits

theorem limit_path {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (early : u (v+1) ≤ 16*v) : v < 10^140 := by
  by_contra! large
  obtain ⟨_,va,lo,ls⟩ := as_pos (p 0 (by omega))
  simp only [zero_mul,Nat.add_zero] at lo ls
  obtain ⟨_,_,r,end'⟩ := as_pos (p _ le_rfl)
  have ak := Cross.mixed hv hm p
  have tight := narrow_width large (va.trans ak.le) (Cross.early_cut hv hm p early)
  have seg : Local.line v x m := fun i hi ↦ (as_pos (p i hi)).1
  rcases le_or_gt 10000 (u (v+1)-u 0) with wide|few
  · exact across_many large va wide tight hm seg lo ls r end'
  have h := fine_step large va ak tight lo end'
  have c := Nat.mul_le_mul_right (v^2) (show u (v+1)-u 0+1 ≤ 10000 by omega)
  exact across_few large va ak early hm seg (path_step hv hm p) (by linarith only [h,c]) ls r
end A366724.Lanes

/- LateHeight -/
/-! Re-use the finite difference tail with an explicit lower bound on
the terminal phase before applying the exponential amplification. -/
namespace A366724.Cross
theorem large_drops {v x m : ℕ} {u : ℕ → ℕ} (hv : 30000 ≤ v) (hm : 1 ≤ m)
    (h : path v x m u) (late : 16*v ≤ u (v+1)) (high : 2^50 ≤ u (v+1))
    (j : ℕ) (lo : v/4 ≤ j) (hi : j+1 ≤ (v+1)/2) :
    1048576 ≤ Differences.drop (back u v) 0 j := by
  let i := v+1-(j+1)
  have ei : v+1-j=i+1 := by unfold i; omega
  have left : v+1 ≤ 2*i := by unfold i; omega
  have room : i+2 ≤ v+1 := by unfold i; omega
  have half := last_half h (show i ≤ v+1 by omega) left
  have mono := path_mono h (show i ≤ i+1 by omega) (by omega)
  have v2 : 2 ≤ v := by omega
  have strict := long_drop (by omega : 144 ≤ v) hm h (i:=i) (by omega)
    (r:=(v+19)/20) (by omega) (by unfold i; omega)
  have ab := all_distinct v2 hm h (by omega) (show i < i+1 by omega) (by omega)
  have bc := all_distinct v2 hm h (by omega) (show i+1 < i+2 by omega) room
  have leap : u (i+1) < 8*(u (i+1)-u i)^2 := by
    by_contra! small
    have t : delta u (i+1) = delta u i := small_step v2 (h i (by omega))
      (h (i+1) (by omega)) (h (i+2) room) (by ring) ab bc (by omega) small
    exact strict.ne t
  have large : 524288 ≤ u (i+1)-u i := by
    by_contra! bad
    have b := Nat.pow_le_pow_left bad.le 2
    norm_num at high b
    omega
  rw [Differences.drop_zero]
  unfold back centered
  rw [ei]
  change 1048576 ≤ 2*(u (i+1):ℝ)+1-(2*(u i:ℝ)+1)
  have k : (524288:ℝ) + u i ≤ u (i+1) := by
    exact_mod_cast (show 524288 + u i ≤ u (i+1) by omega)
  linarith only [k]

theorem at_height {v x m : ℕ} {u : ℕ → ℕ} (hv : 30000 ≤ v) (hm : 1 ≤ m)
    (h : path v x m u) (late : 16*v ≤ u (v+1)) (high : 2^50 ≤ u (v+1)) : 2^(v/76) ≤ u (v+1) := by
  have c := cubic_end (by omega : 1500 ≤ v) hm h late
  have large : 8*(v^2+v) ≤ u (v+1) := by
    nlinarith [Nat.mul_le_mul_right (v^2) hv]
  have a := approx_tail (by omega : 2 ≤ v) h large (by omega)
  have z := a.exponential (n:=v/225) (b:=v/4) (large_drops hv hm h late high) (by omega)
  have z' : 8^(v/225) ≤ 3*u (v+1) := by exact_mod_cast z
  have le : 2^(v/76+2) ≤ (2:ℕ)^(3*(v/225)) :=
    Nat.pow_le_pow_right (by decide : 0 < 2) (by omega)
  rw [pow_add,pow_mul] at le
  norm_num at le
  omega


end A366724.Cross

/- Compensated -/
/-! The transversal uses only positions before the last phase. A translated
single-phase sample suffices if that many phases are not available. -/
namespace A366724.Lanes
open A366724.Orbit Local Edge

variable {v k t H x m z : ℕ} {s : ℕ → ℕ} {R : ℕ → ℕ → ℕ}

theorem stride_multiple (_large : 10^140 ≤ v) (hm : 1 ≤ m) (cost : m ≤ 2000*v^2) :
    ∃ r : ℕ, 1 ≤ r ∧ v^2 < 4096*(r*m) ∧ r*m ≤ 2000*v^2 := by
  by_cases big : v^2 < 4096*m
  · exact ⟨1,le_rfl,by simpa using big,by simpa using cost⟩
  let r := v^2/m+1
  have high : v^2 < r*m := (Nat.div_lt_iff_lt_mul hm).mp (Nat.lt_succ_self _)
  have low : r*m ≤ v^2+m := by
    unfold r; rw [Nat.succ_mul];exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  exact ⟨r,Nat.succ_pos _,by omega,by omega⟩

theorem few_cross (avail : Available t v m) (tp : 1 ≤ t) (large : 10^140 ≤ v)
    (big : 4096*t^5 ≤ v) (high : v ≤ 131072*t^5)
    (hm : 1 ≤ m) (cost : m ≤ 2000*v^2) : False := by
  obtain ⟨r,pos,gap,size⟩ := stride_multiple large hm cost
  obtain ⟨a,side,l,b,va,ak,samples,left,right⟩ := avail
  have fit : (1024*stride+1)*(r*m) ≤ margin a t := by
    have h := Nat.pow_le_pow_left high 2
    have w := Nat.mul_le_mul_right (t^10) (large.trans va)
    unfold margin stride
    linarith only [h,size,w,Nat.zero_le (t^10)]
  obtain ⟨y,y1,y2,all⟩ := samples (beginAt a t side) left
  apply along_one (side:=side) (y:=y) large va ak tp big high gap size
  intro i hi
  have up := Nat.mul_le_mul_right (stride*(r*m)) hi
  have mpos : m ≤ r*m := by simpa using (Nat.mul_le_mul_right m pos)
  rw [Nat.succ_mul,mul_assoc] at fit
  have zone : Zone a t (y+i*(stride*(r*m))) side := by
    unfold Zone; omega
  refine ⟨zone,?_⟩
  rw [← mul_assoc stride r m,← mul_assoc]
  apply all
  rw [mul_assoc,mul_assoc]
  omega

theorem limit_drift (c : Crossing s k v x m z) (p : Phase s R k (start k) z H)
    (u : Straight s (start k) z k v) (early : k ≤ 16*v)
    (small : 16*H^2 < k) : v < 10^140 := by
  by_contra! large
  have old : pos v x := by simpa using c.prior (i:=0) (by simpa using c.first)
  have hv := c.low
  obtain ⟨a,va,base,top⟩ : ∃ a, v ≤ a ∧ start a ≤ x ∧ x < start (a+1) := by
    rcases old with ⟨_,e⟩|⟨a,o,ha,e,t⟩
    · omega
    obtain ⟨_,av,lim⟩ := in_phase ha t
    exact ⟨a,av,by omega,by omega⟩
  have ak : a < k := by
    by_contra! no
    have b := start_mono no
    have := c.first
    omega
  have enter := c.last.trans_eq c.endEq.symm
  have last := c.endEq.trans_lt c.top
  have tight := narrow_width large (va.trans ak.le) (c.upper_bounds early).1
  rcases le_or_gt 10000 (k-a) with wide|few
  · exact prefix_lane large va wide tight c.step (fun _ hi ↦ c.prior hi) base top enter last
  have fee := fine_step large va ak tight base last
  have narrow := Nat.mul_le_mul_right (v^2) (show k-a+1 ≤ 10000 by omega)
  obtain ⟨t,tp,big,high⟩ := Edge.scale (by decide : 1 ≤ 32) (by omega : 4096*32^5 ≤ v)
  exact few_cross (c.available p u early small tp (by omega) big high) (by omega)
    large big high c.step (by linarith only [fee,narrow])

theorem drift_cut : UniversalCut (10^141) := by
  refine ⟨by decide +kernel,?_⟩
  intro s R k H v x m z c p u early small
  have h := limit_drift c p u early small
  rcases le_or_gt (2^96) v with large|few
  · have := c.close early large
    omega
  omega

end A366724.Lanes

/- LanesCut -/
namespace A366724.Lanes
open Local Orbit

theorem high_terminal {v x m : ℕ} {u : ℕ → ℕ}
    (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (high : 10^141 ≤ u (v+1)) : 16*v < u (v+1) ∧ 2^(v/76) ≤ u (v+1) := by
  have far : 16*v < u (v+1) := by
    by_contra! early
    have lim := limit_path hv hm p early
    have vk := (as_pos (p _ le_rfl)).2.1
    have low : 2^96 ≤ v := by omega
    have width := Cross.early_cut hv hm p early
    have bound : u (v+1)-v ≤ v := by
      by_contra! big
      have out := Nat.pow_lt_pow_left big (by decide : 5 ≠ 0)
      linarith only [out,width,Nat.mul_le_mul_right (v^4) low]
    omega
  refine ⟨far,?_⟩
  rcases le_or_gt 30000 v with h|h
  · exact Cross.at_height h hm p far.le (by omega)
  have le := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : v/76 ≤ 395)
  exact le.trans ((by decide +kernel : (2:ℕ)^395 ≤ 10^141).trans high)

theorem joint : CommonCut (10^141) := by
  refine ⟨drift_cut,?_⟩
  intro v x m u hv hm p lo
  have bound : u (v+1) < 10^141 := by
    by_contra! late
    obtain ⟨h,e⟩ := high_terminal hv hm p late
    exact lo.elim h.not_ge e.not_gt
  exact (as_pos (p (v+1) le_rfl)).2.2.2.trans_le (start_mono bound)

theorem no_compensation {t : ℕ} (ok : safe t) (bad : ¬safe (t+1))
    (late : start (10^141) ≤ t) :
    ∃ k, 10^141 ≤ k ∧ SkipData k (word t) t ∧ Early k :=
  late_failure drift_cut ok bad late

end A366724.Lanes

/- Tree -/
namespace A366724.Lanes
open Local OMA.R_oeis_a366724_R2

theorem third : H3 ↔ Merged.Near (10^141) ∧ Four.NoFour ∧ Four.FarThree := by
  have h := Merged.mixed joint.2
  constructor
  · intro a
    obtain ⟨e,r⟩ := h.mp a
    exact ⟨e,Four.from_H3 a,fun v x m u hv ↦ r v x m u (by omega)⟩
  rintro ⟨e,middle,r⟩
  apply h.mpr
  refine ⟨e,?_⟩
  intro v x m u hv hm gap p
  rcases eq_or_lt_of_le hv with f|f
  · subst v; exact (Four.use_four middle hm p).elim
  exact r v x m u f hm gap p

def Left : Prop :=
  (∀ a, Reflected.failure a=false) ∧ December.Guarded (10^2320) ∧
    Merged.Near (10^141) ∧ Four.NoFour ∧ Four.FarThree

theorem tree : (H1 ∧ H2 ∧ H3) ↔ Left :=
  and_congr Reflected.original (and_congr December.second_iff third)

theorem finish (one : ∀ a, Reflected.failure a=false) (two : December.Guarded (10^2320))
    (near : Merged.Near (10^141)) (four : Four.NoFour) (rest : Four.FarThree) :
    type_of% @OMA.S_oeis_a366724.main := by
  obtain ⟨a,b,c⟩ := tree.mpr ⟨one,two,near,four,rest⟩
  exact OMA.R_oeis_a366724_R2.main a b c

theorem exact_scope :
    ((type_of% @OMA.S_oeis_a366724.main) ∧ RemainingPrefix (10^141)) ↔ Left :=
  (Merged.exact_scope drift_cut).symm.trans tree

end A366724.Lanes
#check @A366724.Lanes.extract
#print axioms A366724.Lanes.choose_stride
#print axioms A366724.Lanes.band
#print axioms A366724.Lanes.extract
#print axioms A366724.Lanes.fit_quot
#print axioms A366724.Lanes.diff_quot
#print axioms A366724.Lanes.not_line
#print axioms A366724.Lanes.incompatible
#print axioms A366724.Lanes.row_quotient
#print axioms A366724.Lanes.quadratic_strip
#print axioms A366724.Lanes.location
#print axioms A366724.Lanes.remainder
#check @A366724.Lanes.exclude_curve
#print axioms A366724.Lanes.lean_lanes
#print axioms A366724.Lanes.exclude_curve
#print axioms A366724.Lanes.in_middle
#print axioms A366724.Lanes.row_of_hit
#print axioms A366724.Lanes.along_change
#print axioms A366724.Lanes.narrow_width
#print axioms A366724.Lanes.fine_step
#print axioms A366724.Lanes.choose_lane
#check @A366724.Lanes.across_many
#print axioms A366724.Lanes.transversal_range
#print axioms A366724.Lanes.across_many
#print axioms A366724.Lanes.prefix_lane
#print axioms A366724.Lanes.period_error
#print axioms A366724.Lanes.fixed_strip
#print axioms A366724.Lanes.no_flat
#check @A366724.Lanes.limit_path
#print axioms A366724.Lanes.along_one
#print axioms A366724.Lanes.across_few
#print axioms A366724.Lanes.limit_path
#print axioms A366724.Cross.at_height
#check @A366724.Lanes.drift_cut
#print axioms A366724.Lanes.limit_drift
#print axioms A366724.Lanes.drift_cut
#check @A366724.Lanes.high_terminal
#check @A366724.Lanes.joint
#check @A366724.Lanes.no_compensation
#print axioms A366724.Lanes.high_terminal
#print axioms A366724.Lanes.joint
#print axioms A366724.Lanes.no_compensation
#check @A366724.Lanes.third
#check @A366724.Lanes.tree
#check @A366724.Lanes.finish
#check @A366724.Lanes.exact_scope
#print axioms A366724.Lanes.third
#print axioms A366724.Lanes.tree
#print axioms A366724.Lanes.finish
#print axioms A366724.Lanes.exact_scope
