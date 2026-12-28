import ArkLocal
import ArkRange

namespace A366724.Ark
open Elm

def bound : ℕ → ℕ
  | 1 => 63500
  | 3 => 132100
  | 5 => 185700
  | 8 => 254000
  | 15 => 386200
  | 24 => 528400
  | 40 => 742700
  | 120 => 1544800
  | _ => 0

def Cases (g : ℕ) :=
  g=1 ∨ g=3 ∨ g=5 ∨ g=8 ∨ g=15 ∨ g=24 ∨ g=40 ∨ g=120

theorem Base.choices (P : Base) : Cases P.g := by
  have h : ∀ i : Fin 121, i.val ∣ 120 → (2 ∣ i.val → 8 ∣ i.val) → Cases i.val := by
    unfold Cases
    decide +kernel
  have t : P.g ∣ 120 := Int.ofNat_dvd.mp (by exact_mod_cast P.left)
  have q := Nat.le_of_dvd (by decide) t
  exact h ⟨P.g,by omega⟩ t P.eight

theorem Base.large (P : Base) : Height P (bound P.g) := by
  constructor
  · rcases P.choices with e|e|e|e|e|e|e|e <;> rw [e] <;> decide
  rcases P.choices with e|e|e|e|e|e|e|e <;> rw [e] <;> decide

/-- Exhaustion of the bounded nonscalar possibilities. -/
def Exhausted := ∀ (P : Base) (a : Elm ℤ),
    Inside P.g (bound P.g) a.x a.y a.z → Linked P a → False

theorem scalar_case (h : Exhausted) (P : Base) :
    ∃ r n : ℤ, ∃ d : Elm ℤ, n ≠ 0 ∧ r^3=n^2 ∧ P.A*emb r=d^2 := by
  obtain ⟨a,d,b,k,u,e,t⟩ := representative P.large
  have f : a.y=0 ∧ a.z=0 :=
    by_contra fun z ↦ h _ _ (box_inside b k u t z) (link b)
  have q : a=emb a.x := Elm.ext rfl f.1 f.2
  obtain ⟨n,p,s⟩ := norm_square k u
  rw [q,Nm_emb] at s
  exact ⟨a.x,n,d,by omega,by rw [sq];exact s,by rw [← q];exact k⟩

abbrev rat := lift (Int.castRingHom ℚ)

theorem half_root (h : Exhausted) (P : Base) :
    ∃ z : Elm ℚ, z^2=alpha ((P.u:ℚ)/P.v) 1 := by
  obtain ⟨r,n,d,w,t,f⟩ := scalar_case h P
  have c : (r:ℚ)^3=(n:ℚ)^2 := by exact_mod_cast t
  have j : (n:ℚ) ≠ 0 := by exact_mod_cast w
  have v : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  obtain ⟨y,l⟩ := P.square
  have m : (y:ℚ)^2=(P.v:ℚ) := by exact_mod_cast l.symm
  have x : (y:ℚ) ≠ 0 := fun z ↦ v (by rw [← m,z];ring)
  refine ⟨emb ((r:ℚ)/(n*y))*rat d,?_⟩
  rw [mul_pow,← map_pow,← map_pow,← f,map_mul,rat,lift_emb,Base.A,lift_alpha]
  simp only [Int.coe_castRingHom]
  rw [mul_comm (alpha _ _),← mul_assoc,← map_mul]
  have e : ((r:ℚ)/(n*y))^2*r = 1/P.v := by
    rw [div_pow,mul_pow,m]
    field_simp
    linear_combination c
  rw [e,emul]
  ext <;> simp [alpha] <;> field_simp

end A366724.Ark
#print axioms A366724.Ark.half_root
