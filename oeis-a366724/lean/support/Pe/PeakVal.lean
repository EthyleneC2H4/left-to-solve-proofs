import PeakEven
namespace A366724.Peak
open Elm

variable {a t q : Elm ℤ} {u : ℤ} {p : ℕ} {P : Base}

theorem div_content (p : ℕ) (a : Elm ℤ) :
    p ∣ content a ↔ reduceAt p a=0 := by
  rw [content_factor]
  exact ⟨fun ⟨b,s⟩ ↦ s.symm ▸ scalar_clear p b,extract⟩

theorem valuation [Fact p.Prime] (D : Disc p) (d : t*q=emb u)
    (n : (u:ZMod p) ≠ 0) (r : ∃ b, t*a=b^2) (k : ℕ)
    (h : p^(2*k+1) ∣ content a) : p^(2*k+2) ∣ content a := by
  have pp := (Fact.out : p.Prime).pos
  induction k generalizing a with
  | zero =>
    obtain ⟨b,f⟩ := r
    have v := preserve D d n f
    change p^1 ∣ content a at h
    rw [pow_one] at h
    have w := (clear_prop p a).mpr ((div_content p a).mp h)
    rw [keeps,w,Bool.not_true,Bool.false_or,clear_prop] at v
    rw [show 2*0+2=2 by decide,sq,div_content]
    exact v
  | succ k ih =>
    obtain ⟨b,hb⟩ := r
    obtain ⟨r,hr⟩ := content_factor.mp h
    let c := emb ((p:ℤ)^(2*k+1))*r
    have z : a=(emb (p:ℤ))^2*c := by
      rw [hr,Nat.cast_pow,show 2*(k+1)+1=2+(2*k+1) by omega,pow_add,map_mul,map_pow,mul_assoc]
    have y : reduceAt p b=0 := by
      apply reduced D
      rw [← map_pow,← hb,z,sq,mul_assoc,map_mul,scalar_clear,mul_zero]
    obtain ⟨f,hf⟩ := extract y
    have g : t*c=f^2 := by
      apply cancel_emb ((p:ℤ)^2) (by positivity)
      rw [map_pow,mul_left_comm,← z,hb,hf,mul_pow]
    have u₁ := ih ⟨f,g⟩ (content_factor.mpr ⟨r,by rw [Nat.cast_pow]⟩)
    obtain ⟨u,e⟩ := content_factor.mp u₁
    apply content_factor.mpr
    refine ⟨u,?_⟩
    rw [z,e,Nat.cast_pow,Nat.cast_pow,show 2*(k+1)+2=2+(2*k+2) by omega,
      pow_add (p:ℤ) 2 (2*k+2),map_mul,map_pow _ _ 2, mul_assoc]

def bad (g : ℕ) := 386519360350490320552*g

theorem ordinary {g p : ℕ} (np : ¬p ∣ bad g) : Disc p ∧ ¬p ∣ g := by
  refine ⟨?_,fun k ↦ np (dvd_mul_of_dvd_right k _)⟩
  unfold Disc
  rw [← Nat.cast_ofNat (R:=ZMod p),ne_eq,ZMod.natCast_eq_zero_iff]
  exact fun v ↦ np (dvd_mul_of_dvd_left v _)

def ContentOk (g : ℕ) (a : Elm ℤ) :=
  clean (bad g) (content a) && clean (bad g) (content (adj a))

theorem legitimate (h : Linked P a) : ContentOk P.g a=true := by
  have tool {t : Elm ℤ} {p : ℕ} [Fact p.Prime] (D : Disc p)
      (z : ((Nm t:ℤ):ZMod p) ≠ 0) (w : ∃ b, t*a=b^2) (k : ℕ) :
      (p^(2*k+1) ∣ content a → p^(2*k+2) ∣ content a) ∧
      (p^(2*k+1) ∣ content (adj a) → p^(2*k+2) ∣ content (adj a)) := by
    refine ⟨valuation D (mul_adj t) z w k,?_⟩
    obtain ⟨b,hb⟩ := w
    apply valuation D ((mul_comm (adj t) t).trans (mul_adj t)) z _ k
    exact ⟨adj b,by rw [← adj_mul,hb,sq,adj_mul,sq]⟩
  rw [ContentOk,Bool.and_eq_true]
  constructor <;> apply clean_of <;> intro p k hp x <;>
    obtain ⟨D,g⟩ := ordinary x <;> let _ : Fact p.Prime := ⟨hp⟩
  · rcases P.nonsingular D g with v|v
    · exact (tool D v h.fst k).1
    exact (tool D v h.thr k).1
  rcases P.nonsingular D g with v|v
  · exact (tool D v h.fst k).2
  exact (tool D v h.thr k).2

end A366724.Peak
#print axioms A366724.Peak.legitimate
