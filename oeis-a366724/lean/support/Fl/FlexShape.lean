import NineBan
namespace A366724.Flex
open Nine

structure Part where
  lo : ℤ
  hi : ℤ
  bot : ℤ
  top : ℤ

def Valid (q : Part) : Prop :=
  66 ≤ q.lo ∧ q.lo < q.hi ∧ q.hi ≤ 75 ∧ 0 ≤ q.bot ∧ 0 ≤ q.top ∧
  q.bot*(q.lo*(100-q.lo)) ≤ 25000000 ∧ 25000000 ≤ q.top*(q.hi*(100-q.hi))

def high (q : Part) (x : ℤ) := max (q.bot*x) (q.top*x)
def reach (q : Part) (x y u v a : ℤ) :=
  10000*(y-v)-(x-u)*a ≤ high q (x^2-u^2)+11500

variable (q : Part)

def pinch (b : Bound) (i v j u : ℤ) := meet b (i-j)
  (10000*(v-u)-high q (i^2-j^2)-11500) (10000*(v-u)+high q (j^2-i^2)+11500)

def cut (b : Bound) (i v j u : ℤ) : Bound :=
  if j < i then pinch q b i v j u else if i < j then pinch q b j u i v else b

variable {k d r b a i y j u : ℤ} {v : Bound} {s t : ℤ → ℤ}

theorem cut_ok (h : within v a) (x : reach q i y j u a) (z : reach q j u i y a) :
    within (cut q v i y j u) a := by
  unfold reach at x z
  unfold cut
  split
  · apply meet_ok h (by omega) <;> linarith only [x,z]
  split
  · apply meet_ok h (by omega) <;> linarith only [x,z]
  exact h

def tighten (v : Bound) (i y : ℤ) : List (ℤ × ℤ) → Bound
  | [] => v
  | (j,u)::ps => tighten (cut q v i y j u) i y ps

def candidates (v : Bound) (i : ℤ) :=
  let l := (-((high q (-(i^2))+11500-min (v.lo*i) (v.hi*i))/10000))
  let h := ((high q (i^2)+11500+max (v.lo*i) (v.hi*i))/10000)
  (List.range (h-l+1).toNat).map (fun n : ℕ ↦ l+(n:ℤ))

theorem accept (h : within v a)
    (p : reach q i y 0 0 a) (w : reach q 0 0 i y a) :
    y ∈ candidates q v i := by
  have u : min (v.lo*i) (v.hi*i) ≤ a*i ∧ a*i ≤ max (v.lo*i) (v.hi*i) := by
    rcases le_total 0 i with q|q
    · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_right h.1 q),
        (mul_le_mul_of_nonneg_right h.2 q).trans (le_max_right _ _)⟩
    · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_right h.2 q),
        (mul_le_mul_of_nonpos_right h.1 q).trans (le_max_left _ _)⟩
  unfold reach at p w
  simp only [zero_pow (by decide : 2 ≠ 0),zero_sub,sub_zero] at p w
  let L := (-((high q (-(i^2))+11500-min (v.lo*i) (v.hi*i))/10000))
  have low : L ≤ y := by
    have b : -y ≤ (high q (-(i^2))+11500-min (v.lo*i) (v.hi*i))/10000 :=
      (Int.le_ediv_iff_mul_le (by decide)).mpr (by linarith only [u.1,w])
    omega
  have high1 : y ≤ ((high q (i^2)+11500+max (v.lo*i) (v.hi*i))/10000) :=
    ((Int.le_ediv_iff_mul_le (by decide)).mpr (by linarith only [p,u.2]))
  unfold candidates
  dsimp only
  rw [List.mem_map]
  refine ⟨(y-L).toNat,List.mem_range.mpr ?_,?_⟩ <;> unfold L at * <;> omega

def cells (b : Bound) (ps : List (ℤ × ℤ)) : List ℤ → List (List ℤ)
  | [] => [[]]
  | i::js => (candidates q b i).flatMap fun y ↦
    let r  := tighten q b i y ps
    if r.lo ≤ r.hi then
      (cells r ((i,y)::ps) js).map fun ss ↦ y::ss
    else []

def table := cells q ⟨-15000,13000⟩ [(0,0)] sites

theorem member (l : -15000 ≤ a) (g : a ≤ 13000) (s0 : s 0=0)
    (gy : ∀ i j : ℤ, |i| ≤ 4 → |j| ≤ 4 → reach q i (s i) j (s j) a) :
    sites.map s ∈ table q := by
  have track (i : ℤ) (pi : |i| ≤ 4) (ps : List (ℤ × ℤ))
      (hr : ∀ z ∈ ps, |z.1| ≤ 4 ∧ s z.1=z.2) (v : Bound) (hv : within v a) :
      within (tighten q v i (s i) ps) a := by
    induction ps generalizing v with
    | nil => exact hv
    | cons z ps ih =>
      rcases z with ⟨j,x⟩
      obtain ⟨w,eq⟩ := hr (j,x) (by simp)
      change s j=x at eq
      subst x
      exact ih (fun z hz ↦ hr z (List.mem_cons_of_mem _ hz)) _
        (cut_ok q hv (gy i j pi w) (gy j i w pi))
  have complete (js : List ℤ) (hj : ∀ i ∈ js, |i| ≤ 4)
      (ps : List (ℤ × ℤ)) (hr : ∀ z ∈ ps, |z.1| ≤ 4 ∧ s z.1=z.2)
      (v : Bound) (hv : within v a) : js.map s ∈ cells q v ps js := by
    induction js generalizing ps v with
    | nil => simp [cells]
    | cons i js ih =>
      have pi := hj i (by simp)
      have p := gy i 0 pi (by decide)
      have u := gy 0 i (by decide) pi
      rw [s0] at p u
      have ok := track i pi ps hr v hv
      rw [cells,List.mem_flatMap]
      refine ⟨_,accept q hv p u,?_⟩
      dsimp only
      rw [if_pos (ok.1.trans ok.2)]
      refine List.mem_map.mpr ⟨_,ih (fun j h ↦ hj j (List.mem_cons_of_mem _ h))
        ((i,s i)::ps) ?_ _ ok,rfl⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl|tail
      · exact ⟨pi,rfl⟩
      exact hr z tail
  apply complete sites _ [(0,0)] _ _ ⟨l,g⟩
  · intro i z
    simp [sites] at z
    rw [abs_le]
    omega
  · intro z hz
    simp only [List.mem_singleton] at hz
    subst z
    exact ⟨by decide,s0⟩

end A366724.Flex
#print axioms A366724.Flex.member
