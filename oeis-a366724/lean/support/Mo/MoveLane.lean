import MovePrime
namespace A366724.Moving

variable {a l h u d w p i m t k : ℕ}

def Rigid (a l d : ℕ) : Prop :=
  ∀ t k p i m : ℕ, 1 ≤ t → t ≤ 2 → p.Prime → 1 ≤ m →
    t*l + k*d ∣ p^i*m → l+d ≤ 10^33*a^38*m^7

theorem rigid (e : Case a (l+d) (l+d+l) d) (dl : d < 5*l) :
    Rigid a l d := by
  intro t k p i m t0 t1 hp mp fact
  have big : l ≤ t*l + k*d := (Nat.le_mul_of_pos_left _ t0).trans (by omega)
  apply e.line_bound (r:=2*(k:ℤ)-t) (s:=(t:ℤ)-k) (by omega : 1 ≤ t*l+k*d)
    (by omega) _ _ _ hp mp fact
  · push_cast;ring
  · rw [show 2*(k:ℤ)-t+2*((t:ℤ)-k)=t by ring,Int.natAbs_natCast];exact t0
  · rw [show 2*(k:ℤ)-t+2*((t:ℤ)-k)=t by ring,Int.natAbs_natCast];exact t1

def Lump (w m : ℕ) : Prop := ∃ p i : ℕ, p.Prime ∧ w ∣ p^i*m

theorem Rigid.parts (r : Rigid a l d) (mp : 1 ≤ m)
    (one : Lump l m ∨ Lump (l+d) m ∨ Lump (l+d+l) m) :
    l+d ≤ 10^33*a^38*m^7 := by
  rcases one with ⟨p,i,hp,e⟩|⟨p,i,hp,e⟩|⟨p,i,hp,e⟩
  · exact r 1 0 p i m le_rfl (by decide) hp mp (by simpa using e)
  · exact r 1 1 p i m le_rfl (by decide) hp mp (by simpa using e)
  · exact r 2 1 p i m (by decide) le_rfl hp mp (by rwa [show 2*l+1*d=l+d+l by omega])

theorem large_jump (ha : a ≤ h)
    (far : (10:ℤ)^2320 < 2*((a+h:ℕ):ℤ)+1) : 10^2319 < h := by
  by_contra! max
  have cmp : 4*(10:ℕ)^2319+1 ≤ 10^2320 := by decide +kernel
  exact far.not_ge (by exact_mod_cast (show 2*(a+h)+1≤(10:ℕ)^2320 by omega))

theorem origin (e : Case a h u d) (ah : a ≤ h)
    (far : (10:ℤ)^2320 < 2*((a+h:ℕ):ℤ)+1) : 10^2302 < a^17*(h.gcd u)^7 := by
  have z := (large_jump ah far).trans_le e.two_sides.1
  by_contra! le
  rw [mul_pow,mul_assoc] at z
  exact z.not_ge ((Nat.mul_le_mul_left _ le).trans (by decide +kernel))

theorem Rigid.cost (r : Rigid a l d) (ah : a ≤ l+d)
    (far : (10:ℤ)^2320 < 2*((a+(l+d):ℕ):ℤ)+1)
    (t0 : 1 ≤ t) (t1 : t ≤ 2) (mp : 1 ≤ m)
    (w : Lump (t*l+k*d) m) : 10^2286 < a^38*m^7 := by
  obtain ⟨p,i,hp,z⟩ := w
  have a1 := (large_jump ah far).trans_le (r t k p i m t0 t1 hp mp z)
  rw [mul_assoc] at a1
  by_contra! low
  exact a1.not_ge ((Nat.mul_le_mul_left _ low).trans (by decide +kernel))

theorem Rigid.mainParts (r : Rigid a l d) (ah : a ≤ l+d)
    (far : (10:ℤ)^2320 < 2*((a+(l+d):ℕ):ℤ)+1)
    (mp : 1 ≤ m) (one : Lump l m ∨ Lump (l+d) m ∨ Lump (l+d+l) m) :
    10^2286 < a^38*m^7 := by
  have z := (large_jump ah far).trans_le (r.parts mp one)
  rw [mul_assoc] at z
  by_contra! low
  exact z.not_ge ((Nat.mul_le_mul_left _ low).trans (by decide +kernel))

end A366724.Moving
#print axioms A366724.Moving.rigid
#print axioms A366724.Moving.origin
#print axioms A366724.Moving.Rigid.cost
#print axioms A366724.Moving.Rigid.mainParts
