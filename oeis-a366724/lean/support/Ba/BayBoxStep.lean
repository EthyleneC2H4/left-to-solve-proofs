import BayBox

namespace A366724.Bay.Binary
variable {x y a b u v m : ℤ} {e : ℕ} {n : ℕ}

theorem checked (i j p q : Z) (s : Shape e i j)
    (f : sqTable.testBit (key (X i j p q) (Y i j p q))=true) :
    (table e).testBit (key p q)=true := by
  let val (x : Z) : Fin 16 := ⟨x.val,x.val_lt⟩
  have l : ∀ i j : Fin 16, Shape e i.val j.val → ∀ a b : Fin 16,
      sqTable.testBit (key (X i.val j.val a.val b.val) (Y i.val j.val a.val b.val))=true →
      (table e).testBit (key a.val b.val)=true := by
    by_cases e4 : e=4
    · subst e; exact mask4
    by_cases e3 : e=3
    · subst e; exact mask3
    by_cases e2 : e=2
    · subst e; exact mask2
    simpa [Shape,table,e4,e3,e2] using mask0
  have w := l (val i) (val j)
  simp only [val,ZMod.natCast_zmod_val] at w
  have r := w s (val p) (val q)
  simp only [val,ZMod.natCast_zmod_val] at r
  exact r f

theorem cast16 {a b : ℤ} (l : (16:ℤ) ∣ a-b) : (a:Z)=(b:Z) := by
  rw [← sub_eq_zero,← Int.cast_sub]
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ 16).mpr (by simpa using l)

theorem observed (s : Shape e u v) (w : Square 16 (left u v a b) (right u v a b)) :
    (table e).testBit (key a b)=true := by
  obtain ⟨i,j,f,g⟩ := w
  have p : X u v a b=X i j i j := by
    have r := cast16 f
    unfold left M at r
    push_cast at r
    exact r
  have q : Y u v a b=Y i j i j := by
    have r := cast16 g
    unfold right N at r
    push_cast at r
    exact r
  apply checked _ _ _ _ s
  rw [p,q]
  have t := allSquares ⟨(i:Z).val,(i:Z).val_lt⟩ ⟨(j:Z).val,(j:Z).val_lt⟩
  simpa only [ZMod.natCast_zmod_val] using t

def probe (e : ℕ) : ℕ → ℤ → ℤ → Bool
  | 0,a,b => (table e).testBit (key a b)
  | n+1,a,b =>
    if a%4=0 ∧ b%4=0 then probe e n (a/4) (b/4)
    else (table e).testBit (key a b)

theorem probe_sound (s : Shape e u v)
    (w : Square (4^n*16) (left u v a b) (right u v a b)) :
    probe e n a b=true := by
  induction n generalizing a b with
  | zero =>
    rw [pow_zero,one_mul] at w
    exact observed s w
  | succ n ih =>
    rw [probe]
    split
    · next h =>
      obtain ⟨x,hx⟩ := Int.dvd_of_emod_eq_zero h.1
      obtain ⟨y,hy⟩ := Int.dvd_of_emod_eq_zero h.2
      rw [hx,hy,Int.mul_ediv_cancel_left _ (by decide),Int.mul_ediv_cancel_left _ (by decide)]
      rw [hx,hy,pow_succ',mul_assoc,show left u v (4*x) (4*y)=4*left u v x y by unfold left;ring,
        show right u v (4*x) (4*y)=4*right u v x y by unfold right;ring] at w
      exact ih w.descend
    exact observed s (w.narrow (dvd_mul_left _ _))

end A366724.Bay.Binary
#print axioms A366724.Bay.Binary.probe_sound
