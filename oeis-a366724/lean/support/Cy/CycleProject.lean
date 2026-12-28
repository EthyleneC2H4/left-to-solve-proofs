import CycleCell
namespace A366724.Bay.Cycle

variable {v : Goal} {n : ℕ} {r t : Rule}

def projects (r t : Rule) := decide (r.mesh.Live ∧ r.mesh.Sub t.mesh) &&
  full r.mesh (fun i j ↦ !r.ok i j || t.ok i j)

theorem Fits.project (f : Fits v n r) (u : projects r t=true) : Fits v n t := by
  intro x m i j e s w h
  obtain ⟨⟨live,sub⟩,z⟩ := (show (r.mesh.Live ∧ r.mesh.Sub t.mesh) ∧
      full r.mesh (fun i j ↦ !r.ok i j || t.ok i j)=true by
    simpa only [projects,Bool.and_eq_true,decide_eq_true_eq] using u)
  obtain ⟨a,b,c,d⟩ := Mesh.inside live i j
  have g := full_spec z a b c d
  have y := (Mesh.self live).at_place i j 0 0
  have p := sub.at_place i j 0 0
  simp only [add_zero] at y p
  simp only [Rule.ok,y,p] at g
  have q := f x m i j e s w h
  unfold Rule.ok at q
  rwa [q,Bool.not_true,Bool.false_or] at g

abbrev Family := List Rule
def Complete (v : Goal) (n : ℕ) (l : Family) := ∀ t ∈ l, Fits v n t

theorem nil (v : Goal) (n : ℕ) : Complete v n [] := by simp [Complete]
theorem add {l : Family} (h : Fits v n r) (z : Complete v n l) : Complete v n (r::l) := by
  intro x e
  rcases List.mem_cons.mp e with e|e
  · exact e.symm ▸ h
  exact z x e

def basis (d : ℤ) : Mesh := ⟨d,d,0⟩
def periodic (l : Family) (d : ℤ) := l.all (fun h ↦ decide ((basis d).Sub h.mesh))

variable {d i j : ℤ} {l : Family}

theorem localize (p : periodic l d=true) (h : Complete v n l)
    {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m) (w : Orbit.point e s=MW.word i j)
    (q : v.Fits n x m) : l.all (fun t ↦ t.ok (i%d) (j%d))=true := by
  apply List.all_eq_true.mpr
  intro t k
  have u := of_decide_eq_true (List.all_eq_true.mp p t k)
  have f := u.at_place i j 0 0
  simp only [basis,Mesh.x,Mesh.y,zero_mul,add_zero] at f
  rw [Rule.ok,f]
  exact h t k x m i j e s w q

end A366724.Bay.Cycle
#print axioms A366724.Bay.Cycle.localize
