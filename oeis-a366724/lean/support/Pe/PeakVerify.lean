import PeakGrid
namespace A366724.Peak

def genuine (g : ℕ) (k : ℤ) (i : Ark.Mod) : Bool :=
  decide (1 < i.p) && decide (g*i.u%i.p=1) && decide (i.b=page i.p g (Ark.reduce i.p k))

def Valid (g : ℕ) (k : ℤ) (S : List Ark.Mod) : Prop :=
  ∃ ps, Ark.valid g ps = true ∧ S=parameters g k ps

variable {g h l n r : ℕ} {k b : ℤ} {S : List Ark.Mod} {w : Ark.Hits}

theorem convert (t : S.all (genuine g k)=true) : Valid g k S := by
  induction S with
  | nil => exact ⟨[],rfl,rfl⟩
  | cons a s ih =>
    obtain ⟨p,u,tbl⟩ := a
    rw [List.all_cons,Bool.and_eq_true] at t
    obtain ⟨ps,e,v⟩ := ih t.2
    have b := t.1
    simp only [genuine,Bool.and_eq_true,decide_eq_true_eq] at b
    refine ⟨(p,u)::ps,?_,?_⟩
    · simp only [Ark.valid,List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at e ⊢
      exact ⟨b.1,e⟩
    rw [v,b.2]
    rfl

theorem combine {f : Ark.Mod → Bool}
    (a : (S.take n).all f=true) (b : (S.drop n).all f=true) : S.all f=true := by
  have t : (S.take n++S.drop n).all f=true := by rw [List.all_append,a,b];rfl
  rwa [List.take_append_drop] at t

theorem apply_pane {X : Verdict} (gp : 0 < g) (ok : Valid g k S)
    (t : Ark.batch (row h g (g*k) w S) b n=true)
    (r : ∀ y ∈ w, X y.1 y.2.1 y.2.2) : Pane h g k b n X := by
  obtain ⟨ps,z,v⟩ := ok
  exact of_raw z gp v t r

end A366724.Peak
#print axioms A366724.Peak.convert
#print axioms A366724.Peak.apply_pane
