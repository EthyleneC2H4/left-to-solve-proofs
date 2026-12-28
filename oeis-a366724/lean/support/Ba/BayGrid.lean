import BayCorrect
namespace A366724.Bay
open A366724.Ark (Hits Mods valid select batch_ok walk_bit)

variable {g h r : ℕ} {a b c k : ℤ} {w : Hits} {ps : Mods}

structure Inside (g h : ℕ) (a b c : ℤ) : Prop where
  nontriv : ¬(b=0 ∧ c=0)
  da : (g:ℤ) ∣ a-214*b
  dc : (g:ℤ) ∣ c
  bbd : |b| ≤ ((h/480+1:ℕ):ℤ)
  cbd : |c| ≤ ((h/9300+1:ℕ):ℤ)
  im : |689*b-20420*c| ≤ 2*h+|b|+|c|
  left : low h b c ≤ a
  right : a ≤ high h b c
  sq : ∃ z : ℕ, 0 < z ∧ norm a b c=(z:ℤ)*z

def Seen (h g : ℕ) (w : Hits) (ps : Mods) (k b : ℤ) :=
  row h g (g*k) w (parameters g k ps) b=true

theorem contained (ok : valid g ps=true) (gp : 0 < g)
    (e : Inside g h a b (g*k)) (f : Seen h g w ps k b) : (a,b,(g:ℤ)*k) ∈ w := by
  have t : 0 < (g:ℤ) := by omega
  obtain ⟨x,s⟩ := e.da
  have m : a=214*b+g*x := by linarith only [s]
  let l := (low h b (g*k)-214*b)/g
  let n := ((high h b (g*k)-214*b)/g-l+1).toNat
  have lo : l < x+1 := (Int.ediv_lt_iff_lt_mul t).mpr (by linarith only [t,e.left,s])
  have hi : x ≤ (high h b (g*k)-214*b)/g :=
    (Int.le_ediv_iff_mul_le t).mpr (by linarith only [e.right,s])
  let j := (x-l).toNat
  have jb : j < n := by unfold j n;omega
  have je : x=l+j := by unfold j;omega
  have bad : ¬((b=0 ∧ (g:ℤ)*k=0) ∨ 2*(h:ℤ)+|b|+|↑g*k| < |689*b-20420*(↑g*k)| ∨
      high h b (g*k) < low h b (g*k)) :=
    not_or.mpr ⟨e.nontriv,not_or.mpr ⟨not_lt.mpr e.im,not_lt.mpr (e.left.trans e.right)⟩⟩
  rw [Seen,row,if_neg bad] at f
  obtain ⟨len,u⟩ := Bool.and_eq_true_iff.mp f
  have bound : n ≤ 262144 := of_decide_eq_true len
  obtain ⟨z,zh,hz⟩ := e.sq
  rw [je] at m
  have v := survives (b:=b) (x:=l) (k:=k) ok jb (r:=z) (by rw [← m];exact hz)
  have y := walk_bit u (show j < 1 <<< 18 by exact Nat.lt_of_lt_of_le jb bound) v
  rw [zero_add,hit,← m,actual_square hz zh,if_pos rfl] at y
  exact List.contains_iff_mem.mp y

def Pane (h g : ℕ) (w : Hits) (ps : Mods) (k l : ℤ) (n : ℕ) : Prop :=
  ∀ b : ℤ, l ≤ b → b < l+n → Seen h g w ps k b

theorem of_test {l : ℤ} {n : ℕ} (p : test h g k w ps l n=true) : Pane h g w ps k l n :=
  fun _ a b ↦ batch_ok p a b

theorem stitch {l r : ℤ} {n m j : ℕ} (p : Pane h g w ps k l n)
    (q : Pane h g w ps k r m) (x : r=l+n) (y : n+m=j) : Pane h g w ps k l j := by
  intro b low high
  by_cases v : b < r
  · exact p _ low (by omega)
  exact q _ (by omega) (by omega)

def Strip (h g : ℕ) (w : Hits) (ps : Mods) (l : ℤ) (n : ℕ) : Prop :=
  ∀ k : ℤ, l ≤ k → k < l+n →
    Pane h g w ps k (-((h/480+1:ℕ):ℤ)) (2*(h/480+1)+1)

theorem of_pane (z : Pane h g w ps k (-((h/480+1:ℕ):ℤ)) (2*(h/480+1)+1)) :
    Strip h g w ps k 1 := by
  intro i a b
  rwa [show i=k by omega]

theorem paste {l r : ℤ} {n m j : ℕ} (p : Strip h g w ps l n)
    (q : Strip h g w ps r m) (x : r=l+n) (y : n+m=j) : Strip h g w ps l j := by
  intro k low high
  by_cases v : k < r
  · exact p _ low (by omega)
  exact q _ (by omega) (by omega)

def Covered (g h : ℕ) (w : Hits) := ∀ a b c, Inside g h a b c → (a,b,c) ∈ w

theorem covered (gp : 0 < g) (ok : valid g ps=true) {m : ℕ} (cap : h/9300+1 < g*(m+1))
    (v : Strip h g w ps (-(m:ℤ)) (2*m+1)) : Covered g h w := by
  intro a b c i
  obtain ⟨k,rfl⟩ := i.dc
  have s := i.cbd
  rw [abs_mul,Int.abs_natCast] at s
  have y : (g:ℤ)*|k| < (g:ℤ)*(m+1) := s.trans_lt (by exact_mod_cast cap)
  have u := abs_lt.mp (lt_of_mul_lt_mul_left y (by omega : 0 ≤ (g:ℤ)))
  have l := v k (by omega) (by omega)
  obtain ⟨a1,a2⟩ := abs_le.mp i.bbd
  exact contained ok gp i (l b a1 (by omega))

end A366724.Bay
#print axioms A366724.Bay.covered
