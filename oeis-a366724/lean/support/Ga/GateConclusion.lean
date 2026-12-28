import GateSmall
namespace A366724.Bay.Check
open A366724.Ark (reduce)

namespace Split
variable (w : Split)

def tag := if w.r=1 then w.i else w.i+3

theorem tag_cases :
    w.tag < 6 ∧ (w.tag=0 → w.r=1 ∧ w.i=0) ∧
      (4 ≤ w.tag → w.r=2) ∧ (w.tag=4 → w.r=2 ∧ w.i=1) ∧
    index w.tag=w.i ∧ index (w.tag+6)=w.i ∧
    side w.tag=1 ∧ side (w.tag+6)=0 ∧
    Check.scale w.tag=(if w.r=1 then 8 else 2) ∧ Check.scale (w.tag+6)=w.r := by
  have t := w.rule.small
  unfold tag index side Check.scale
  rcases w.scale with e|e
  · rcases (show w.i=0 ∨ w.i=1 ∨ w.i=2 ∨ w.i=3 by omega) with z|z|z|z <;> rw [e,z] <;> decide
  rcases w.label e with z|z <;> rw [e,z] <;> decide

theorem reduce_nat (p n : ℕ) : reduce p n=n%p := by
  rw [reduce,← Int.natCast_emod,Int.toNat_natCast]

theorem second_pass : Survive w.q w.tag w.s := by
  intro s h
  obtain ⟨_,_,_,_,i,_,d,_,f,_⟩ := w.tag_cases
  have v := (h.2.2.2 w.rule).1
  rw [w.eqJ,reduce_nat] at v
  rw [observed,d,i,f]
  exact v

theorem highQ (u : Range 2 49999) : 50000 < w.q := by
  by_contra! y
  obtain ⟨t,b,f,_⟩ := w.tag_cases
  have a : skip w.q w.tag=false := by
    rw [skip,decide_eq_false_iff_not]
    rintro (⟨x,z⟩|⟨l,_,k⟩|⟨v,_⟩)
    · exact w.impossible2 (b x).1 (b x).2 z
    · exact k (w.odd (f l))
    omega
  exact u _ w.hq.two_le (by omega) w.hq _ (by omega) a w.s w.sp
    ⟨by rintro ⟨_,k⟩;omega,by rintro ⟨_,k⟩;omega⟩ w.second_pass

theorem first_pass (q : 50000 < w.q) : Survive w.p (w.tag+6) w.k := by
  intro s h
  obtain ⟨_,_,_,_,_,j,_,d,_,r⟩ := w.tag_cases
  have e := h.2.1
  have v := (h.2.2.2 w.rule).2 (w.qside s.p h.2.2.1 h.1 (by omega))
  rw [w.eqM,reduce_nat] at v
  rw [observed,j,d,r]
  exact v

theorem both (h : Reviewed) (u : Range 2 49999) :
    50000 < w.p ∧ 50000 < w.q := by
  have q := w.highQ u
  obtain ⟨t,b,_,f,_⟩ := w.tag_cases
  refine ⟨?_,q⟩
  by_contra! y
  have k := w.ne
  have a : skip w.p (w.tag+6)=false := by rw [skip,decide_eq_false_iff_not];omega
  apply u _ w.hp.two_le (by omega) w.hp _ (by omega) a w.k w.kp _ (w.first_pass q)
  constructor
  · rintro ⟨p,s⟩
    obtain ⟨l,i⟩ := b (by omega)
    exact w.when_three l i p q
  rintro ⟨p,s⟩
  exact w.when_five h (f (by omega)).1 p q

end Split
end A366724.Bay.Check
#print axioms A366724.Bay.Check.Split.both
