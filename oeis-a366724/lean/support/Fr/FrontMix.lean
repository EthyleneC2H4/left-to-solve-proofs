import FrontDiscrete

/-! The top non-vanishing index on a hypothetical family. -/
namespace A366724.Horizon
open Filter Topology Polynomial
noncomputable section

variable {s : Family} {c : Chords} {m n : ℕ} {p q : Pair V} {l : Filter Item}

theorem read_scale (p : Pair V) (a : V) (v : Item) :
    read (p.scale a) v=atB a v*read p v := by
  simp only [read,atB,value,Pair.scale,map_mul]
  ring
theorem read_sub (p q : Pair V) (v : Item) :
    read (p.sub q) v=read p v-read q v := by
  simp only [read,value,Pair.sub,map_sub]
  ring
theorem read_add (p q : Pair V) (v : Item) :
    read (p.add q) v=read p v+read q v := by
  simp only [read,value,Pair.add,map_add]
  ring

theorem Mix.ratio (v : Mix s m p q) (a : Small l) (u : ∀ i < m, Simple c i (s i)) :
    ∃ t : ℚ, Tendsto (fun x ↦ (read q x-read p x)/ex x) l (𝓝 t) := by
  induction v with
  | adjust b =>
    refine ⟨b,tendsto_const_nhds.congr' (.of_forall (fun x ↦ ?_))⟩
    have y := exp x
    simp only [read,value,Pair.shift,map_add,map_mul,read_scalar,read_E]
    field_simp
    ring
  | combine w i h b ih =>
    obtain ⟨t,y⟩ := ih
    have k := y.add ((tendsto_const_nhds (x:=b)).mul ((u i h).ratio a))
    rw [mul_zero,add_zero] at k
    refine ⟨t,k.congr' (.of_forall (fun x ↦ ?_))⟩
    dsimp only
    rw [read_add,read_scale,atB,read_scalar]
    ring

def Stops (s : Family) (l : Filter Item) (i : ℕ) := ∀ᶠ v in l, read (s i) v=0

theorem terminal (h : Segment c s n) (a : Small l) (k : m+2 ≤ n)
    (b : Stops s l (m+1)) (d : Stops s l (m+2)) :
    ∃ t : ℚ, Tendsto (read (s m)) l (𝓝 t) := by
  have u := h.step (m+1) (by omega)
  obtain ⟨t,w⟩ := u.ratio a (c:=c) (fun i z ↦ h.good i (by omega))
  have y : c.mult (m+2) ≠ 0 := Chords.mult_ne (by omega)
  have j := w.div (tendsto_const_nhds (x:=c.mult (m+2))) y
  refine ⟨_,j.congr' ?_⟩
  filter_upwards [b,d] with x f g
  change (read (s (m+2)) x-read (initial c s (m+1)) x)/ex x/c.mult (m+2) = _
  rw [initial,advanced,diff,read_scale,read_sub,read_scale,read_scale]
  have z := exp x
  simp only [Nat.succ_ne_zero,if_false,Nat.add_sub_cancel,g,f,atB,read_scalar,read_E,read_D]
  field_simp
  ring

theorem freeze (h : Segment c s n) (a : Small l) (k : m+2 ≤ n)
    (v : ¬Stops s l m) (b : Stops s l (m+1)) (d : Stops s l (m+2)) :
    ∃ t : ℚ, t ≠ 0 ∧ Tendsto (growth (m+2)) l (𝓝 t) ∧ ∀ᶠ x in l, read (s m) x=t := by
  obtain ⟨t,w⟩ := terminal h a k b d
  have j := (Lattice.fixed _).stable w
  have z := w.sub ((h.good m (by omega)).error a)
  rw [sub_zero] at z
  exact ⟨t,fun e ↦ v (by rw [e] at j;exact j),by simpa only [sub_sub_cancel] using z,j⟩

end
end A366724.Horizon
#print axioms A366724.Horizon.freeze

