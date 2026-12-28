import CubicWindow
namespace A366724.Jet
variable {K S m v x a t : ℕ}

theorem build (hv : 2 ≤ v) (sv : v ≤ 4) (kp : 2048 ≤ K) (sp : 0 < S) (mp : 0 < m)
    (width : K+2=a+S) (wide : 10^233*S < K) (eq : t=384*(x+1)+576*m)
    (l : a^4 ≤ 24*(x+1)) (u : 24*(x+(v+1)*m+1) < (K+2)^4)
    (close : K^4 < (6*S)^5) (stride : K^3*S < 120*(v+1)*m) :
    Window K S m t := by
  have far : 4*S ≤ K := by
    have h := Nat.mul_le_mul_right S (by decide +kernel : (4:ℕ) ≤ 10^233)
    omega
  have bot : K^4 ≤ t := by
    have r := Nat.pow_le_pow_left (show K ≤ 2*a by omega) 4
    linarith only [r,l,eq,Nat.zero_le m]
  have top : t ≤ (3*K)^4 := by
    have z := Nat.mul_le_mul_right m (show 3 ≤ v+1 by omega)
    have e := Nat.pow_le_pow_left (show 2*(K+2) ≤ 3*K by omega) 4
    linarith only [z,e,u,eq,Nat.zero_le m]
  have jump : m ≤ 2*S*K^3 := by
    have e := Nat.mul_le_mul_left S (Nat.pow_le_pow_left (show K+2 ≤ 2*K by omega) 3)
    have g : (K+2)^4 ≤ a^4+4*S*(K+2)^3 := by
      rw [width]
      linarith only [Nat.zero_le (a^2*S^2),Nat.zero_le (a*S^3),Nat.zero_le (S^4)]
    have a1 := Nat.mul_le_mul_right m (show 1 ≤ v+1 by omega)
    linarith only [a1,g,e,u,l,Nat.zero_le (S*K^3)]
  have s : 6*(K^3*S) ≤ 3600*m := by
    linarith only [stride,Nat.mul_le_mul_right m sv]
  have g := Nat.mul_le_mul_left ((K^3)^5) close.le
  refine ⟨by omega,sp,mp,bot,top,jump,?_⟩
  exact (show K^19 ≤ (6*(K^3*S))^5 by linarith only [g]).trans (Nat.pow_le_pow_left s _)

theorem basic (_kp : 1 ≤ K) (old : K^4 ≤ (4096*S)^5) (close : K ≤ 10^233*S) :
    K^14 ≤ (10^31*S)^17 := by
  have q := Nat.mul_le_mul (Nat.pow_le_pow_left old 3) (Nat.pow_le_pow_left close 2)
  have v := Nat.mul_le_mul_right (S^17) (show (4096:ℕ)^15*(10^233)^2 ≤ (10^31)^17
    by decide +kernel)
  linarith only [q,v]

theorem many (hv : 5 ≤ v) (far : 4096*S < K)
    (w : K^v ≤ (4096*S)^(v+1)) : K^14 ≤ (10^31*S)^17 := by
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le hv
  rw [show 5+n+1=6+n by omega,pow_add,pow_add] at w
  have t := w.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left far.le n))
  have r : K^5 ≤ (4096*S)^6 :=
    Nat.le_of_mul_le_mul_right t (pow_pos (by omega) _)
  have h := Nat.pow_le_pow_left r 3
  rw [← pow_mul,← pow_mul] at h
  have s : K^14 ≤ (4096*S)^17 := by
    apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < K)
    rw [← pow_succ]
    calc
      K^15 ≤ (4096*S)^18 := h
      _ = (4096*S)^17*(4096*S) := pow_succ _ _
      _ ≤ (4096*S)^17*K := Nat.mul_le_mul_left _ far.le
  exact s.trans (Nat.pow_le_pow_left
    (Nat.mul_le_mul_right _ (by decide : (4096:ℕ) ≤ 10^31)) 17)

end A366724.Jet
#print axioms A366724.Jet.build
#print axioms A366724.Jet.basic
#print axioms A366724.Jet.many
