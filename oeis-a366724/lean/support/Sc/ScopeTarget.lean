import ScopeAim

namespace A366724.Bay.Scope
open MW Box

def start : Vec := ⟨true,whole 11904,whole 1295832⟩
def other : Vec :=
  ⟨true,(whole 13668768).div (whole 8281),(whole 37477098840).div (whole (91^3))⟩

def bot := ((dir.mul (whole 5)).add (whole 126)).sub ((whole 318).mul inv)
def top := ((dir.mul (whole 51154)).sub (whole 207180)).sub ((whole 413316).mul inv)
def alt :=
  let a := (whole 243307062).flip.sub ((whole 27809101).mul dir)
  let b := a.add ((whole 7372566).mul (dir.mul dir))
  let c := b.sub (((whole 9039909).mul dir).mul inv)
  (whole 24).mul (c.add ((whole 18507510).mul (inv.mul inv)))

def goal : Vec :=
  ⟨true,(top.div bot).sub (whole 2),alt.div (bot.mul bot)⟩

theorem occupied : start.At A := by
  intro _
  exact ⟨_,_,_,rfl,whole_nat 11904,whole_nat 1295832⟩

theorem nearby : other.At B := by
  intro _
  refine ⟨_,_,_,rfl,?_,?_⟩
  · exact (whole_nat 13668768).div (whole_nat 8281) (by decide +kernel)
  have u := (holds 37477098840).div (holds (91^3)) (by decide +kernel)
  push_cast at u
  exact u

variable {x m : ℤ}

theorem denom (h : plane x m=0) (s : 6 ≤ m) :
    bot.Has ((den x m:ℚ)/m) := by
  obtain ⟨u,v⟩ := targets h s
  have r := ((u.mul (whole_nat 5)).add (whole_nat 126)).sub ((whole_nat 318).mul v)
  have mp : (m:ℚ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  norm_num at r
  convert r using 1 <;> try rfl
  unfold den
  push_cast
  field_simp

theorem numer (h : plane x m=0) (s : 6 ≤ m) :
    top.Has ((num x m:ℚ)/m) := by
  obtain ⟨u,v⟩ := targets h s
  have r := ((u.mul (whole_nat 51154)).sub (whole_nat 207180)).sub ((whole_nat 413316).mul v)
  have mp : (m:ℚ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  norm_num at r
  convert r using 1 <;> try rfl
  unfold num
  push_cast
  field_simp
  ring

theorem ordinate (h : plane x m=0) (s : 6 ≤ m) : alt.Has ((quad x m:ℚ)/m^2) := by
  obtain ⟨u,v⟩ := targets h s
  have a := (whole_nat 243307062).flip.sub ((whole_nat 27809101).mul u)
  have b := a.add ((whole_nat 7372566).mul (u.mul u))
  have c := b.sub (((whole_nat 9039909).mul u).mul v)
  have d := (whole_nat 24).mul (c.add ((whole_nat 18507510).mul (v.mul v)))
  have mp : (m:ℚ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  norm_num at d
  convert d using 1 <;> try rfl
  unfold quad
  push_cast
  field_simp

theorem located (h : plane x m=0) (s : 6 ≤ m) :
    goal.At (pt (image h (project h s).1.ne')) := by
  intro _
  have u := denom h s
  have v := numer h s
  have r := ordinate h s
  have mp : (m:ℚ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have dp : (den x m:ℚ) ≠ 0 := by exact_mod_cast (project h s).1.ne'
  have a := (v.div u (by decide +kernel)).sub (whole_nat 2)
  have b := r.div (u.mul u) (by decide +kernel)
  refine ⟨_,_,_,rfl,?_,?_⟩
  · norm_num at a
    convert a using 1 <;> try rfl
    field_simp
  convert b using 1 <;> try rfl
  field_simp

end A366724.Bay.Scope
#print axioms A366724.Bay.Scope.located
