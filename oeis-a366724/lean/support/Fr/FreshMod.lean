import SieveJoin
namespace A366724.Fresh
open Moving Filters

def allow (h m : ℕ) : Filters.Table → Bool
  | [] => true
  | (p,w)::l => w.testBit (p*(h%p)+m%p) && allow h m l

variable {a m h : ℕ} {l : Filters.Table}

theorem retained (u : Filters.valid l) (e : Actual a h m) : allow h m l=true := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    obtain ⟨p,w⟩ := x
    rw [Filters.valid] at u
    obtain ⟨hp,rfl,y⟩ := u
    have t : (read p h).testBit (m%p)=true := by
      apply board_hit hp (Nat.mod_lt _ hp)
      apply catalog_hit (Nat.mod_lt a hp) hp (Nat.mod_lt _ hp) (Nat.add_mod a h p).symm
      rw [← Nat.add_mod (a+h) m p]
      exact lookup hp e
    rw [Filters.read,Nat.testBit_and,Bool.and_eq_true,Nat.testBit_shiftRight] at t
    rw [allow,Bool.and_eq_true]
    exact ⟨t.1,ih y⟩

theorem live_hit {d : ℕ} (e : Contact.Hit a m d) : allow (m+d) m list=true :=
  retained live e

end A366724.Fresh
#print axioms A366724.Fresh.live_hit
