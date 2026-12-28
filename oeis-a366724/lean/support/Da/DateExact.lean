import DateIff

namespace A366724.Dates
open Local
variable {v x y m t n T : ℕ}
theorem where_mark (high : 70 ≤ y) (h : mark v y=true)
    (e : y+v=x+1) : Cross.located v x (phase y) := by
  simp only [mark,if_neg (by omega : ¬ y < 70),decide_eq_true_eq,rank,
    if_neg (by omega : ¬ y ≤ 1),if_neg (by omega : ¬(y=4 ∨ y=5 ∨ y=12))] at h
  obtain ⟨l,_,_,a,b⟩ := h
  unfold ordinary at a b
  dsimp only at a b
  split at a
  · rename_i q
    rw [if_pos q] at b
    obtain ⟨hk,hj,hr,h⟩ := q
    exact rebuild hk hj b (by omega) hr h e
  omega


theorem end_hit (l : 733721314812 ≤ T) (no : reject T m v=true)
    (e : T+v=t+1) : start (phase T) ≤ t ∧ t < start (phase T+1) := by
  simp only [reject,Bool.and_eq_true,decide_eq_true_eq,Pin.all_good] at no
  have h := no.2 (v+1) (by omega)
  rw [Nat.sub_add_cancel no.1.2] at h
  exact (as_pos (where_mark (by omega) h e)).2.2

theorem prior (h : clean T m=false) (tn : phase T < n) : ¬ safe (start n) := by
  obtain ⟨l,v,hv,_,hit⟩ := test_iff.mp h
  obtain ⟨x,e,hm,line⟩ := contradict hv hit
  have last := (end_hit l hit e.symm).2.trans_le (start_mono tn)
  intro g
  apply g v hv
  refine ⟨x+(v+1)*m,m,hm,last,?_⟩
  intro i hi
  have t := Nat.mul_le_mul_right m (show i ≤ v+1 by omega)
  have y := line (v+1-i) (by omega)
  rw [Nat.sub_mul,← Nat.add_sub_assoc t] at y
  exact ⟨by omega,y⟩

theorem test_safe :
    safe (start n) ↔ ∀ T m, phase T < n → clean T m=true := by
  constructor
  · intro h T m a
    by_contra z
    have t : clean T m=false := by simpa using z
    exact prior t a h
  intro h v hv
  rintro ⟨t,m,hm,top,e⟩
  obtain ⟨Y,ye,fail⟩ := local_hit hv hm e
  obtain ⟨l,v',hv',_,f⟩ := test_iff.mp fail
  have g : 70 ≤ Y := by omega
  have k0 : start (phase Y) < Y := by
    simp only [reject,Bool.and_eq_true,decide_eq_true_eq,Pin.all_good] at f
    have b := f.2 (v'+1) (by omega)
    rw [Nat.sub_add_cancel f.1.2] at b
    obtain ⟨o,q,r,slot⟩ := where_mark g b (show Y+v'=Y+v'-1+1 by omega)
    rw [mark,if_neg (by omega),decide_eq_true_eq] at b
    have z := (Cross.shifted (by omega : v' < phase Y) slot).2.2
    rw [start_agree q] at r
    omega
  have last : phase Y < n := by
    by_contra! rev
    have w := start_mono rev
    omega
  rw [h Y m last] at fail
  contradiction

theorem each (hn : 2 ≤ n) :
    (∀ j, 1 < j → j ≤ n → formula j) ↔
      ∀ T m, phase T < n → clean T m=true :=
  (Orbit.each_prefix hn).2.symm.trans
    ((Orbit.each_prefix hn).1.symm.trans ((passes_iff hn).trans test_safe))

theorem earlier (bad : clean T m=false) :
    ∃ k, 2048 ≤ k ∧ k ≤ phase T ∧
      (∀ j, 1 < j → j ≤ k → formula j) ∧ Orbit.Early k := by
  obtain ⟨k,b,l,h⟩ := Orbit.first_bad (prior bad (Nat.lt_succ_self _))
  exact ⟨k,b,by omega,h⟩

end A366724.Dates
#check @A366724.Dates.each
#check @A366724.Dates.earlier
#print axioms A366724.Dates.test_safe
#print axioms A366724.Dates.each
#print axioms A366724.Dates.earlier
