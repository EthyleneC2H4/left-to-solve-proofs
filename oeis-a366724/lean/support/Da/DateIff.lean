import DateTest
namespace A366724.Dates
open Local
variable {v x y m t n T : ℕ}

theorem line_forward (a : ∀ i < v+2, i*m ≤ t ∧ pos v (t-i*m)) :
    line v (t-(v+1)*m) m := by
  intro i hi
  have b := (a (v+1) (by omega)).1
  have f := (a (v+1-i) (by omega)).2
  have u := Nat.mul_le_mul_right m hi
  rwa [Nat.sub_mul,show t-((v+1)*m-i*m)=t-(v+1)*m+i*m by omega] at f

theorem local_hit (hv : 1 ≤ v) (hm : 1 ≤ m)
    (p : ∀ i < v+2, i*m ≤ t ∧ pos v (t-i*m)) :
    ∃ T, T+v=t+1 ∧ clean T m=false := by
  let x := t-(v+1)*m
  have e : x+(v+1)*m=t := Nat.sub_add_cancel (p (v+1) (by omega)).1
  have w : line v x m := line_forward p
  have z := permitted w hv
  let T := t+1-v
  have u : T+v=t+1 := by unfold T;omega
  have cut : 733721314812 ≤ T ∧ v ≤ (phase T).log2+1 := by
    rcases eq_or_lt_of_le hv with h|h
    · subst v
      have f : start 2048 ≤ t := le_of_not_gt (fun b ↦ Fence.no_one b hm p)
      have a := start_agree (by decide : 2 ≤ 2048)
      rw [show Quartic.P 2048=17609311555512 by decide +kernel] at a
      omega
    obtain ⟨y,q,d,g⟩ := extract_path h p
    exact label_bound h hm g (by omega)
  refine ⟨T,u,test_iff.mpr ⟨cut.1,v,hv,cut.2,?_⟩⟩
  rw [reject,Bool.and_eq_true,decide_eq_true_eq,Pin.all_good]
  refine ⟨⟨hm,by omega⟩,?_⟩
  intro i hi
  exact forward hv hm w (by omega : (T-(v+1)*m)+v=x+1) i (by omega)

theorem result : (type_of% @OMA.S_oeis_a366724.main) ↔ ∀ T m, clean T m=true := by
  rw [Orbit.exact_growth]
  constructor
  · intro g T m
    by_contra h
    have z : clean T m=false := by simpa using h
    obtain ⟨_,v,hv,_,f⟩ := test_iff.mp z
    obtain ⟨x,_,hm,w⟩ := contradict hv f
    exact line_impossible g hv hm w
  intro h
  by_contra bad
  obtain ⟨t,w,f⟩ := Orbit.earliest_skip bad
  obtain ⟨v,m,⟨_,hv,hm,p,_⟩,_⟩ := failure_witness w f
  obtain ⟨T,_,no⟩ := local_hit hv hm p
  rw [h] at no
  contradiction

theorem disproof (h : clean T m=false) : ¬ (type_of% @OMA.S_oeis_a366724.main) := by
  intro a
  rw [result.mp a] at h
  contradiction

end A366724.Dates
#check @A366724.Dates.result
#check @A366724.Dates.disproof
#print axioms A366724.Dates.local_hit
#print axioms A366724.Dates.result
#print axioms A366724.Dates.disproof
