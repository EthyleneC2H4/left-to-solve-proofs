import PairCheck
namespace A366724.Pair

abbrev Stage := ℕ × ℕ × ℕ × ℕ × ℕ
abbrev Plan := List Stage

def walk (w : Task) : Plan → ℕ → ℕ → ℕ → ℕ → Bool
  | [],_,_,_,_ => false
  | (l,s,t,x,z)::rest,b,c,i,j =>
      decide (0 < l ∧ 0 < x ∧ 0 < z ∧ w.p^(s+1)%l=w.p%l ∧ w.q^(t+1)%l=w.q%l ∧
        s ∣ b*x ∧ t ∣ c*z) &&
      every (fun r ↦ every (fun k ↦
        let m := i+b*r
        let n := j+c*k
        if allow w l s t m n then walk w rest (b*x) (c*z) m n else true) z) x

def clear (w : Task) (path : Plan) := walk w path 1 1 0 0

def Void (w : Task) : Prop := ∀ a g y i j : ℕ, ¬w.Fit a g y i j

variable {a g y i j b c : ℕ} {w : Task} {path : Plan}

theorem Task.Fit.escape (f : w.Fit a g y i j) (bp : 0 < b) (cp : 0 < c)
    (good : walk w path b c (i%b) (j%c)=true) : False := by
  induction path generalizing b c with
  | nil => simp [walk] at good
  | cons st rest ih =>
    rcases st with ⟨l,s,t,x,z⟩
    rw [walk,Bool.and_eq_true,decide_eq_true_eq] at good
    obtain ⟨⟨hl,hx,hz,p,q,u,v⟩,c1⟩ := good
    obtain ⟨r,hr,e⟩ := splitIndex bp hx i
    obtain ⟨k,hk,d⟩ := splitIndex cp hz j
    have c3 := every_spec (n:=x) (i:=r) c1 hr
    have c2 := every_spec (n:=z) (i:=k) c3 hk
    dsimp only at c2
    rw [e,d,if_pos (f.allows hl p q u v)] at c2
    exact ih (Nat.mul_pos bp hx) (Nat.mul_pos cp hz) c2

theorem sound (h : clear w path=true) : Void w := by
  intro a g y i j f
  exact f.escape (path:=path) (by decide : 0 < 1) (by decide : 0 < 1)
    (by rw [Nat.mod_one,Nat.mod_one];exact h)

end A366724.Pair
#print axioms A366724.Pair.sound
