import PeakLocal
import PeakRange
namespace A366724.Peak
open Elm

def bound : ℕ → ℕ
  | 1 => 4592000
  | 2 => 7289300
  | 3 => 9551700
  | 4 => 11571000
  | 6 => 15162300
  | 12 => 24068700
  | _ => 0

def Cases (g : ℕ) := g=1 ∨ g=2 ∨ g=3 ∨ g=4 ∨ g=6 ∨ g=12

theorem Base.choices (P : Base) : Cases P.g := by
  have h : ∀ i : Fin 13, i.val ∣ 12 → Cases i.val := by unfold Cases;decide +kernel
  have t : P.g ∣ 12 := Int.ofNat_dvd.mp (by exact_mod_cast P.left)
  exact h ⟨P.g,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) t)⟩ t

theorem Base.large (P : Base) : Height P (bound P.g) := by
  constructor <;> rcases P.choices with e|e|e|e|e|e <;> rw [e] <;> decide +kernel

def Exhausted := ∀ g, Cases g → Covered g (bound g) (tested g)
abbrev rat := lift (Int.castRingHom ℚ)

theorem rational_square (h : Exhausted) (P : Base) : ∃ x : Elm ℚ, x^2=rat P.A := by
  obtain ⟨a,d,b,k,w,e,t⟩ := representative P.large
  have i := congrArg rat k
  rw [map_mul,map_pow] at i
  obtain ⟨n,p,s⟩ := norm_square k w
  have z : Nm (rat a) ≠ 0 := by
    rw [rat,lift_Nm,s]
    change (((n:ℤ)*n:ℤ):ℚ) ≠ 0
    exact_mod_cast mul_ne_zero p.ne' p.ne'
  suffices ∃ u, rat a=u^2 by
    obtain ⟨u,c⟩ := this
    have g : Nm u ≠ 0 := fun j ↦ z (by rw [c,Nm_square,j];norm_num)
    let v := adj u * emb ((Nm u)⁻¹)
    have a₁ : u*v=1 := by
      unfold v
      rw [← mul_assoc,mul_adj,← map_mul,mul_inv_cancel₀ g,map_one]
    exact ⟨rat d*v,by rw [mul_pow,← i,c,mul_assoc,← mul_pow,a₁,one_pow,mul_one]⟩
  by_cases r : a.y=0 ∧ a.z=0
  · have q : a=emb a.x := Elm.ext rfl r.1 r.2
    have f : (a.x:ℚ)^3=(n:ℚ)^2 := by
      have y := s
      conv_lhs at y => rw [q,Nm_emb]
      rw [← sq] at y
      exact_mod_cast y
    have j : (n:ℚ) ≠ 0 := by exact_mod_cast p.ne'
    have v : (a.x:ℚ) ≠ 0 := by
      intro k
      exact pow_ne_zero 2 j (by rw [← f,k];norm_num)
    refine ⟨emb ((n:ℚ)/a.x),?_⟩
    conv_lhs => rw [q,rat,lift_emb]
    rw [← map_pow]
    apply congrArg emb
    change (a.x:ℚ)=_
    field_simp
    linarith only [f]
  obtain ⟨u,eq⟩ := is_square (h _ P.choices _ _ _ (box_inside b k w t r)) (link b)
  exact ⟨rat u,by rw [eq,map_pow]⟩

theorem half_root (h : Exhausted) (P : Base) :
    ∃ z : Elm ℚ, z^2=alpha ((P.u:ℚ)/P.v) 1 := by
  obtain ⟨d,f⟩ := rational_square h P
  obtain ⟨y,l⟩ := P.square
  have m : (y:ℚ)^2=(P.v:ℚ) := by exact_mod_cast l.symm
  have vp : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  refine ⟨emb ((y:ℚ)⁻¹)*d,?_⟩
  rw [mul_pow,← map_pow,inv_pow,m,f,rat,Base.A,lift_alpha,emul]
  simp only [Int.coe_castRingHom,alpha]
  ext <;> simp <;> field_simp

end A366724.Peak
#print axioms A366724.Peak.Base.large
#print axioms A366724.Peak.half_root
