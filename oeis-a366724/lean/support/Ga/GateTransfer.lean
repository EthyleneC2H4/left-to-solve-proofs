import GateConclusion
import ArkEntry

/-! Transfer the power exclusions to every ordinary three-term progression. -/
namespace A366724.Bay
open Contact Secant
open Check (Split Range)

variable {a m d p q i j n : ℕ}

theorem gap_value (a m : ℕ) :
    J (2*a+1-(m:ℤ)) m=2*jval a m m := by
  unfold J jval Secant.J Moving.A Moving.B
  ring

theorem j_pos (e : Hit a m m) : 0 < jval a m m := by
  have x : 1 ≤ a := e.ha
  have y : 0 < m := e.hl
  have e1 : 1 ≤ (a:ℤ) := by omega
  have e2 : 1 ≤ (m:ℤ) := by omega
  obtain ⟨l,u,f⟩ := exists_nonneg_add_of_le e1
  obtain ⟨k,v,g⟩ := exists_nonneg_add_of_le e2
  unfold jval Secant.J Moving.A Moving.B
  rw [← f,← g]
  ring_nf
  positivity

theorem actual_plane (e : Hit a m m) : plane (2*a+1-(m:ℤ)) m=0 := by
  have f := Ray.face2 a m
  have r := e.eq
  rw [show m+m=2*m by omega] at r
  rw [r,sub_self,mul_zero] at f
  have t := e.hl
  exact (mul_eq_zero.mp f.symm).resolve_left (by omega)

theorem available (h : Reviewed) (e : Hit a m m) :
    ∃ i, Admitted (2*a+1-(m:ℤ)) m i := by
  have y := Filters.beyond e
  have u : 0 < den (2*a+1-(m:ℤ)) m := by unfold den;omega
  exact admitted h (actual_plane e) u.ne'

theorem distribution (h : Reviewed) (k : Range 2 49999)
    (e : Hit a m d) (t : Pair.Distribution a m d p q) (hp : p.Prime) (hq : q.Prime) :
    50000 < p ∧ 50000 < q := by
  have f := t.ratio.resolve_right (Ray.no_three e (Ark.obstruction Ark.check_all))
  subst d
  obtain ⟨r,u,v,c,up,vp,s,_,j0,large,_,kind⟩ := t.kind
  have y := Filters.beyond e
  have gs : 50000 < q^v := by omega
  obtain ⟨i,b⟩ := available h e
  have x : (r:ℤ)^2*jval a m m=4*(q:ℤ)^v := by
    have z := congrArg (fun a : ℕ ↦ (a:ℤ)) j0
    simp only [Nat.cast_mul,Nat.cast_pow,Int.natCast_natAbs,abs_of_pos (j_pos e),Nat.cast_ofNat] at z
    exact z
  have a1 : J (2*a+1-(m:ℤ)) m=↑(q^v*(if r=1 then 8 else 2):ℕ) := by
    rw [gap_value]
    rcases c with c|c <;> simp [c] at x ⊢ <;> linarith only [x]
  let ss : Split := ⟨2*a+1-(m:ℤ),m,i,r,p,q,u,v,b,by omega,c,hp,hq,t.odd,
    up,vp,by exact_mod_cast s,a1,gs,fun j ↦ (kind j).1⟩
  exact ss.both h k

theorem pair_beyond (h : Reviewed) (k : Range 2 49999)
    (e : Hit a m d) (hp : p.Prime) (hq : q.Prime) (w : total a m d ∣ p^i*q^j) :
    d=m ∧ 50000 < p ∧ 50000 < q := by
  refine ⟨(Dec26.only_two Ark.check_all e).2 _ _ _ _ hp hq w,?_⟩
  rcases Pair.detailed e hp hq w with t|t
  · exact distribution h k e t hp hq
  exact (distribution h k e t hq hp).symm

end A366724.Bay
#print axioms A366724.Bay.pair_beyond
