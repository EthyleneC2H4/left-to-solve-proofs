import NineStrip
namespace A366724.Nine
structure Bound where
  lo : ℤ
  hi : ℤ

def within (b : Bound) (t : ℤ) := b.lo ≤ t ∧ t ≤ b.hi

def meet (b : Bound) (d l u : ℤ) : Bound :=
  ⟨max b.lo (-((-l)/d)),min b.hi (u/d)⟩

theorem meet_ok {b : Bound} {t l u d : ℤ} (h : within b t) (p : 0 < d)
    (lo : l ≤ d*t) (hi : d*t ≤ u) : within (meet b d l u) t := by
  have x : -t ≤ -l/d := (Int.le_ediv_iff_mul_le p).mpr (by linarith only [lo])
  have y : t ≤ u/d := (Int.le_ediv_iff_mul_le p).mpr (by linarith only [hi])
  exact ⟨max_le h.1 (by omega),le_min h.2 y⟩

def pinch (b : Bound) (i v j u : ℤ) := meet b (i-j)
  (10000*(v-u)-high (i^2-j^2)-10060) (10000*(v-u)+high (j^2-i^2)+10060)

def cut (b : Bound) (i v j u : ℤ) : Bound :=
  if j < i then pinch b i v j u else if i < j then pinch b j u i v else b

variable {k d r b a i y j u : ℤ} {v : Bound} {s t : ℤ → ℤ}

theorem cut_ok (h : within v a) (x : reach i y j u a) (z : reach j u i y a) :
    within (cut v i y j u) a := by
  unfold reach at x z
  unfold cut
  split
  · apply meet_ok h (by omega) <;> linarith only [x,z]
  split
  · apply meet_ok h (by omega) <;> linarith only [x,z]
  exact h

def tighten (v : Bound) (i y : ℤ) : List (ℤ × ℤ) → Bound
  | [] => v
  | (j,u)::ps => tighten (cut v i y j u) i y ps

def candidates (v : Bound) (i : ℤ) :=
  let l := max (-2) (-((high (-(i^2))+10060-min (v.lo*i) (v.hi*i))/10000))
  let h := min 27 ((high (i^2)+10060+max (v.lo*i) (v.hi*i))/10000)
  (List.range (h-l+1).toNat).map (fun n : ℕ ↦ l+(n:ℤ))

theorem accept (h : within v a) (ip : |i| ≤ 4)
    (l : -22000 ≤ a) (g : a ≤ 2300)
    (p : reach i y 0 0 a) (w : reach 0 0 i y a) :
    y ∈ candidates v i := by
  have z := limits ip l g p w
  have u : min (v.lo*i) (v.hi*i) ≤ a*i ∧ a*i ≤ max (v.lo*i) (v.hi*i) := by
    rcases le_total 0 i with q|q
    · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_right h.1 q),
        (mul_le_mul_of_nonneg_right h.2 q).trans (le_max_right _ _)⟩
    · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_right h.2 q),
        (mul_le_mul_of_nonpos_right h.1 q).trans (le_max_left _ _)⟩
  unfold reach at p w
  simp only [zero_pow (by decide : 2 ≠ 0),zero_sub,sub_zero] at p w
  let L := max (-2) (-((high (-(i^2))+10060-min (v.lo*i) (v.hi*i))/10000))
  have low : L ≤ y := by
    have b : -y ≤ (high (-(i^2))+10060-min (v.lo*i) (v.hi*i))/10000 :=
      (Int.le_ediv_iff_mul_le (by decide)).mpr (by linarith only [u.1,w])
    exact max_le z.1 (by omega)
  have high1 : y ≤ min 27 ((high (i^2)+10060+max (v.lo*i) (v.hi*i))/10000) :=
    le_min z.2 ((Int.le_ediv_iff_mul_le (by decide)).mpr (by linarith only [p,u.2]))
  unfold candidates
  dsimp only
  rw [List.mem_map]
  refine ⟨(y-L).toNat,List.mem_range.mpr ?_,?_⟩ <;> unfold L at * <;> omega

def cells (b : Bound) (ps : List (ℤ × ℤ)) : List ℤ → List (List ℤ)
  | [] => [[]]
  | i::js => (candidates b i).flatMap fun y ↦
    let r := tighten b i y ps
    if r.lo ≤ r.hi then
      (cells r ((i,y)::ps) js).map fun ss ↦ y::ss
    else []

def sites : List ℤ := [-1,1,-2,2,-3,3,-4,4]
def table := cells ⟨-22000,2300⟩ [(0,0)] sites

namespace Match
variable (q : Match k b d r s t)
include q

theorem member (l : -22000 ≤ a) (g : a ≤ 2300)
    (al : 0 ≤ 10000*vel b d - width k d*a)
    (ah : 10000*vel b d - width k d*a < width k d) :
    sites.map s ∈ table := by
  have gy (i j : ℤ) (p : |i| ≤ 4) (u : |j| ≤ 4) : reach i (s i) j (s j) a :=
    q.strip p u al ah
  have track (i : ℤ) (pi : |i| ≤ 4) (ps : List (ℤ × ℤ))
      (hr : ∀ z ∈ ps, |z.1| ≤ 4 ∧ s z.1=z.2) (v : Bound) (hv : within v a) :
      within (tighten v i (s i) ps) a := by
    induction ps generalizing v with
    | nil => exact hv
    | cons z ps ih =>
      rcases z with ⟨j,x⟩
      obtain ⟨w,eq⟩ := hr (j,x) (by simp)
      change s j=x at eq
      subst x
      exact ih (fun z hz ↦ hr z (List.mem_cons_of_mem _ hz)) _
        (cut_ok hv (gy i j pi w) (gy j i w pi))
  have complete (js : List ℤ) (hj : ∀ i ∈ js, |i| ≤ 4)
      (ps : List (ℤ × ℤ)) (hr : ∀ z ∈ ps, |z.1| ≤ 4 ∧ s z.1=z.2)
      (v : Bound) (hv : within v a) : js.map s ∈ cells v ps js := by
    induction js generalizing ps v with
    | nil => simp [cells]
    | cons i js ih =>
      have pi := hj i (by simp)
      have p := gy i 0 pi (by decide)
      have u := gy 0 i (by decide) pi
      rw [q.zero] at p u
      have ok := track i pi ps hr v hv
      rw [cells,List.mem_flatMap]
      refine ⟨_,accept hv pi l g p u,?_⟩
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
    exact ⟨by decide,q.zero⟩

theorem patterns : sites.map s ∈ table := by
  obtain ⟨_,a,b,l,u⟩ := speed q.pk q.dc q.bp
  exact q.member a b l u
end Match
end A366724.Nine
#print axioms A366724.Nine.Match.patterns
