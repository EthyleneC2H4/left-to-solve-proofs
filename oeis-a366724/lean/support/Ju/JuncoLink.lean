import JuncoRange
import JuncoAssemble
import JuncoLocalChecks
import JuncoWheelChecks

namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}

theorem localBits :
    compatible 5 5 local5 ∧ compatible 7 0 0 ∧
    compatible 9 9 local9 ∧ compatible 64 16 local16 := by
  refine ⟨accepted (p:=5) (by decide) (by decide) (by decide) (by decide)
    (by decide) local5_ok,?_,accepted (p:=3) (by decide) (by decide) (by decide)
    (by decide) (by decide) local9_ok,accepted (p:=2) (by decide) (by decide)
    (by decide) (by decide) (by decide) local16_ok⟩
  intro a b _
  simp [tag]

theorem block_has (g : Fen.Live (uAt (z+M*j)) (vAt t)) (h : block kept t n z=true)
    (l : j<n) (e : n ≤ 1048576) :
    (t,z+M*j) ∈ kept := by
  obtain ⟨d,s⟩ := live_square g
  unfold block at h
  rw [walk_eq] at h
  have f := Ark.walk_bit h (j:=j) (show j<1048576 by omega) (inside l s)
  rw [zero_add] at f
  exact hit_live g f

theorem row_has (g : Fen.Live U (vAt t)) (f : Fence U (vAt t))
    (b₀ : bound t z n q=true) (c : row kept t z n=true) :
    ∃ w, (t,w) ∈ kept ∧ U=uAt w := by
  simp only [bound,Bool.and_eq_true,decide_eq_true_eq] at b₀
  obtain ⟨⟨⟨⟨d,v⟩,i⟩,j⟩,r⟩ := b₀
  obtain ⟨s,y⟩ := fence f (Int.natCast_nonneg q) d
  have p : 0 < scale := by decide
  have l := le_of_mul_le_mul_left (i.trans s) p
  have m := lt_of_mul_lt_mul_left (y.trans_lt j) p.le
  obtain ⟨u₁,u₂,u₃,u₄⟩ := localBits
  obtain ⟨a,a₀,a₁,a₂,c₁⟩ := choose g (by decide) u₁ wheel5 c
  obtain ⟨b,b₀,b₁,b₂,c₂⟩ := choose g (by decide) u₂ wheel7 c₁
  obtain ⟨x,x₀,x₁,x₂,c₃⟩ := choose g (by decide) u₃ wheel9 c₂
  obtain ⟨w,w₀,w₁,w₂,y⟩ := choose g (by decide) u₄ wheel64 c₃
  have z₀ := compose v a₁ a₂ b₁ b₂ x₁ x₂ w₁ w₂
  obtain ⟨k,h,o⟩ := number l m (by omega) (by omega) z₀
  rw [o] at g
  exact ⟨_,block_has g y h r,o⟩

theorem list_has (f : Done 54 110064) (h : Fence U V) (v : V ≠ 0)
    (g : Fen.Live U V) : ∃ t z, (t,z) ∈ kept ∧ U=uAt z ∧ V=vAt t := by
  obtain ⟨x,r,i⟩ := h
  obtain ⟨a,b,_⟩ := i.zone r
  let t := (V+60000).toNat
  have c : V=vAt t := by rw [vt];unfold t O;omega
  have n : t ≠ O := by unfold t O;omega
  have e := f t (by unfold t;omega) (by unfold t;omega)
  simp only [job,if_neg n,Bool.and_eq_true] at e
  rw [c] at g i
  obtain ⟨w,q,s⟩ := row_has g ⟨x,r,i⟩ e.1 e.2
  exact ⟨t,w,q,s,c⟩

end
end A366724.Junco
#print axioms A366724.Junco.localBits
#print axioms A366724.Junco.block_has
#print axioms A366724.Junco.row_has
#print axioms A366724.Junco.list_has
