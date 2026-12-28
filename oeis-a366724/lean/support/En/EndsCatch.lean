import EndsPlain
import EndsLink
namespace A366724.LastFour
open Local Dates
variable {t n m r d b k x N T v : ℕ} {u : ℕ → ℕ}

def Chosen (k : ℕ) : Prop := ∃ r d, locate r d+r=k ∧ screen r d=false

theorem Lens.detect (f : Lens r d b) (high : 50000 < b+r)
    (z : screen r d=false) : Chosen (b+r) := by
  have h := f.last high
  exact ⟨r,d,by rw [f.identifies (by omega)],z⟩

theorem firstHit (hn : 2 ≤ N) (hm : 1 ≤ m) (ht : t < start N)
    (p : ∀ i < 1+2, i*m ≤ t ∧ pos 1 (t-i*m)) :
    ∃ k < N, Chosen k := by
  obtain ⟨a,b,k,ha,ab,bk,high,u,w,f⟩ := around hm p
  obtain ⟨l,s⟩ := one_lens ha ab bk high f
  have low : k < N := by
    by_contra! bad
    have g := Quartic.p_strict.monotone bad
    rw [start_agree hn] at g
    omega
  obtain ⟨T,e,bad⟩ := local_hit (v:=1) le_rfl hm p
  rw [show T=t by omega] at bad
  have g : screen (k-b) (b-a-(k-b))=false := by
    apply l.transfer (k:=k) (by omega) high
      (s.imp_right Or.inl) ⟨0,first_slot k,one_slot (by omega) w⟩ _ bad
    refine ⟨0,first_slot _,?_⟩
    rw [one_slot (by omega) u]
    have := (p 1 (by decide)).1
    omega
  refine ⟨k,low,?_⟩
  simpa only [Nat.add_sub_of_le bk.le] using
    l.detect (by omega) g

theorem laterHit (hm : 1 ≤ m) (p : Cross.path (n+2) x m u)
    (high : 50000 < u (n+3)) (z : T+(n+2)=x+(n+2+1)*m+1)
    (bad : clean T m=false) : Chosen (u (n+3)) := by
  obtain ⟨q,g,l⟩ := global hm p high
  have f : n+2 < u (n+2) := by nlinarith only [g,Nat.zero_le n]
  have bound : u (n+2) ≤ u (n+3) := Cross.path_mono p (Nat.le_succ _) le_rfl
  have h := l.transfer_late (k:=u (n+3)) (by omega) high (by omega) f
    (Ladder.exponent (by omega) hm p rfl) hm (p (n+2) (by omega)) (p (n+3) le_rfl) z bad
  simpa only [Nat.add_sub_of_le bound] using l.detect (by omega) h

theorem findHit (s : Safe 1 5001) (hn : 2 ≤ N) (hv : 1 ≤ v)
    (hm : 1 ≤ m) (ht : t < start N)
    (p : ∀ i < v+2, i*m ≤ t ∧ pos v (t-i*m)) : ∃ k < N, Chosen k := by
  rcases hv.eq_or_lt with e|h
  · subst v;exact firstHit hn hm ht p
  obtain ⟨x,u,rfl,q⟩ := extract_path h p
  have high := last_bound s h hm q
  have t1 := (as_pos (q _ le_rfl)).2.2.1
  have low : u (v+1) < N := by
    by_contra! no
    have := start_mono no
    omega
  obtain ⟨T,z,bad⟩ := local_hit hv hm p
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le' h
  exact ⟨_,low,laterHit hm q high z bad⟩

end A366724.LastFour
#print axioms A366724.LastFour.firstHit
#print axioms A366724.LastFour.laterHit
#print axioms A366724.LastFour.findHit
