import OMAReductions.R_oeis_a366724_R2
namespace A366724.Contact
open Finset

variable {n a b p w M : ℕ}

theorem prod_prime (hp : p.Prime) (P : Fin n → ℕ) (s : Finset (Fin n))
    (h : p ∣ ∏ j ∈ s, P j) : ∃ i ∈ s, p ∣ P i := by
  induction s using Finset.induction_on with
  | empty =>
    rw [prod_empty] at h
    exact (hp.not_dvd_one h).elim
  | @insert i s k ih =>
    rw [prod_insert k,hp.dvd_mul] at h
    rcases h with q|q
    · exact ⟨i,mem_insert_self _ _,q⟩
    obtain ⟨j,v,r⟩ := ih q
    exact ⟨j,mem_insert_of_mem v,r⟩

theorem large_prime (P e : Fin n → ℕ) (pr : ∀ j, (P j).Prime)
    (div : a ∣ (∏ j, P j^e j)*w) (not_small : ¬ a ∣ M*w) :
    ∃ i k, (P i)^k ∣ a ∧ ¬ (P i)^k ∣ M*w := by
  rw [Nat.dvd_iff_prime_pow_dvd_dvd] at not_small
  push Not at not_small
  obtain ⟨p,k,hp,l,r⟩ := not_small
  have q : p ∣ ∏ j, P j^e j := by
    by_contra t
    have h := ((hp.coprime_iff_not_dvd.mpr t).pow_left k).dvd_of_dvd_mul_left (l.trans div)
    exact r (dvd_mul_of_dvd_right h _)
  obtain ⟨i,_,f⟩ := prod_prime hp _ univ q
  have z := (Nat.prime_dvd_prime_iff_eq hp (pr i)).mp (hp.dvd_of_dvd_pow f)
  exact ⟨i,k,by rwa [← z],by rwa [← z]⟩

theorem pigeon (P e : Fin n → ℕ) (pr : ∀ j, (P j).Prime)
    (f : Fin (n+1) → ℕ) (pair : ∀ i j, i≠j → (f i).gcd (f j) ∣ M)
    (sub : ∀ i, f i ∣ a) (div : a ∣ (∏ j, P j^e j)*w) :
    ∃ i, f i ∣ M*w := by
  by_contra! miss
  have t (i) := large_prime P e pr ((sub i).trans div) (miss i)
  choose k r h using t
  obtain ⟨i,j,ne,eq⟩ := Fintype.exists_ne_map_eq_of_card_lt k (by simp)
  obtain ⟨li,ri⟩ := h i
  obtain ⟨lj,rj⟩ := h j
  rw [eq] at li ri
  have g := (pair i j ne).trans (dvd_mul_right M w)
  rcases le_total (r i) (r j) with a|b
  · exact ri ((Nat.dvd_gcd li ((pow_dvd_pow _ a).trans lj)).trans g)
  exact rj ((Nat.dvd_gcd ((pow_dvd_pow _ b).trans li) lj).trans g)

end A366724.Contact
#print axioms A366724.Contact.pigeon
