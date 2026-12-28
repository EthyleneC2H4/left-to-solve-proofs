import LensOrbit
namespace A366724.Vale.Orbit
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section

theorem form_neg (P : W.Point) : form (-P)=form P := by
  cases P with
  | zero => rfl
  | some x y h => rw [Point.neg_some];rfl

theorem repeated (P : W.Point) : Law (form P) (form P) (form (P+P)) (form 0) := by
  cases P with
  | zero =>
    change Law (⟨1,0⟩:Pair ℚ) ⟨1,0⟩ ⟨1,0⟩ ⟨1,0⟩
    norm_num [Law,bot,mid,top]
  | some x y f =>
    have p := (MW.on_iff _ _).mp f.1
    have n : y ≠ W.negY x y := by rw [MW.neg];exact different p
    have k := dup_val (MW.twice p)
    rw [pt,Point.add_self_of_Y_ne n,coord] at k
    rw [Point.add_self_of_Y_ne n]
    simp only [form,Law,bot,top,mid]
    unfold cubic G at k
    refine ⟨by ring,by ring,?_⟩
    linear_combination -k

theorem distinct {x y z t : ℚ} (p : y^2=cubic x) (q : t^2=cubic z) (w : x ≠ z) :
    Law (form (pt p)) (form (pt q)) (form (pt p+pt q)) (form (pt p-pt q)) := by
  have r (t : ℚ) (c : t^2=cubic z) :
      form (pt p+pt c)=⟨Chord.step x y z t,1⟩ := by
    rw [pt,pt,Point.add_of_X_ne w,form,MW.add_x,slope_of_X_ne w];rfl
  rw [sub_eq_add_neg,negate q,r,r]
  obtain ⟨u,v⟩ := Chord.double_sign p q w
  have s : Chord.pair x z*(Chord.step x y z t+Chord.step x y z (-t))=
      2*Chord.trace x z*(Chord.step x y z t*Chord.step x y z (-t)) := by
    rw [← u,← v];ring
  simp only [pt,form,Law,bot,mid,top,mul_one,one_mul,one_pow]
  exact ⟨by rwa [← mul_assoc],v,s⟩

theorem rational (P Q : W.Point) :
    Law (form P) (form Q) (form (P+Q)) (form (P-Q)) := by
  by_cases a : P=0
  · rw [a,zero_add,zero_sub,form_neg,show form 0=⟨1,0⟩ from rfl]
    simp only [Law,bot,mid,top];exact ⟨by ring,by ring,by ring⟩
  by_cases b : Q=0
  · rw [b,add_zero,sub_zero,show form 0=⟨1,0⟩ from rfl]
    simp only [Law,bot,mid,top];exact ⟨by ring,by ring,by ring⟩
  by_cases e : coord P=coord Q
  · rcases same e with rfl|s
    · rw [sub_self];exact repeated _
    rw [s,neg_add_cancel,sub_eq_add_neg,← neg_add,form_neg,form_neg]
    exact (repeated Q).reverse
  obtain ⟨U,t⟩ := (standard P).resolve_left a
  obtain ⟨V,s⟩ := (standard Q).resolve_left b
  obtain ⟨x,p,rfl⟩ := affine t
  obtain ⟨y,q,rfl⟩ := affine s
  exact distinct p q e

theorem universal (P Q : W.Point) :
    Law (raw P) (raw Q) (raw (P+Q)) (raw (P-Q)) := by
  obtain ⟨a,u⟩ := casts P
  obtain ⟨b,v⟩ := casts Q
  obtain ⟨c,w⟩ := casts (P+Q)
  obtain ⟨d,s⟩ := casts (P-Q)
  have k := (rational P Q).scale a b c d
  rw [← u,← v,← w,← s] at k
  simp only [Law,bot,top,mid,Pair.map,Int.coe_castRingHom] at k ⊢
  exact_mod_cast k

end
end A366724.Vale.Orbit
#print axioms A366724.Vale.Orbit.universal
