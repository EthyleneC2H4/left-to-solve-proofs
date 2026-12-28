import RowanSieve

/- RowanWindow -/
section
namespace A366724.Rowan.Hazel
open Finset 
noncomputable section

open Ark (orBits squares Mod reduce Hits Mods bits periodic valid periodic_bit read_mod mod_lt walk walk_bit)
variable {p h g r t u i j l n : ℕ} {a b c x y : ℤ} {w : Hits} {ps : Mods}

def permit (g b c j : ℕ) :=
  squares32.testBit ((5*(g*j+19*b+25*c))%32)

def step (g : ℕ) := if g%16=0 then 2 else 4

def list (g b c : ℕ) := (List.range (step g)).filter (permit g b c)

def width (h g : ℕ) := (h+2*(h/12000+h/740000+2))/(step g*g)+2

def interval (h g : ℕ) (b c s t : ℤ) (w : Hits) (z : List Mod) (r : ℕ) :=
  let G : ℕ := step g*g
  let y := start g r b
  let l := y+G*((s-y)/G)
  let n := ((t-l)/G+1).toNat
  decide (n ≤ width h g ∧ width h g ≤ 1048576) && walk (hit w G b c l) 20 0
    (select b l (width h g) z &&& bits n)

def segment (h g : ℕ) (b c : ℤ) (w : Hits) (z : List Mod) :=
  let s := low h b c
  let t := high h b c
  if t < s then true else
  (list g (reduce 32 b) (reduce 32 c)).all (interval h g b c s t w z)

def row (h g : ℕ) (c : ℤ) (w : Hits) (z : List Mod) (b : ℤ) :=
  decide (b=0 ∧ c=0) || segment h g b c w z

structure Inside (g h : ℕ) (a b c : ℤ) : Prop where
  nontriv : ¬(b=0 ∧ c=0)
  da : ∃ r ∈ list g (reduce 32 b) (reduce 32 c), (↑(step g*g:ℕ):ℤ) ∣ a-start g r b
  dc : (g:ℤ) ∣ c
  bbd : |b| ≤ ((h/12000+1:ℕ):ℤ)
  cbd : |c| ≤ ((h/740000+1:ℕ):ℤ)
  win : low h b c ≤ a ∧ a ≤ high h b c
  sq : ∃ z : ℕ, 0 < z ∧ norm a b c=(z:ℤ)*z


end
end A366724.Rowan.Hazel
end

/- RowanCover -/
section
namespace A366724.Rowan.Hazel
open Finset 
noncomputable section

open Ark (orBits squares Mod reduce Hits Mods bits periodic valid periodic_bit read_mod mod_lt walk walk_bit)
variable {p h g r t u i j l n : ℕ} {a b c x y : ℤ} {w : Hits} {ps : Mods}

open Ark (batch_ok)
variable {k : ℤ}

theorem contained (ok : valid (step g*g) ps=true) (gp : 0 < g)
    (e : Inside g h a b c) (f : row h g c w (parameters (step g*g) c ps) b=true) :
    (a,b,c) ∈ w := by
  have triv := e.nontriv
  simp only [row,decide_eq_false triv,Bool.false_or] at f
  obtain ⟨sl,th⟩ := e.win
  have seg := f
  have z : ¬(high h b c < low h b c) :=
    not_lt.mpr (sl.trans th)
  simp only [segment,if_neg z] at seg
  obtain ⟨r,mem,d⟩ := e.da
  have z := List.all_eq_true.mp seg r mem
  let G := step g*g
  let y := start g r b
  let l := y+(G:ℤ)*((low h b c-y)/G)
  let n := ((high h b c-l)/G+1).toNat
  obtain ⟨j,jb,v⟩ := locate G (by unfold G step; split <;> omega) d sl th
  change j < n at jb
  change a=l+G*(j:ℤ) at v
  obtain ⟨len,u⟩ := Bool.and_eq_true_iff.mp z
  have bound : n ≤ width h g ∧ width h g ≤ 1048576 := of_decide_eq_true len
  obtain ⟨r',rh,hz⟩ := e.sq
  have p := survives (b:=b) (x:=l) (c:=c) ok (jb.trans_le bound.1) (r:=r')
    (by rw [← v];exact hz)
  have j1 : (bits n).testBit j=true := by
    rw [bits,Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow_sub_one,decide_eq_true jb]
  have z1 := walk_bit u (show j < 1 <<< 20 by exact (jb.trans_le bound.1).trans_le bound.2)
    (by rw [Nat.testBit_and,p,j1];rfl)
  change hit w G b c l (0+j)=true at z1
  simp only [zero_add,hit,← v,actual _ hz rh] at z1
  exact List.contains_iff_mem.mp z1

abbrev Verdict := ℤ → ℤ → ℤ → Prop

variable {X : Verdict} {l r₀ : ℤ} {n m j : ℕ}

def Pane (h g : ℕ) (k l : ℤ) (n : ℕ) (X : Verdict) :=
  ∀ a b : ℤ, l ≤ b → b < l+n → Inside g h a b (g*k) → X a b (g*k)

theorem of_raw {S : List Ark.Mod}
    (ok : valid (step g*g) ps=true) (gp : 0 < g) (e : S=parameters (step g*g) (g*k) ps)
    (t : Ark.batch (row h g (g*k) w S) l n=true)
    (check : ∀ y ∈ w, X y.1 y.2.1 y.2.2) : Pane h g k l n X := by
  subst S
  intro a b lb ub r
  have z : row h g (g*k) w (parameters (step g*g) (g*k) ps) b=true := batch_ok t lb ub
  exact check _ (contained ok gp r z)

theorem stitch (p : Pane h g k l n X)
    (q : Pane h g k r₀ m X) (x : r₀=l+n) (y : n+m=j) : Pane h g k l j X := by
  intro a b low high
  by_cases v : b < r₀
  · exact p a b low (by omega)
  exact q a b (by omega) (by omega)

def Strip (h g : ℕ) (l : ℤ) (n : ℕ) (X : Verdict) :=
  ∀ k : ℤ, l ≤ k → k < l+n →
    Pane h g k (-((h/12000+1:ℕ):ℤ)) (2*(h/12000+1)+1) X

theorem of_pane (z : Pane h g k (-((h/12000+1:ℕ):ℤ)) (2*(h/12000+1)+1) X) :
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

theorem covered (gp : 0 < g) (cap : h/740000+1 < g*(m+1))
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

end
end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.contained
#print axioms A366724.Rowan.Hazel.of_raw
#print axioms A366724.Rowan.Hazel.covered
end

/- RowanVerify -/
section
namespace A366724.Rowan.Hazel
open Finset 
noncomputable section

def genuine (g : ℕ) (k : ℤ) (i : Ark.Mod) : Bool :=
  decide (1 < i.p) && decide (g*i.u%i.p=1) && decide (i.b=page i.p g (Ark.reduce i.p k))

def Valid (g : ℕ) (k : ℤ) (S : List Ark.Mod) : Prop :=
  ∃ ps, Ark.valid g ps = true ∧ S=parameters g k ps

variable {g h l n r : ℕ} {k b : ℤ} {S : List Ark.Mod} {w : Ark.Hits}

theorem convert (t : S.all (genuine g k)=true) : Valid g k S := by
  induction S with
  | nil => exact ⟨[],rfl,rfl⟩
  | cons a s ih =>
    obtain ⟨p,u,tbl⟩ := a
    rw [List.all_cons,Bool.and_eq_true] at t
    obtain ⟨ps,e,v⟩ := ih t.2
    have b := t.1
    simp only [genuine,Bool.and_eq_true,decide_eq_true_eq] at b
    refine ⟨(p,u)::ps,?_,?_⟩
    · simp only [Ark.valid,List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at e ⊢
      exact ⟨b.1,e⟩
    rw [v,b.2]
    rfl

theorem combine {f : Ark.Mod → Bool}
    (a : (S.take n).all f=true) (b : (S.drop n).all f=true) : S.all f=true := by
  have t : (S.take n++S.drop n).all f=true := by rw [List.all_append,a,b];rfl
  rwa [List.take_append_drop] at t

theorem apply_pane {X : Verdict} (gp : 0 < g) (ok : Valid (step g*g) (g*k) S)
    (t : Ark.batch (row h g (g*k) w S) b n=true)
    (r : ∀ y ∈ w, X y.1 y.2.1 y.2.2) : Pane h g k b n X := by
  obtain ⟨ps,z,v⟩ := ok
  exact of_raw z gp v t r

end
end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.convert
#print axioms A366724.Rowan.Hazel.apply_pane
end
