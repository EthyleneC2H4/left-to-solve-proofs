import Placed
namespace A366724.RowTest
open Local

/-- In the three rows j,j+p,j+2p let h=k+1-j-p. The middle
second difference plus 2p² is forced into a small interval. -/
theorem intercept {k j p h a b c r s t D : ℤ}
    (hj : k+1-j-p=h) (x : c=a+2*D) (y : b=a+D)
    (e : 6*a=T k j+6*(k+1-j)*r)
    (f : 6*b=T k (j+p)+6*(k+1-(j+p))*s)
    (g : 6*c=T k (j+2*p)+6*(k+1-(j+2*p))*t) :
    let n := t+r-2*s+2*p^2
    6*(2*p*D + (h-p)*k*p^2 + 2*p^2*r) =
      p*(T k (j+2*p)-T k j) + 6*h*(h-p)*n := by
  have u := second (j:=j) (k:=k) (p:=p) (a:=r) (b:=s) (c:=t) rfl
    (by linear_combination 6*x-12*y-e-g+2*f)
  dsimp
  subst h
  linear_combination p*g-p*e-6*p*x-6*(k+1-j-p-p)*u

def separated (k j p D : ℤ) : Prop :=
  let h := k+1-j-p
  let A := p*(T k (j+2*p)-T k j)
  let B := 6*(2*p*D+(h-p)*k*p^2)
  ∀ n : ℤ, B ≤ A+6*h*(h-p)*n → B+12*p^2*j < A+6*h*(h-p)*n

theorem no_triple {K J P A B C D : ℤ}
    (x : B=A+D) (y : C=B+D)
    (a : Sample K J A) (b : Sample K (J+P) B) (c : Sample K (J+2*P) C)
    (t : separated K J P D) : False := by
  obtain ⟨r,lr,ur,er⟩ := a
  obtain ⟨s,_,_,es⟩ := b
  obtain ⟨u,_,_,eu⟩ := c
  have e := intercept (h:=K+1-J-P) rfl (show C=A+2*D by omega) x er es eu
  dsimp at e
  have lo := mul_nonneg (sq_nonneg P) lr
  have hi := mul_le_mul_of_nonneg_left ur (sq_nonneg P)
  unfold separated at t
  dsimp at t
  have f := t (u+r-2*s+2*P^2) (by linarith only [e,lo])
  linarith only [e,hi,f]

def stop3 (k : ℕ) (rev : Bool) (j p D : ℕ) : Prop :=
  separated k (if rev then (k:ℤ)+1-j-2*p else (j:ℤ)) p D

theorem trio {k j p D a b c : ℕ} {rev : Bool}
    (x : b=a+D) (y : c=b+D)
    (r : Seen k rev j a) (s : Seen k rev (j+p) b) (u : Seen k rev (j+2*p) c)
    (h : stop3 k rev j p D) : False := by
  have ar := sample r
  have bs := sample s
  have cu := sample u
  cases rev
  · simp only [row,orient,stop3,Bool.false_eq_true,↓reduceIte] at ar bs cu h
    push_cast at bs cu
    exact no_triple (by omega) (by omega) ar bs cu h
  have la := seen_cap r
  have lb := seen_cap s
  have lc := seen_cap u
  have jk := u.2.1
  simp only [row,orient,stop3,↓reduceIte] at ar bs cu h
  let J : ℤ := k+1-j-2*(p:ℤ)
  rw [show ((k+1-(j+2*p):ℕ):ℤ)=J by unfold J;omega] at cu
  rw [show ((k+1-(j+p):ℕ):ℤ)=J+p by unfold J;omega] at bs
  rw [show ((k+1-j:ℕ):ℤ)=J+2*p by unfold J;omega] at ar
  exact no_triple (by omega) (by omega) cu bs ar h
end A366724.RowTest
#print axioms A366724.RowTest.trio
