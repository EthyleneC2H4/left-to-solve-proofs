import JointBound
namespace A366724.Joint

def units : List ℕ := [1,2,3,4,6,12]
def Possible (n : ℕ) := ∃ r ∈ units, Model n r

theorem split_model {n m g w : ℕ} (q : Split m g (w^n))
    (f : relation (m:ℤ) g=0) : Possible n := by
  obtain ⟨a,b,u,v,h,c,rfl,rfl,p,y⟩ := q
  obtain ⟨j,k,e⟩ := three p y
  have u : a*3 ∈ units := by rcases c with rfl|rfl|rfl <;> decide
  have v : a ∈ units := by rcases c with rfl|rfl|rfl <;> decide
  obtain ⟨l,t⟩ : 48/(a*3)=b ∧ 48/a=b*3 := by
    rcases c with rfl|rfl|rfl <;> norm_num <;> omega
  rcases e with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · refine ⟨a*3,u,j,k,?_⟩
    rw [l]
    rw [← mul_assoc a] at f
    push_cast at f ⊢
    exact f
  refine ⟨a,v,j,k,?_⟩
  rw [t]
  rw [← mul_assoc b] at f
  push_cast at f ⊢
  exact f

theorem possible {t m n w : ℕ} (e : pair t m) (p : 0 < m) (o : ¬2 ∣ t+m)
    (h : quartic ((t:ℤ)-m)=384*(w:ℤ)^n) : Possible n := by
  have z : (m:ℤ)*chord (t:ℤ) m=48*(w:ℤ)^n := by
    have k := factor e
    linarith only [h,k]
  have a : 0 ≤ chord (t:ℤ) m := by
    apply nonneg_of_mul_nonneg_right _ (by exact_mod_cast p : (0:ℤ) < m)
    rw [z]
    positivity
  let g := (chord (t:ℤ) m).toNat
  have b : (g:ℤ)=chord (t:ℤ) m := Int.toNat_of_nonneg a
  have l : m.gcd g ∣ 4 := by
    have j := joint e
    rwa [← b,Int.gcd_natCast_natCast] at j
  rw [← b] at z
  have r : m*g=48*w^n := by exact_mod_cast z
  exact split_model (prepare l o b r) (elimination e b)

theorem member_prime {p : ℕ} (hp : p.Prime) {L : List ℕ} (a : ∀ q ∈ L, Nat.Prime q)
    (d : p ∣ L.prod) : p ∈ L := by
  induction L with
  | nil => exact (hp.not_dvd_one d).elim
  | cons q l ih =>
    rw [List.prod_cons,hp.dvd_mul] at d
    rcases d with u|u
    · exact List.mem_cons.mpr (.inl ((Nat.prime_dvd_prime_iff_eq hp (a q (.head _))).mp u))
    exact List.mem_cons_of_mem _ (ih (fun r b ↦ a r (List.mem_cons_of_mem _ b)) u)

end A366724.Joint
#print axioms A366724.Joint.possible
