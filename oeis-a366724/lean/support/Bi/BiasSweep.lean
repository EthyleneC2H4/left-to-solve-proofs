import BiasCases
namespace A366724.Bias
open Chord
def options : List ℤ := (List.range 39).map fun n : ℕ ↦ (n:ℤ)-6

def explore (q : Sector) : State → List ℤ → List State
  | x,[] => [x]
  | x,i::js => options.flatMap fun s ↦
    let v := tighten q i s x.1 x.2
    if retain v then explore q (v,(i,s)::x.2) js else []

def seeds (g : Bool) (q : Sector) := explore q (initial g q,[(0,0)]) [-1,1]
def endings (q : Sector) (x : State) := (explore q x [-2,2,-3,3]).map Prod.snd

variable {g : Bool} {q : Sector} {k d A B X Y : ℤ} {t z : Func}
def Live (k d A B X Y : ℤ) (t z : Func) (x : State) : Prop :=
  allows x.1 (theta B d) ∧ actual k d A B X Y t z x.2

theorem advance (p : Within q k d) (js : List ℤ) (x : State)
    (good : Live k d A B X Y t z x)
    (avail : ∀ j ∈ js, ∃ s, -6 ≤ s ∧ s ≤ 32 ∧ hit k d A B X Y j s (t j) (z j)) :
    ∃ y ∈ explore q x js, Live k d A B X Y t z y := by
  induction js generalizing x with
  | nil => exact ⟨x,by simp [explore],good⟩
  | cons i js ih =>
    obtain ⟨s,s0,s1,ok⟩ := avail i (by simp)
    have e : s ∈ options := by
      rw [options,List.mem_map]
      exact ⟨(s+6).toNat,List.mem_range.mpr (by omega),by omega⟩
    let v := tighten q i s x.1 x.2
    have g : allows v (theta B d) := tight p good.1 ok.1
      (fun y hy ↦ ⟨t y.1,(good.2 y hy).1⟩)
    have a : Live k d A B X Y t z (v,(i,s)::x.2) := by
      refine ⟨g,?_⟩
      intro w h
      change w ∈ (i,s)::x.2 at h
      rcases List.mem_cons.mp h with rfl|tail
      · exact ok
      exact good.2 w tail
    obtain ⟨y,mem,new⟩ := ih _ a (fun j h ↦ avail j (List.mem_cons_of_mem _ h))
    refine ⟨y,?_,new⟩
    rw [explore,List.mem_flatMap]
    refine ⟨s,e,?_⟩
    change y ∈ if retain v then explore q (v,(i,s)::x.2) js else []
    rwa [if_pos (show retain v=true from decide_eq_true (g.1.trans g.2))]

theorem locate (p : Within q k d) (qh : q.h ≤ 71)
    (lo : low g*k^2-120*d^2 ≤ 10*B) (hi : 10*B ≤ high g*k^2-120*d^2)
    (orig : hit k d A B X Y 0 0 (t 0) (z 0))
    (all : ∀ i : ℤ, |i| ≤ 3 → ∃ s, |s| ≤ 110 ∧ hit k d A B X Y i s (t i) (z i)) :
    ∃ b ∈ seeds g q, ∃ l ∈ endings q b, actual k d A B X Y t z l := by
  have a (i : ℤ) (nz : i≠0) (ip : |i| ≤ 3) :
      ∃ s, -6 ≤ s ∧ s ≤ 32 ∧ hit k d A B X Y i s (t i) (z i) := by
    obtain ⟨s,sp,h⟩ := all i ip
    have b := short p qh lo hi ⟨_,orig.1⟩ h.1 nz ip sp
    exact ⟨s,b.1,b.2,h⟩
  have start : Live k d A B X Y t z (initial g q,[(0,0)]) := by
    refine ⟨Bias.start p lo hi,?_⟩
    intro w h
    change w ∈ [(0,0)] at h
    rw [List.mem_singleton] at h
    subst w
    exact orig
  obtain ⟨b,m,g⟩ := advance p [-1,1] _ start (fun i h ↦
    a i (by simp at h;omega) (by simp at h;rw [abs_le];omega))
  obtain ⟨y,n,u⟩ := advance p [-2,2,-3,3] _ g (fun i h ↦
    a i (by simp at h;omega) (by simp at h;rw [abs_le];omega))
  exact ⟨b,m,y.2,List.mem_map.mpr ⟨y,n,rfl⟩,u.2⟩

end A366724.Bias
#print axioms A366724.Bias.locate
