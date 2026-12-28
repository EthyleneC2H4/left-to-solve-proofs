import ValeCorrect
namespace A366724.Vale
open A366724.Ark (Hits Mods valid select batch_ok walk_bit)

variable {g h r : ℕ} {a b c k : ℤ} {w : Hits} {ps : Mods}

structure Inside (g h : ℕ) (a b c : ℤ) : Prop where
  nontriv : ¬(b=0 ∧ c=0)
  da : (g:ℤ) ∣ a-432*b
  dc : (g:ℤ) ∣ c
  bbd : |b| ≤ ((h/3600+1:ℕ):ℤ)
  cbd : |c| ≤ ((h/38000+1:ℕ):ℤ)
  im : |6870*b-77387*c| ≤ 2*h+|b|+|c|
  left : low h b c ≤ a
  right : a ≤ high h b c
  sq : ∃ z : ℕ, 0 < z ∧ norm a b c=(z:ℤ)*z

def Seen (h g : ℕ) (w : Hits) (ps : Mods) (k b : ℤ) :=
  row h g (g*k) w (parameters g k ps) b=true

theorem contained (ok : valid g ps=true) (gp : 0 < g)
    (e : Inside g h a b (g*k)) (f : Seen h g w ps k b) : (a,b,(g:ℤ)*k) ∈ w := by
  have t : 0 < (g:ℤ) := by omega
  obtain ⟨x,s⟩ := e.da
  have m : a=432*b+g*x := by linarith only [s]
  let l := (low h b (g*k)-432*b)/g
  let n := ((high h b (g*k)-432*b)/g-l+1).toNat
  have lo : l < x+1 := (Int.ediv_lt_iff_lt_mul t).mpr (by linarith only [t,e.left,s])
  have hi : x ≤ (high h b (g*k)-432*b)/g :=
    (Int.le_ediv_iff_mul_le t).mpr (by linarith only [e.right,s])
  let j := (x-l).toNat
  have jb : j < n := by unfold j n;omega
  have je : x=l+j := by unfold j;omega
  have bad : ¬((b=0 ∧ (g:ℤ)*k=0) ∨ 2*(h:ℤ)+|b|+|↑g*k| < |6870*b-77387*(↑g*k)| ∨
      high h b (g*k) < low h b (g*k)) :=
    not_or.mpr ⟨e.nontriv,not_or.mpr ⟨not_lt.mpr e.im,not_lt.mpr (e.left.trans e.right)⟩⟩
  rw [Seen,row,if_neg bad] at f
  obtain ⟨len,u⟩ := Bool.and_eq_true_iff.mp f
  have bound : n ≤ width h g ∧ width h g ≤ 2097152 := of_decide_eq_true len
  obtain ⟨z,zh,hz⟩ := e.sq
  rw [je] at m
  have v := survives (b:=b) (x:=l) (k:=k) ok (jb.trans_le bound.1) (r:=z) (by rw [← m];exact hz)
  have j1 : (Ark.bits n).testBit j=true := by
    rw [Ark.bits,Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow_sub_one,decide_eq_true jb]
  have y := walk_bit u (show j < 1 <<< 21 by exact (jb.trans_le bound.1).trans_le bound.2)
    (by rw [Nat.testBit_and,v,j1];rfl)
  rw [zero_add,hit,← m,actual_square hz zh,if_pos rfl] at y
  exact List.contains_iff_mem.mp y


abbrev Verdict := ℤ → ℤ → ℤ → Prop

variable {X : Verdict} {l r₀ : ℤ} {n m j : ℕ}

def Pane (h g : ℕ) (k l : ℤ) (n : ℕ) (X : Verdict) :=
  ∀ a b : ℤ, l ≤ b → b < l+n → Inside g h a b (g*k) → X a b (g*k)

theorem of_raw {S : List Ark.Mod}
    (ok : valid g ps=true) (gp : 0 < g) (e : S=parameters g k ps)
    (t : Ark.batch (row h g (g*k) w S) l n=true)
    (check : ∀ y ∈ w, X y.1 y.2.1 y.2.2) : Pane h g k l n X := by
  subst S
  intro a b lb ub r
  have z : Seen h g w ps k b := batch_ok t lb ub
  exact check _ (contained ok gp r z)

theorem stitch (p : Pane h g k l n X)
    (q : Pane h g k r₀ m X) (x : r₀=l+n) (y : n+m=j) : Pane h g k l j X := by
  intro a b low high
  by_cases v : b < r₀
  · exact p a b low (by omega)
  exact q a b (by omega) (by omega)

def Strip (h g : ℕ) (l : ℤ) (n : ℕ) (X : Verdict) :=
  ∀ k : ℤ, l ≤ k → k < l+n →
    Pane h g k (-((h/3600+1:ℕ):ℤ)) (2*(h/3600+1)+1) X

theorem of_pane (z : Pane h g k (-((h/3600+1:ℕ):ℤ)) (2*(h/3600+1)+1) X) :
    Strip h g k 1 X := by
  intro i a b
  rwa [show i=k by omega]

theorem paste (p : Strip h g l n X)
    (q : Strip h g r₀ m X) (x : r₀=l+n) (y : n+m=j) : Strip h g l j X := by
  intro k low high
  by_cases v : k < r₀
  · exact p k low (by omega)
  exact q k (by omega) (by omega)

def Covered (g h : ℕ) (X : Verdict) := ∀ a b c, Inside g h a b c → X a b c

theorem covered (gp : 0 < g) (cap : h/38000+1 < g*(m+1))
    (v : Strip h g (-(m:ℤ)) (2*m+1) X) : Covered g h X := by
  intro a b c i
  obtain ⟨k,rfl⟩ := i.dc
  have s := i.cbd
  rw [abs_mul,Int.abs_natCast] at s
  have y : (g:ℤ)*|k| < (g:ℤ)*(m+1) := s.trans_lt (by exact_mod_cast cap)
  have u := abs_lt.mp (lt_of_mul_lt_mul_left y (by omega : 0 ≤ (g:ℤ)))
  have l := v k (by omega) (by omega)
  obtain ⟨a1,a2⟩ := abs_le.mp i.bbd
  exact l a b a1 (by omega) i

end A366724.Vale
#print axioms A366724.Vale.contained
#print axioms A366724.Vale.of_raw
#print axioms A366724.Vale.covered
