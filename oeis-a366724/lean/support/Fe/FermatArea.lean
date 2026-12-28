import FermatSides

namespace A366724.Descent

structure Triangle (a b c : ℤ) : Prop where
  ap : 0 < a
  bp : 0 < b
  cp : 0 < c
  eq : PythagoreanTriple a b c
  area : ∃ d : ℚ, (a:ℚ)*b=2*d^2

variable {a b c : ℤ}

theorem Triangle.swap (p : Triangle a b c) : Triangle b a c := by
  obtain ⟨d,h⟩ := p.area
  exact ⟨p.bp,p.ap,p.cp,pythagoreanTriple_comm.mp p.eq,d,by rw [mul_comm,h]⟩

theorem Triangle.primitive (p : Triangle a b c) (co : a.gcd b=1)
    (odd : a%2=1) : ∃ i j k : ℤ, Triangle i j k ∧ k<c := by
  obtain ⟨m,n,l,q,r,u,par,mm⟩ := p.eq.coprime_classification' co odd p.cp
  have t := p.bp
  rw [q] at t
  have mp : 0 < m := by
    by_contra! z
    rw [show m=0 by omega] at t
    norm_num at t
  have np : 0 < n := pos_of_mul_pos_right t (by positivity)
  have mn : n < m := by
    by_contra! z
    have := p.ap
    have f := pow_le_pow_left₀ mm z 2
    omega
  obtain ⟨d,e⟩ := p.area
  have w : ((m*n*(m^2-n^2):ℤ):ℚ)=d^2 := by
    rw [l,q] at e
    push_cast at e ⊢
    linarith only [e]
  obtain ⟨d0,rd⟩ := Planes.integer (x:=d) (a:=0) (b:=m*n*(m^2-n^2)) (c:=0)
    (by push_cast at w ⊢;linear_combination -d*w)
  rw [rd] at w
  have bound : (m^2-n^2).gcd (2*m*n)=1 := by rwa [← l,← q]
  obtain ⟨A,B,C,D,v,cc,dd,u1,v1,h1,h2⟩ := split (d:=d0) mp np mn u bound par
    (by exact_mod_cast w)
  have cgt : D < C := by
    by_contra! no
    have := pow_le_pow_left₀ cc.le no 2
    omega
  refine ⟨C+D,C-D,2*A,⟨by omega,by omega,by omega,?_,(B:ℚ),?_⟩,?_⟩
  · unfold PythagoreanTriple
    linarith only [h1,h2,u1]
  · exact_mod_cast (show (C+D)*(C-D)=2*B^2 by linarith only [h1,h2,v1])
  have ab : 2 ≤ A := by
    by_contra! bad
    rw [show A=1 by omega] at u1
    norm_num at u1
    omega
  have am : A ≤ m := by nlinarith only [u1,ab]
  nlinarith only [am,r,ab,np]

theorem Triangle.reduce (p : Triangle a b c) (co : a.gcd b≠1) :
    ∃ i j k : ℤ, Triangle i j k ∧ k<c := by
  let g : ℤ := a.gcd b
  have a0 := p.ap
  have b0 := p.bp
  have c0 := p.cp
  have f : 1 < g := by
    have h := Int.gcd_pos_of_ne_zero_left b a0.ne'
    unfold g
    omega
  have p0 : 0 < g := by omega
  obtain ⟨i,u⟩ := (Int.gcd_dvd_left a b : g ∣ a)
  obtain ⟨j,v⟩ := (Int.gcd_dvd_right a b : g ∣ b)
  change a=g*i at u
  change b=g*j at v
  have eq := p.eq.eq
  rw [u,v] at eq
  have l : g ∣ c := by
    apply (Int.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp
    exact ⟨i*i+j*j,by linarith only [eq]⟩
  obtain ⟨k,w⟩ := l
  rw [u] at a0
  rw [v] at b0
  rw [w] at c0 eq
  have k0 := pos_of_mul_pos_right c0 p0.le
  obtain ⟨d,e⟩ := p.area
  refine ⟨i,j,k,⟨pos_of_mul_pos_right a0 p0.le,pos_of_mul_pos_right b0 p0.le,k0,
    ?_,d/g,?_⟩,by nlinarith only [f,w,k0]⟩
  · unfold PythagoreanTriple
    apply mul_left_cancel₀ (pow_ne_zero 2 p0.ne')
    linarith only [eq]
  have g0 : (g:ℚ) ≠ 0 := by exact_mod_cast p0.ne'
  rw [u,v] at e
  push_cast at e
  field_simp
  linarith only [e]

end A366724.Descent
#print axioms A366724.Descent.Triangle.primitive
#print axioms A366724.Descent.Triangle.reduce
