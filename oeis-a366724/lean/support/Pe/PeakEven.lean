import PeakGood
import Mathlib.Data.Nat.Factorization.Basic
namespace A366724.Peak
open Elm Finset

def content (a : Elm ℤ) := a.x.natAbs.gcd (a.y.natAbs.gcd a.z.natAbs)
def clean (M n : ℕ) : Bool :=
  let q := n/(n.gcd (M^96))
  if q.gcd M=1 then decide (q.sqrt*q.sqrt=q) else true

theorem power_ok {n : ℕ}
    (h : ∀ p k : ℕ, p.Prime → p^(2*k+1) ∣ n → p^(2*k+2) ∣ n) :
    n.sqrt*n.sqrt=n := by
  by_cases z : n=0
  · subst n;decide
  let w := ∏ p ∈ n.primeFactors, p^(n.factorization p/2)
  have t : n=w*w := by
    unfold w
    rw [← Finset.prod_mul_distrib]
    apply (Nat.prod_primeFactors_pow_factorization z).trans
    apply Finset.prod_congr rfl
    intro p hp
    rw [← pow_add]
    congr 1
    have q := (Nat.mem_primeFactors.mp hp).1
    have s : p^n.factorization p ∣ n := Nat.ordProj_dvd n p
    have k := Nat.pow_succ_factorization_not_dvd z q
    by_contra! f
    have e : 2*(n.factorization p/2)+1=n.factorization p := by omega
    exact k (by
      have b := h p (n.factorization p/2) q (by rwa [e])
      rwa [show 2*(n.factorization p/2)+2=n.factorization p+1 by omega] at b)
  rw [t,Nat.sqrt_eq]

theorem clean_of {M n : ℕ}
    (h : ∀ p k : ℕ, p.Prime → ¬p ∣ M → p^(2*k+1) ∣ n → p^(2*k+2) ∣ n) :
    clean M n=true := by
  let d := n.gcd (M^96)
  let q := n/d
  have a : d ∣ n := Nat.gcd_dvd_left _ _
  have b : d ∣ M^96 := Nat.gcd_dvd_right _ _
  have e : d*q=n := Nat.mul_div_cancel' a
  by_cases z : q.gcd M=1
  · have c : q.Coprime M := z
    have f : q.sqrt*q.sqrt=q := by
      apply power_ok
      intro p k hp u
      have v : p ∣ q := (dvd_pow_self p (by omega : 2*k+1 ≠ 0)).trans u
      have cp := c.of_dvd_left v
      have t := h p k hp (hp.coprime_iff_not_dvd.mp cp)
        (u.trans (dvd_trans (dvd_mul_left q d) (dvd_of_eq e)))
      exact (((cp.pow_right 96).of_dvd_right b).pow_left _).dvd_of_dvd_mul_left (by rwa [e])
    change (if q.gcd M=1 then decide (q.sqrt*q.sqrt=q) else true)=true
    rw [if_pos z,decide_eq_true f]
  change (if q.gcd M=1 then decide (q.sqrt*q.sqrt=q) else true)=true
  rw [if_neg z]

theorem content_factor {a : Elm ℤ} {t : ℕ} :
    t ∣ content a ↔ ∃ b, a=emb (t:ℤ)*b := by
  have lemmaD (v : ℤ) : t ∣ v.natAbs ↔ (t:ℤ) ∣ v := Int.ofNat_dvd.symm.trans Int.dvd_natAbs
  rw [content,Nat.dvd_gcd_iff,Nat.dvd_gcd_iff,lemmaD,lemmaD,lemmaD]
  constructor
  · rintro ⟨⟨x,u⟩,⟨y,v⟩,⟨z,w⟩⟩
    exact ⟨⟨x,y,z⟩,by rw [emul];exact Elm.ext u v w⟩
  rintro ⟨b,rfl⟩
  rw [emul]
  exact ⟨dvd_mul_right _ _,dvd_mul_right _ _,dvd_mul_right _ _⟩

end A366724.Peak
#print axioms A366724.Peak.clean_of
#print axioms A366724.Peak.content_factor
