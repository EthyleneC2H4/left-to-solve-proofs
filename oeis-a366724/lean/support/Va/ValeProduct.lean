import ValeDouble

namespace A366724.Vale
namespace Chord

theorem integral {a b c d E H S : ℤ} (f : IsCoprime a b) (g : IsCoprime c d)
    (bp : 0 < b) (dp : 0 < d)
    (x : E*a*c=b*d*H) (y : E*(a*d+b*c)=S*b*d) : a*c ∣ H := by
  have t : E*a^2=b*(S*a-H*b) := by
    apply mul_left_cancel₀ dp.ne'
    linear_combination a*y-b*x
  have p : b ∣ E := f.symm.pow_right.dvd_of_dvd_mul_right ⟨_,t⟩
  obtain ⟨k,rfl⟩ := p
  have u : k*a*c=d*H := by
    apply mul_left_cancel₀ bp.ne'
    linear_combination x
  have v : k*(a*d+b*c)=S*d := by
    apply mul_left_cancel₀ bp.ne'
    linear_combination y
  have r : d ∣ k*a := g.symm.dvd_of_dvd_mul_right ⟨_,u⟩
  have s : d ∣ k*b := g.symm.dvd_of_dvd_mul_right ⟨S-k*a,by linear_combination v⟩
  have e : d ∣ k := by
    obtain ⟨l,m,w⟩ := f
    rw [← mul_one k,← w,mul_add,mul_left_comm k l,mul_left_comm k m]
    exact dvd_add (dvd_mul_of_dvd_right r _) (dvd_mul_of_dvd_right s _)
  obtain ⟨l,rfl⟩ := e
  refine ⟨l,?_⟩
  apply mul_left_cancel₀ dp.ne'
  linear_combination -u

def top (P Q : Base) :=
  (P.num*Q.num+3453984*P.v*Q.v)^2+4*526625028864*P.v*Q.v*(P.num*Q.v+Q.num*P.v-3*P.v*Q.v)

def mid (P Q : Base) :=
  2*((P.num*Q.v+Q.num*P.v)*(P.num*Q.num-3453984*P.v*Q.v)-6*P.num*Q.num*P.v*Q.v-
     2*526625028864*P.v^2*Q.v^2)

def bot (P Q : Base) := (P.num*Q.v-Q.num*P.v)^2

theorem small (P Q : Base) : 0 < top P Q ∧ top P Q ≤ (3*P.num*Q.num)^2 := by
  have x := P.vp
  have z := Q.vp
  have b := P.npos
  have c := Q.npos
  constructor
  · have p : 0 < P.num*Q.v+Q.num*P.v-3*P.v*Q.v := by
      linarith only [mul_lt_mul_of_pos_right P.height z,mul_lt_mul_of_pos_right Q.height x,mul_pos x z]
    unfold top
    positivity
  apply sub_nonneg.mp
  obtain ⟨i,s,t⟩ := exists_nonneg_add_of_le P.height.le
  obtain ⟨j,u,v⟩ := exists_nonneg_add_of_le Q.height.le
  unfold top
  rw [← t,← v]
  ring_nf
  positivity

theorem choose {P Q U V : Base}
    (f : bot P Q*U.num*V.num=U.v*V.v*top P Q)
    (g : bot P Q*(U.num*V.v+U.v*V.num)=mid P Q*U.v*V.v) :
    U.num ≤ 3*P.num*Q.num ∨ V.num ≤ 3*P.num*Q.num := by
  obtain ⟨w,u⟩ := small P Q
  have r := (Int.le_of_dvd w (integral U.cop_num V.cop_num U.vp V.vp f g)).trans u
  by_contra! h
  have b := P.npos
  have c := Q.npos
  rw [sq] at r
  exact (mul_lt_mul h.1 h.2.le (by positivity) U.npos.le).not_ge r

end Chord
end A366724.Vale
#print axioms A366724.Vale.Chord.choose
