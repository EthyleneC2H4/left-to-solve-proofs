import OMAReductions.R_oeis_a366724_R2
/-! Six noncentral sites, with their common slope enclosed by integer bounds. -/
namespace A366724.Seven
structure Point where
  i : ℤ
  s : ℤ

def localLevel (i s : ℤ) := 1600*s-1800*i^2
def atSlope (s t i : ℤ) := localLevel i s - i*t

structure Bound where
  lo : ℤ
  hi : ℤ

def Bound.contains (b : Bound) (t : ℤ) := b.lo ≤ t ∧ t ≤ b.hi

def pinch (b : Bound) (d a : ℤ) : Bound :=
  ⟨max b.lo (-((1660-a)/d)),min b.hi ((1660+a)/d)⟩

def cut (b : Bound) (x y : Point) : Bound :=
  if x.i < y.i then pinch b (y.i-x.i) (localLevel y.i y.s-localLevel x.i x.s)
  else if y.i < x.i then pinch b (x.i-y.i) (localLevel x.i x.s-localLevel y.i y.s)
  else b

def tighten (b : Bound) (x : Point) : List Point → Bound
  | [] => b
  | p::ps => tighten (cut b x p) x ps

variable {d a t : ℤ} {b : Bound} {x y : Point}

theorem pinch_ok (hb : b.contains t) (dp : 0 < d)
    (f : |a-d*t| ≤ 1660) : (pinch b d a).contains t := by
  have h := abs_le.mp f
  unfold Bound.contains pinch
  simp only [max_le_iff,le_min_iff]
  have m : t ≤ (1660+a)/d := (Int.le_ediv_iff_mul_le dp).mpr (by linarith)
  have n : -t ≤ (1660-a)/d := (Int.le_ediv_iff_mul_le dp).mpr (by linarith)
  exact ⟨⟨hb.1,by omega⟩,hb.2,m⟩

theorem cut_ok (hb : b.contains t)
    (f : |atSlope x.s t x.i-atSlope y.s t y.i| ≤ 1660) : (cut b x y).contains t := by
  unfold cut
  have h := abs_le.mp f
  unfold atSlope at h
  split
  · apply pinch_ok hb (by omega); rw [abs_le]; constructor <;> linarith only [h.1,h.2]
  split
  · apply pinch_ok hb (by omega); rw [abs_le]; constructor <;> linarith only [h.1,h.2]
  exact hb

def valid (t low : ℤ) (p : Point) :=
  low ≤ atSlope p.s t p.i ∧ atSlope p.s t p.i ≤ low+1660

theorem tighten_ok {z : ℤ} {ps : List Point} (hb : b.contains t) (a : valid t z x)
    (h : ∀ p ∈ ps, valid t z p) : (tighten b x ps).contains t := by
  induction ps generalizing b with
  | nil => exact hb
  | cons y ys ih =>
    have u := h y (by simp)
    unfold valid at u a
    exact ih (cut_ok hb (by rw [abs_le];omega)) (fun p hp ↦ h p (List.mem_cons_of_mem _ hp))

def candidates : List ℤ := (List.range 20).map fun (i : ℕ) ↦ (i:ℤ)-2

def patterns (b : Bound) (ps : List Point) : List ℤ → List (List ℤ)
  | [] => [[]]
  | i::js => candidates.flatMap fun s ↦
    let x : Point := ⟨i,s⟩
    let r := tighten b x ps
    if r.lo ≤ r.hi then
      (patterns r (x::ps) js).map fun ss ↦ s::ss
    else []

theorem member {z : ℤ} {ps : List Point} {f : ℤ → ℤ} {js : List ℤ}
    (hb : b.contains t) (past : ∀ p ∈ ps, valid t z p)
    (rest : ∀ i ∈ js, -2 ≤ f i ∧ f i ≤ 17 ∧ valid t z ⟨i,f i⟩) :
    js.map f ∈ patterns b ps js := by
  induction js generalizing b ps with
  | nil => simp [patterns]
  | cons i js ih =>
    have q := rest i (by simp)
    let x : Point := ⟨i,f i⟩
    have h := tighten_ok (x:=x) hb q.2.2 past
    have e : f i ∈ candidates := by
      unfold candidates
      rw [List.mem_map]
      refine ⟨(f i+2).toNat,?_,?_⟩
      · exact List.mem_range.mpr (by omega : (f i+2).toNat < 20)
      · omega
    rw [patterns,List.mem_flatMap]
    refine ⟨f i,e,?_⟩
    dsimp only
    rw [if_pos (h.1.trans h.2)]
    have p : ∀ a ∈ x::ps, valid t z a := by
      intro a ha
      rcases List.mem_cons.mp ha with rfl|hp
      · exact q.2.2
      exact past a hp
    exact List.mem_map.mpr ⟨_,ih h p (fun j hj ↦ rest j (List.mem_cons_of_mem _ hj)),rfl⟩

def sites : List ℤ := [-1,1,-2,2,-3,3]
def cells := patterns ⟨-3450,250⟩ [⟨0,0⟩] sites

theorem all_cells {f : ℤ → ℤ} {z : ℤ} (ld : -3450 ≤ t) (ud : t ≤ 250)
    (start : z ≤ 0 ∧ 0 ≤ z+1660)
    (h : ∀ i, |i| ≤ 3 → -2 ≤ f i ∧ f i ≤ 17 ∧ valid t z ⟨i,f i⟩) :
    sites.map f ∈ cells := by
  refine member (t:=t) (z:=z) ⟨ld,ud⟩ ?_ ?_
  · intro p e
    simp only [List.mem_singleton] at e
    subst p
    simpa [valid,atSlope,localLevel] using start
  intro i hi
  exact h i (by simp [sites] at hi;rw [abs_le];omega)
end A366724.Seven
#print axioms A366724.Seven.all_cells
