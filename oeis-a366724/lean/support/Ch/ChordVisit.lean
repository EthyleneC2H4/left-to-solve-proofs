import ChordPosition

namespace A366724.Chord
open Seven (Token cost change)
variable {k d e b r i s t : ℤ}

def shiftX (_k d b : ℤ) := -b*d+12*d^3+12*d^2
def shiftY (k d : ℤ) := -6*d*k^2-18*d*k+d
def numZ (k d r i s t : ℤ) := t-r-(k-d)*s-i*s

theorem identity (c : Token (k+i) (d+s) t)
    (w : cost (k+i) (d+s) t=cost k d r+change k b i) :
    hit k d (24*d*r) (b-12*d^2) (shiftX k d b) (shiftY k d)
      i s (t-1) (numZ k d r i s t) := by
  obtain ⟨a,_,l,h⟩ := c
  unfold cost change at w
  refine ⟨⟨by omega,by omega,by omega,?_⟩,?_⟩
  · unfold offset Form.val
    linear_combination w
  unfold numZ shiftX shiftY bulk Form.val
  linear_combination (s-d)*w

def visits (k b d r : ℤ) := ∀ i : ℤ, |i| ≤ 3 → ∃ e t, Token (k+i) e t ∧
    cost (k+i) e t=cost k d r+change k b i

theorem exclude {q : Sector} (p : Within q k d) (proof : Complete q (seeds q))
    (kp : 560 ≤ k) (dc : ratio k d) (bp : headingOK k b) (c : Token k d r)
    (pts : visits k b d r) : False := by
  have all (i : ℤ) : ∃ s t, (i=0 → s=0) ∧
      (|i| ≤ 3 → Token (k+i) (d+s) t ∧ cost (k+i) (d+s) t=cost k d r+change k b i) := by
    by_cases a : i=0
    · subst i
      exact ⟨0,r,fun _ ↦ rfl,fun _ ↦ by simpa [change] using c⟩
    by_cases g : |i| ≤ 3
    · obtain ⟨u,v,t,x⟩ := pts i g
      exact ⟨u-d,v,fun h ↦ (a h).elim,fun _ ↦ by rw [show d+(u-d)=u by ring];exact ⟨t,x⟩⟩
    exact ⟨0,0,fun _ ↦ rfl,fun h ↦ (g h).elim⟩
  choose s t ok using all
  let v (i : ℤ) := t i-1
  let z (i : ℤ) := numZ k d r i (s i) (t i)
  have step (i : ℤ) (ip : |i| ≤ 3) :
      hit k d (24*d*r) (b-12*d^2) (shiftX k d b) (shiftY k d) i (s i) (v i) (z i) := by
    obtain ⟨ct,h⟩ := (ok i).2 ip
    exact identity ct h
  have origin := step 0 (by decide)
  rw [(ok 0).1 rfl] at origin
  refine impossible p proof (by linarith only [bp.1]) (by linarith only [bp.2]) origin ?_
  intro i ip
  obtain ⟨ct,h⟩ := (ok i).2 ip
  have z0 := displacement kp ip dc bp c ct h
  rw [add_sub_cancel_left] at z0
  exact ⟨s i,z0,step i ip⟩

end A366724.Chord
#print axioms A366724.Chord.identity
#print axioms A366724.Chord.exclude
