import SprigBasis
import Mathlib.RingTheory.Coprime.Lemmas

namespace A366724.Sprig
variable {ι : Type} {u v w : ι → ℤ} {M A B a b : ℤ} {T : ℕ}

structure Two (w : ι → ℤ) (M : ℤ) (T : ℕ) (u v : ι → ℤ) (a b A B : ℤ) : Prop where
  pa : Peak u A
  pb : Peak v B
  up : 0 < A
  vp : 0 < B
  sorted : A ≤ B
  product : T*A*B ≤ 4*M
  pr : a.natAbs.Coprime b.natAbs
  an : a ≠ 0
  bn : b ≠ 0
  form : ∀ i, w i=a*u i+b*v i
  lower : M ≤ |a| * A+|b| * B
  first : |a| * A ≤ 4*M
  second : |b| * B ≤ 4*M
  long : T*B ≤ 8*|a| ∨ T*A ≤ 8*|b|

theorem coeff_large (side : 4 < T)
    (p : 0 < A) (q : 0 < B) (e : T*A*B ≤ 4*M) :
    A < M ∧ B < M := by
  have l := le_mul_of_one_le_right p.le (by omega : 1 ≤ B)
  have r := le_mul_of_one_le_left q.le (by omega : 1 ≤ A)
  have lt : 4*(A*B)<T*(A*B) :=
    mul_lt_mul_of_pos_right (by omega : (4:ℤ) < T) (mul_pos p q)
  rw [← mul_assoc (T:ℤ)] at lt
  omega

theorem compression [Fintype ι] (card : Fintype.card ι ≤ 5) (hw : Peak w M)
    (unit : ∃ i, |w i|=1) (t : 4 < T) (m : (T:ℤ)^4 < M) :
    ∃ u v a b A B, Two w M T u v a b A B := by
  obtain ⟨v,live,fit⟩ := narrow card hw unit (by omega) m
  have init : Plane w M T w v := ⟨live,fit,1,0,by simp⟩
  obtain ⟨u,v,A,B,p,q,r,s,i,j,g⟩ := reduced init
  have e := p.positive q
  have f := p.flip.positive r
  obtain ⟨a,b,h⟩ := p.span
  have pr : a.natAbs.Coprime b.natAbs := Int.isCoprime_iff_gcd_eq_one.mp (prim unit h)
  have area : T*A*B ≤ 4*M := by
    linarith only [mul_le_mul_of_nonneg_left g (Int.natCast_nonneg T),p.fit i j]
  obtain ⟨an,bn⟩ := coeff_large t e f area
  have l : M ≤ |a| * A+|b| * B := by
    obtain ⟨k,z⟩ := hw.top
    rw [← z,h]
    apply le_trans (abs_add_le _ _)
    rw [abs_mul,abs_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left (q.bound k) (abs_nonneg _))
      (mul_le_mul_of_nonneg_left (r.bound k) (abs_nonneg _))
  refine ⟨u,v,a,b,A,B,q,r,e,f,s,area,pr,?_,?_,h,l,limit_coeff hw h r f g,?_,?_⟩
  · intro az
    rw [az] at pr l
    have k : b.natAbs=1 := by simpa using pr
    rw [abs_zero,zero_mul,zero_add,Int.abs_eq_natAbs,k,Nat.cast_one,one_mul] at l
    omega
  · intro bz
    rw [bz] at pr l
    have k : a.natAbs=1 := by simpa using pr
    rw [abs_zero,zero_mul,add_zero,Int.abs_eq_natAbs,k,Nat.cast_one,one_mul] at l
    omega
  · apply limit_coeff hw (fun k ↦ (h k).trans (add_comm _ _)) q e (i:=j) (j:=i)
    rwa [mul_comm B,show blade v u j i=blade u v i j by unfold blade;ring]
  by_contra! z
  linarith only [l,area,mul_lt_mul_of_pos_right z.1 e,mul_lt_mul_of_pos_right z.2 f]

end A366724.Sprig
#check @A366724.Sprig.compression
#print axioms A366724.Sprig.compression
