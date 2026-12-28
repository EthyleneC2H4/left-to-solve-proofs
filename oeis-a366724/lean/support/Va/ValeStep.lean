import ValePoints

namespace A366724.Vale.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

def Code (R : W.Point) (k : ℕ) : Prop := ∃ i j l : ℤ,
    |i| < 2^(k+1) ∧ |j| < 2^(k+1) ∧ |l| < 2^(k+1) ∧ R=i • A+j • B+l • C

variable {R S : W.Point} {k : ℕ}
theorem empty : Code 0 0 := ⟨0,0,0,by norm_num,by norm_num,by norm_num,by simp⟩
theorem oneA : Code A 0 := ⟨1,0,0,by norm_num,by norm_num,by norm_num,by simp⟩
theorem oneB : Code B 0 := ⟨0,1,0,by norm_num,by norm_num,by norm_num,by simp⟩
theorem oneC : Code C 0 := ⟨0,0,1,by norm_num,by norm_num,by norm_num,by simp⟩
theorem oneD : Code D 0 := ⟨-1,1,0,by norm_num,by norm_num,by norm_num,
  by rw [← subD];simp;abel⟩
theorem oneE : Code E 0 := ⟨-1,0,1,by norm_num,by norm_num,by norm_num,
  by rw [← subE];simp;abel⟩
theorem oneF : Code F 0 := ⟨0,-1,1,by norm_num,by norm_num,by norm_num,
  by rw [← subF];simp;abel⟩
theorem oneG : Code G 0 := ⟨-1,-1,1,by norm_num,by norm_num,by norm_num,
  by rw [← subG,← subF];simp;abel⟩

theorem Code.neg (c : Code R k) : Code (-R) k := by
  obtain ⟨i,j,l,u,v,w,e⟩ := c
  exact ⟨-i,-j,-l,by rwa [abs_neg],by rwa [abs_neg],by rwa [abs_neg],
    by rw [e,neg_add,neg_add,neg_zsmul,neg_zsmul,neg_zsmul]⟩

theorem Code.raise (c : Code R 0) : Code R k := by
  obtain ⟨i,j,l,u,v,t,e⟩ := c
  have w : (2:ℤ)^(0+1) ≤ 2^(k+1) := pow_le_pow_right₀ (by decide) (by omega)
  exact ⟨i,j,l,u.trans_le w,v.trans_le w,t.trans_le w,e⟩

theorem Code.next (c : Code R 0) (d : Code S k) : Code (S+S+R) (k+1) := by
  obtain ⟨i,j,l,u,v,w,e⟩ := c
  obtain ⟨a,b,q,s,t,y,h⟩ := d
  rw [zero_add,pow_one] at u v w
  refine ⟨a+a+i,b+b+j,q+q+l,?_,?_,?_,?_⟩
  · rw [pow_succ,abs_lt];rw [abs_lt] at u s;omega
  · rw [pow_succ,abs_lt];rw [abs_lt] at v t;omega
  · rw [pow_succ,abs_lt];rw [abs_lt] at w y;omega
  rw [h,e,add_zsmul,add_zsmul,add_zsmul,add_zsmul,add_zsmul,add_zsmul]
  abel

def Lower (R : W.Point) (P : Base) :=
  ∃ S : W.Point, ∃ Q : Base, coord S=Q.X ∧ Q.num^4 ≤ 79092821217201094656*P.num ∧
    ∃ T : W.Point, Code T 0 ∧ R=S+S+T

theorem reduce {T : W.Point} {P U : Base} {x y : ℚ} (c : Code T 0)
    (h : U.num ≤ 3724878627504*P.num) (b : U.X=coord (R+T))
    (e : y^2=cubic x) (d : dup U.X x) : Lower R P := by
  obtain ⟨Q,u⟩ := model e
  obtain ⟨S,z,l⟩ := double (A:=R+T) e (by rwa [← b])
  have a := shrinks (P:=U) (Q:=Q) (clear_dup (by rwa [u]))
  refine ⟨S,Q,z.trans u.symm,?_, -T,c.neg,?_⟩
  · linarith only [a,h]
  rw [← l,add_neg_cancel_right]

theorem zero_class {P : Base} (r : P.X=coord R) (k : Kummer P.X 0) : Lower R P := by
  obtain ⟨x,y,e,g⟩ := Chord.from_zero k
  have u := P.npos
  exact reduce (U:=P) empty (by omega) (by rwa [add_zero]) e g

theorem pick {P Q U : Base} {y t : ℚ} (p : y^2=cubic P.X) (q : t^2=cubic Q.X)
    (low : Q.num ≤ 1241626209168) (e : P.X ≠ Q.X) (a : Chord.related P.X Q.X)
    (c : Code (pt q) 0) (x : U.X=Chord.step P.X y Q.X t)
    (s : U.num ≤ 3*P.num*Q.num) : Lower (pt p) P := by
  obtain ⟨z,w,g,b⟩ := Chord.bisect p q e a
  have h := mul_le_mul_of_nonneg_left low P.npos.le
  exact reduce (U:=U) c (by linarith only [h,s]) (by rwa [addition p q e]) g (by rwa [x])

theorem orient {P Q : Base} {y t : ℚ} (p : y^2=cubic P.X) (q : t^2=cubic Q.X)
    (low : Q.num ≤ 1241626209168) (a : Chord.related P.X Q.X) (c : Code (pt q) 0) :
    Code (pt p) 0 ∨ Lower (pt p) P := by
  by_cases e : P.X=Q.X
  · left
    rcases same (A:=pt p) (B:=pt q) e with w|w
    · exact w.symm ▸ c
    exact w.symm ▸ c.neg
  right
  have n : (-t)^2=cubic Q.X := by rwa [neg_sq]
  obtain ⟨u,v⟩ := Chord.reflected p q e
  obtain ⟨r,s⟩ := Chord.reflected p n e
  obtain ⟨U,x⟩ := model v
  obtain ⟨V,z⟩ := model s
  rcases Chord.bound p q e x z with f|f
  · exact pick p q low e a c x f
  exact pick p n low e a (by rw [← negate];exact c.neg) z f

end
end A366724.Vale.MW
#print axioms A366724.Vale.MW.orient
#print axioms A366724.Vale.MW.Code.next
