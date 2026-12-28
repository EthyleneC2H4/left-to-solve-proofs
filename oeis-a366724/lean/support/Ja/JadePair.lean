import JointParts
import AmpleWitness

/- JadeSplit -/
section
namespace A366724.Jade
open Finset 
noncomputable section

open Joint Ample
variable {x b c m g t z : ℕ}

theorem six {u v : ℕ} (h : u.Coprime v) (e : u*v=6*z^2) :
    ∃ r s j k : ℕ, r*s=6 ∧ u=r*j^2 ∧ v=s*k^2 := by
  have d : 2 ∣ u*v := e.symm ▸ dvd_mul_of_dvd_left (by decide) _
  rcases Nat.prime_two.dvd_mul.mp d with ⟨l,rfl⟩|⟨l,rfl⟩
  · obtain ⟨i,j,t⟩ := Joint.three (h.of_dvd_left (dvd_mul_left _ _))
      (show l*v=3*z^2 by linarith only [e])
    rcases t with ⟨r,s⟩|⟨r,s⟩
    · exact ⟨6,1,i,j,by decide,by rw [r];ring,by rw [s,one_mul]⟩
    exact ⟨2,3,i,j,by decide,by rw [r],s⟩
  obtain ⟨i,j,t⟩ := Joint.three (h.of_dvd_right (dvd_mul_left _ _))
    (show u*l=3*z^2 by linarith only [e])
  rcases t with ⟨r,s⟩|⟨r,s⟩
  · exact ⟨3,2,i,j,by decide,r,by rw [s]⟩
  exact ⟨1,6,i,j,by decide,by rw [r,one_mul],by rw [s];ring⟩

theorem domains (h : m.gcd g ∣ 4) (p : ¬2 ∣ t+m)
    (e : (g:ℤ)=chord (t:ℤ) m) (r : m*g=96*z^2) :
    ∃ a d i j : ℕ, a*d=96 ∧ a ∣ 24 ∧ m=a*i^2 ∧ g=d*j^2 := by
  obtain ⟨a,b,u,v,k,s,x,y,l,q⟩ := prepare h p e
    (show m*g=48*(2*z^2) by linarith only [r])
  obtain ⟨c,d,i,j,f,t,w⟩ := six l (show u*v=6*z^2 by linarith only [q])
  have n : a ∣ 4 := by rcases s with rfl|rfl|rfl <;> decide
  have z : c ∣ 6 := f ▸ dvd_mul_right _ _
  exact ⟨a*c,b*d,i,j,by rw [mul_mul_mul_comm,k,f];decide,
    mul_dvd_mul n z,by rw [x,t,mul_assoc],by rw [y,w,mul_assoc]⟩

end
end A366724.Jade
#print axioms A366724.Jade.six
#print axioms A366724.Jade.domains
end

/- JadeLocal -/
section
namespace A366724.Jade
open Finset 
noncomputable section

open Joint Ample
variable {x b c m g t z : ℕ}

theorem restrictions (e : R (b:ℤ)=48*z^2) :
    clean b ∧ clean ((b:ℤ)-1) := by
  have q (x : ℤ) : Local ((z:ℤ)^2) x := by
    intro p _ _
    exact ⟨z,by push_cast;ring⟩
  constructor
  · apply exclude 2 2 (by decide) (q _)
    refine ⟨2*((b:ℤ)^3+2*b^2-13*b+82),?_⟩
    unfold R at e
    push_cast
    linear_combination -2*e
  apply exclude 1 2 (by decide) (q _)
  refine ⟨2*((b:ℤ)^3+3*b^2-10*b+72),?_⟩
  unfold R at e
  push_cast
  linear_combination -2*e

set_option maxHeartbeats 750000 in
theorem raw : ∀ b m : ZMod 32,
    allowed b.val → allowed (b-1).val → (R b=0 ∨ R b=16) → R (b+m)=0 →
      (b=2 ∨ b=18) ∧ (4*m=12 ∨ 4*m=20 ∨ 2*m=28 ∨ chord (m+2*b+1) m=28) := by
  decide +kernel

theorem table : ∀ a : Fin 25, 0 < a.val → a.val ∣ 24 → ∀ i : ZMod 32,
    ((4*(a.val*i^2)=12 ∨ 4*(a.val*i^2)=20 ∨ 2*(a.val*i^2)=28) → a.val=3) ∧
     ((↑(96/a.val):ZMod 32)*i^2≠28) := by decide +kernel

theorem at_two (l : 2 ≤ b) (e : R (b:ℤ)=48*z^2)
    (u : R ((b:ℤ)+m)=96*z^2) :
    b%4=2 ∧
      (4*(m:ZMod 32)=12 ∨ 4*(m:ZMod 32)=20 ∨ 2*(m:ZMod 32)=28 ∨
      chord ((m:ZMod 32)+2*b+1) m=28) := by
  have y := restrictions e
  have b₁ := y.1.mod32 (by omega)
  have b₂ := y.2.mod32 (by omega)
  push_cast at b₁ b₂
  have t : R (b:ZMod 32)=0 ∨ R (b:ZMod 32)=16 := by
    have g := congrArg (Int.cast : ℤ → ZMod 32) e
    unfold R at g
    push_cast at g
    change R (b:ZMod 32)=48*z^2 at g
    rw [g]
    exact (show ∀ x : ZMod 32, 48*x^2=0 ∨ 48*x^2=16 by decide +kernel) _
  have f : R ((b:ZMod 32)+m)=0 := by
    have j := congrArg (Int.cast : ℤ → ZMod 32) u
    unfold R at j ⊢
    push_cast at j
    rw [j,show (96:ZMod 32)=0 by decide,zero_mul]
  obtain ⟨a,c⟩ := raw b m b₁ b₂ t f
  refine ⟨?_,c⟩
  rcases a with h|h
  · have w := congrArg ZMod.val h
    rw [ZMod.val_natCast,show (2:ZMod 32).val=2 by decide] at w
    omega
  have w := congrArg ZMod.val h
  rw [ZMod.val_natCast,show (18:ZMod 32).val=18 by decide] at w
  omega

end
end A366724.Jade
#print axioms A366724.Jade.restrictions
#print axioms A366724.Jade.raw
#print axioms A366724.Jade.table
#print axioms A366724.Jade.at_two
end

/- JadeThree -/
section
namespace A366724.Jade
open Finset 
noncomputable section

open Joint Ample
variable {x b c m g t z : ℕ}

theorem chosen {a d i j : ℕ} (p : a*d=96) (t : a ∣ 24) (e : m=a*i^2)
    (w : g=d*j^2) (l : 2 ≤ b) (h : R (b:ℤ)=48*z^2)
    (y : R ((b:ℤ)+m)=96*z^2)
    (v : (g:ℤ)=chord ((m:ℤ)+2*b+1) m) : a=3 := by
  have u : 0 < a := Nat.pos_of_dvd_of_pos t (by decide)
  have r : a ≤ 24 := Nat.le_of_dvd (by decide) t
  have k := table ⟨a,by omega⟩ u t
  dsimp only at k
  have c := (at_two l h y).2
  rcases c with x|x|x|x
  · apply (k i).1
    rw [e,Nat.cast_mul,Nat.cast_pow] at x
    exact Or.inl x
  · apply (k i).1
    rw [e,Nat.cast_mul,Nat.cast_pow] at x
    exact Or.inr (Or.inl x)
  · apply (k i).1
    rw [e,Nat.cast_mul,Nat.cast_pow] at x
    exact Or.inr (Or.inr x)
  have f := congrArg (Int.cast : ℤ → ZMod 32) v
  unfold chord Joint.slope at f
  push_cast at f
  change (g:ZMod 32)=chord ((m:ZMod 32)+2*b+1) m at f
  rw [x,w,Nat.cast_mul,Nat.cast_pow] at f
  have z : 96/a=d := by rw [← p,Nat.mul_div_cancel_left _ u]
  have n := (k j).2
  rw [z] at n
  exact (n f).elim

theorem third {i j : ℕ} (a : m=3*i^2) (v : (32:ℤ)*(j:ℤ)^2=chord ((m:ℤ)+2*b+1) m) :
    ¬(3:ℤ) ∣ (b:ℤ)+1 := by
  rintro ⟨u,t⟩
  have z := congrArg (Int.cast : ℤ → ZMod 3) v
  rw [a,show (b:ℤ)=3*u-1 by omega] at z
  unfold chord Joint.slope at z
  push_cast at z
  rw [show (3:ZMod 3)=0 by decide,zero_mul,zero_mul] at z
  have k : ∀ s : ZMod 3, 32*s^2 ≠ chord (0+2*(0-1)+1) 0 := by decide +kernel
  exact k _ z

theorem left (e : R (b:ℤ)=48*z^2) (t : b%4=2) : (3:ℤ) ∣ (b:ℤ)+1 := by
  by_contra m
  have h : jacobiSym (-1) (b+1) = -1 := by
    have o : Odd (b+1) := Nat.odd_iff.mpr (by omega)
    rw [jacobiSym.mod_right _ o,show 4*Int.natAbs (-1)=4 by decide,
      show (b+1)%4=3 by omega]
    norm_num
  obtain ⟨p,h,v,k⟩ := jacobiSym.eq_neg_one_at_prime_divisor_of_eq_neg_one h
  have d : (p:ℤ) ∣ (b:ℤ)+1 := by exact_mod_cast v
  have q : ((b:ℤ)+1) ∣ 48*((z:ℤ)^2-(-1)*2^2) := by
    refine ⟨(b:ℤ)^3+(b:ℤ)^2-14*b+96,?_⟩
    unfold R at e
    linear_combination -e
  have r : (p:ℤ) ∣ 48*2 := by
    by_contra w
    have f := (Nat.prime_iff_prime_int.mp h).dvd_or_dvd (d.trans q)
    have l := f.resolve_left (fun j ↦ w (dvd_mul_of_dvd_left j _))
    let : Fact p.Prime := ⟨h⟩
    have u := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr l
    have v : (2:ZMod p) ≠ 0 := by
      intro a
      have z : (p:ℤ) ∣ 2 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp (by simpa)
      exact w (dvd_mul_of_dvd_right z _)
    apply ZMod.nonsquare_of_jacobiSym_eq_neg_one k
    refine ⟨(z:ZMod p)/2,?_⟩
    push_cast at u ⊢
    rw [← sq,div_pow,eq_div_iff (pow_ne_zero 2 v)]
    rw [show (-1:ZMod p)*2^2= -4 by ring]
    exact (sub_eq_zero.mp u).symm
  have w : p ∣ 2^5*3 := by
    rw [show 2^5*3=(96:ℕ) by decide]
    exact_mod_cast (show (p:ℤ) ∣ 96 from r)
  rcases h.dvd_or_dvd w with s|s
  · have := (Nat.prime_dvd_prime_iff_eq h (by decide)).mp (h.dvd_of_dvd_pow s)
    subst p
    omega
  rw [(Nat.prime_dvd_prime_iff_eq h (by decide)).mp s] at d
  exact m d

end
end A366724.Jade
#print axioms A366724.Jade.chosen
#print axioms A366724.Jade.third
#print axioms A366724.Jade.left
end

/- JadeResult -/
section
namespace A366724.Jade
open Finset 
noncomputable section

open Joint Ample
variable {x b c m g t z : ℕ}

theorem quartic_eq (b : ℤ) : quartic (2*b+1)=16*R b := by
  unfold quartic R
  ring

theorem rule (l : 2 ≤ b) (p : 0 < m) (e : R (b:ℤ)=48*z^2)
    (v : R ((b:ℤ)+m)=96*z^2) : False := by
  let t := m+2*b+1
  have a : quartic ((t:ℤ)-m)=16*R (b:ℤ) := by
    rw [show (t:ℤ)-m=2*b+1 by unfold t;omega,quartic_eq]
  have w : pair t m := by
    unfold pair
    rw [a,show (t:ℤ)+m=2*((b:ℤ)+m)+1 by unfold t;omega,quartic_eq,v,e]
    ring
  have j : (m:ℤ)*chord (t:ℤ) m=96*z^2 := by linarith only [a,factor w,e]
  have h : 0 ≤ chord (t:ℤ) m := by
    apply nonneg_of_mul_nonneg_right _ (by exact_mod_cast p : (0:ℤ)<m)
    rw [j]
    positivity
  let g := (chord (t:ℤ) m).toNat
  have d : (g:ℤ)=chord (t:ℤ) m := Int.toNat_of_nonneg h
  have u : m.gcd g ∣ 4 := by
    have k := joint w
    rwa [← d,Int.gcd_natCast_natCast] at k
  rw [← d] at j
  obtain ⟨A,B,i,k,s,r,f,q⟩ := domains u (by unfold t;omega) d (by exact_mod_cast j)
  have y : (g:ℤ)=chord ((m:ℤ)+2*b+1) m := by unfold t at d;push_cast at d;exact d
  have a0 := chosen s r f q l e v y
  subst A
  rw [show B=32 by omega] at q
  rw [q] at y
  push_cast at y
  exact third f y (left e (at_two l e v).1)

theorem no_double (l : 2 ≤ b) (p : b < c) (e : R (b:ℤ)=48*z^2)
    (v : R (c:ℤ)=96*z^2) : False := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le p.le
  rw [Nat.cast_add] at v
  exact rule l (by omega) e v

end
end A366724.Jade
#print axioms A366724.Jade.rule
#print axioms A366724.Jade.no_double
end
