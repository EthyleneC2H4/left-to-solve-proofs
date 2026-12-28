import ArkCorrect

/- CedarMask -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Ark (orBits squares Mod reduce Hits Mods bits periodic valid periodic_bit read_mod mod_lt walk walk_bit)
variable {p h g r t u i j l n : ℕ} {a b c x y : ℤ} {w : Hits} {ps : Mods}

def norm (a b c : ℤ) :=
  a^3+a^2*b-836102296*a*b^2+679569511*a*b*c-380677298033*a*c^2-
  1784953119340*b^3+586684285665478*b^2*c+1960712725639998*b*c^2-
  89570311447535768*c^3

def plus (a b c : ℕ) := a*a*a+a*a*b+679569511*a*b*c+
  586684285665478*b*b*c+1960712725639998*b*c*c
def minus (a b c : ℕ) := 836102296*a*b*b+380677298033*a*c*c+
  1784953119340*b*b*b+89570311447535768*c*c*c

def form (p g l t k : ℕ) := (plus (g*l) t k + p-minus (g*l) t k%p)%p
def band (p g k t : ℕ) := orBits (fun l ↦
    (squares p >>> form p g l t k &&& 1) <<< l) p
def page (p g k : ℕ) := orBits (fun t ↦ band p g k t <<< (p*t)) p
def parameters (g : ℕ) (c : ℤ) (r : Mods) : List Mod :=
  r.map (fun t ↦ ⟨t.1,t.2,page t.1 g (reduce t.1 c)⟩)

def mark (b l : ℤ) (n : ℕ) (v : Mod) :=
  periodic v.p v.b (reduce v.p b) (reduce v.p l*v.u%v.p) n

def select (b l : ℤ) (n : ℕ) : List Mod → ℕ
  | [] => bits n
  | v :: r => mark b l n v &&& select b l n r

def squares32 := (0x2030213:ℕ)
def compat := (0x908180810000000020312021908180810809180900000000020302130000000090818081000000002031202120312021080918090000000002030213babbbabb908180810000000020312021080918090809180900000000020302130000000090818081000000002031202102030213080918090000000002030213babbbabb:ℕ)

def one (g c j : ℕ) := (g*j+21*c)%32
def two (g c j : ℕ) := (g*j+24*c)%32
def third (g b c j : ℕ) := (g*j+3*b+19*c)%32
def good (g b c j : ℕ) :=
  compat.testBit (one g c j+32*two g c j) && squares32.testBit (third g b c j)

def residues (g b c : ℕ) := (List.range 32).filter (good g b c)
def start (g r : ℕ) (b : ℤ) := -2890*b+↑(g*r:ℕ)

def maybe (a b c : ℤ) :=
  let q := norm a b c
  let v := q.natAbs
  let w := v.sqrt
  decide (w*w=v) && decide (0 < q)

def hit (w : Hits) (G : ℕ) (b c l : ℤ) (i : ℕ) : Bool :=
  let a := l+G*(i:ℤ)
  if maybe a b c then w.contains (a,b,c) else true

theorem sq (r : ℕ) (e : norm a b c=(r:ℤ)*r) (x : 0 < r) : maybe a b c=true := by
  simp only [maybe,e,Int.natAbs_mul,Int.natAbs_natCast,Bool.and_eq_true,decide_eq_true_eq]
  rw [Nat.sqrt_eq]
  exact ⟨rfl,by positivity⟩

end
end A366724.Cedar
#print axioms A366724.Cedar.sq
end

/- CedarRows -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Ark (orBits squares Mod reduce Hits Mods bits periodic valid periodic_bit read_mod mod_lt walk walk_bit)
variable {p h g r t u i j l n : ℕ} {a b c x y : ℤ} {w : Hits} {ps : Mods}

theorem band_bit {k : ℕ} (hl : l < p) (hp : 0 < p)
    (e : form p g l t k=r*r%p) : (band p g k t).testBit l=true := by
  apply Ark.gathered hl
  rw [Nat.testBit_shiftLeft,decide_eq_true le_rfl,Nat.sub_self,Nat.testBit_and,
    Nat.testBit_shiftRight,add_zero,e,Ark.square_bit hp r]
  rfl

theorem page_bit {k : ℕ} (ht : t < p) (hl : l < p)
    (e : form p g l t k=r*r%p) :
    (Ark.entry p (page p g k) t).testBit l=true := by
  apply Ark.mask _ hl
  rw [Nat.testBit_shiftRight]
  apply Ark.gathered ht
  rw [Nat.testBit_shiftLeft,decide_eq_true (Nat.le_add_right _ _),Nat.add_sub_cancel_left]
  exact Bool.and_eq_true_iff.mpr ⟨rfl,band_bit hl (by omega) e⟩

theorem residue (hp : 0 < p) (v : g*u%p=1)
    (e : norm (x+g*(j:ℤ)) b c=(r:ℤ)*r) :
    form p g ((reduce p x*u%p+j)%p) (reduce p b) (reduce p c)=r*r%p := by
  have y : (g:ZMod p)*u=1 := by
    rw [← Nat.cast_mul,← ZMod.natCast_mod (g*u) p,v,Nat.cast_one]
  have eq {j q : ℕ} : (↑((j+p-q%p)%p):ZMod p)=(j:ZMod p)-q := by
    rw [ZMod.natCast_mod,Nat.cast_sub (by have := Nat.mod_lt q hp;omega),Nat.cast_add,
      ZMod.natCast_self,add_zero,ZMod.natCast_mod]
  have z : (↑(g*((reduce p x*u%p+j)%p):ℕ):ZMod p)=((x+g*(j:ℤ):ℤ):ZMod p) := by
    rw [Nat.cast_mul,ZMod.natCast_mod,Nat.cast_add,ZMod.natCast_mod,Nat.cast_mul,
      mul_add,mul_left_comm,y,mul_one,read_mod x hp]
    push_cast
    rfl
  have q : (↑(form p g ((reduce p x*u%p+j)%p) (reduce p b) (reduce p c)):ZMod p)=
      (↑(norm (x+g*(j:ℤ)) b c):ZMod p) := by
    rw [form,eq]
    generalize g*((reduce p x*u%p+j)%p)=d at z ⊢
    unfold plus minus norm
    push_cast at z ⊢
    rw [z,read_mod b hp,read_mod c hp]
    ring
  rw [e] at q
  have t := congrArg ZMod.val q
  simpa only [ZMod.val_natCast,Int.cast_mul,Int.cast_natCast,← Nat.cast_mul,form,Nat.mod_mod] using t

end
end A366724.Cedar
#print axioms A366724.Cedar.band_bit
#print axioms A366724.Cedar.page_bit
#print axioms A366724.Cedar.residue
end

/- CedarKeep -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Ark (orBits squares Mod reduce Hits Mods bits periodic valid periodic_bit read_mod mod_lt walk walk_bit)
variable {p h g r t u i j l n : ℕ} {a b c x y : ℤ} {w : Hits} {ps : Mods}

theorem survives (ok : valid g ps=true) (e : j < n)
    (v : norm (x+g*(j:ℤ)) b c=(r:ℤ)*r) :
    (select b x n (parameters g c ps)).testBit j=true := by
  induction ps with
  | nil =>
    simp only [select,parameters,List.map_nil,bits,Nat.shiftLeft_eq,one_mul,
      Nat.testBit_two_pow_sub_one,decide_eq_true e]
  | cons v' ps ih =>
    obtain ⟨p,u⟩ := v'
    simp only [valid,List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨l,z⟩,s⟩ := ok
    have hp : 0 < p := by omega
    simp only [parameters,List.map_cons,select,Nat.testBit_and,Bool.and_eq_true]
    refine ⟨?_,ih s⟩
    apply periodic_bit hp (Nat.mod_lt _ hp) e
    apply page_bit (mod_lt _ hp) (Nat.mod_lt _ hp)
    exact residue hp z v

end
end A366724.Cedar
#print axioms A366724.Cedar.survives
end

/- CedarWindow -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Ark (orBits squares Mod reduce Hits Mods bits periodic valid periodic_bit read_mod mod_lt walk walk_bit)
variable {p h g r t u i j l n : ℕ} {a b c x y : ℤ} {w : Hits} {ps : Mods}

def low (h b c : ℤ) (o : Bool) :=
  let t := |b|+|c|
  let p := if o then 0 else -h
  max (29928*b-327926*c-t) (max (p-2147*b+711709*c-t) (p-27783*b-383783*c-t))

def high (h b c : ℤ) (o : Bool) :=
  let t := |b|+|c|
  let p := if o then h else 0
  min (h+29928*b-327926*c+t) (min (p-2147*b+711709*c+t) (p-27783*b-383783*c+t))

def width (h g : ℕ) := (h+2*(h/24000+h/450000+2))/(32*g)+2

def interval (h g : ℕ) (b c s t : ℤ) (w : Hits) (z : List Mod) (r : ℕ) :=
  let G : ℕ := 32*g
  let y := start g r b
  let l := y+G*((s-y)/G)
  let n := ((t-l)/G+1).toNat
  decide (n ≤ width h g ∧ width h g ≤ 524288) && walk (hit w G b c l) 19 0
    (select b l (width h g) z &&& bits n)

def segment (h g : ℕ) (b c : ℤ) (w : Hits) (z : List Mod) (o : Bool) :=
  let s := low h b c o
  let t := high h b c o
  if t < s then true else
  (residues g (reduce 32 b) (reduce 32 c)).all (interval h g b c s t w z)

def row (h g : ℕ) (c : ℤ) (w : Hits) (z : List Mod) (b : ℤ) :=
  decide (b=0 ∧ c=0) || (segment h g b c w z true && segment h g b c w z false)

structure Inside (g h : ℕ) (a b c : ℤ) : Prop where
  nontriv : ¬(b=0 ∧ c=0)
  da : ∃ r ∈ residues g (reduce 32 b) (reduce 32 c), (↑(32*g:ℕ):ℤ) ∣ a-start g r b
  dc : (g:ℤ) ∣ c
  bbd : |b| ≤ ((h/24000+1:ℕ):ℤ)
  cbd : |c| ≤ ((h/450000+1:ℕ):ℤ)
  win : ∃ o, low h b c o ≤ a ∧ a ≤ high h b c o
  sq : ∃ z : ℕ, 0 < z ∧ norm a b c=(z:ℤ)*z

theorem locate (G : ℕ) (gp : 0 < G) {s t y a : ℤ}
    (e : (G:ℤ) ∣ a-y) (f : s ≤ a) (v : a ≤ t) :
    let l := y+G*((s-y)/G)
    ∃ j : ℕ, j < ((t-l)/G+1).toNat ∧ a=l+G*(j:ℤ) := by
  intro l
  have g : (0:ℤ) < G := by omega
  have p : l ≤ s := by
    have x := Int.ediv_mul_le (s-y) g.ne'
    unfold l;linarith only [x]
  have u : (G:ℤ) ∣ a-l := by
    unfold l
    rw [← sub_sub]
    exact dvd_sub e (dvd_mul_right _ _)
  obtain ⟨m,mv⟩ := u
  have z : 0 ≤ m := by
    apply nonneg_of_mul_nonneg_right _ g
    omega
  have b : m ≤ (t-l)/G := (Int.le_ediv_iff_mul_le g).mpr (by linarith only [mv,v])
  exact ⟨m.toNat,by omega,by rw [Int.toNat_of_nonneg z];omega⟩

end
end A366724.Cedar
#print axioms A366724.Cedar.locate
end

/- CedarCover -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Ark (orBits squares Mod reduce Hits Mods bits periodic valid periodic_bit read_mod mod_lt walk walk_bit)
variable {p h g r t u i j l n : ℕ} {a b c x y : ℤ} {w : Hits} {ps : Mods}

open Ark (batch_ok)
variable {k : ℤ}

theorem contained (ok : valid (32*g) ps=true) (gp : 0 < g)
    (e : Inside g h a b c) (f : row h g c w (parameters (32*g) c ps) b=true) :
    (a,b,c) ∈ w := by
  have triv := e.nontriv
  simp only [row,decide_eq_false triv,Bool.false_or,Bool.and_eq_true] at f
  obtain ⟨o,sl,th⟩ := e.win
  have seg : segment h g b c w (parameters (32*g) c ps) o=true := by
    cases o
    · exact f.2
    exact f.1
  simp only [segment,if_neg (not_lt.mpr (sl.trans th))] at seg
  obtain ⟨r,mem,d⟩ := e.da
  have z := List.all_eq_true.mp seg r mem
  let G := 32*g
  let y := start g r b
  let l := y+(G:ℤ)*((low h b c o-y)/G)
  let n := ((high h b c o-l)/G+1).toNat
  obtain ⟨j,jb,v⟩ := locate G (by unfold G;omega) d sl th
  change j < n at jb
  change a=l+G*(j:ℤ) at v
  obtain ⟨len,u⟩ := Bool.and_eq_true_iff.mp z
  have bound : n ≤ width h g ∧ width h g ≤ 524288 := of_decide_eq_true len
  obtain ⟨r',rh,hz⟩ := e.sq
  have p := survives (b:=b) (x:=l) (c:=c) ok (jb.trans_le bound.1) (r:=r')
    (by rw [← v];exact hz)
  have j1 : (bits n).testBit j=true := by
    rw [bits,Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow_sub_one,decide_eq_true jb]
  have z1 := walk_bit u (show j < 1 <<< 19 by exact (jb.trans_le bound.1).trans_le bound.2)
    (by rw [Nat.testBit_and,p,j1];rfl)
  change hit w G b c l (0+j)=true at z1
  simp only [zero_add,hit,← v,sq _ hz rh] at z1
  exact List.contains_iff_mem.mp z1

abbrev Verdict := ℤ → ℤ → ℤ → Prop

variable {X : Verdict} {l r₀ : ℤ} {n m j : ℕ}

def Pane (h g : ℕ) (k l : ℤ) (n : ℕ) (X : Verdict) :=
  ∀ a b : ℤ, l ≤ b → b < l+n → Inside g h a b (g*k) → X a b (g*k)

theorem of_raw {S : List Ark.Mod}
    (ok : valid (32*g) ps=true) (gp : 0 < g) (e : S=parameters (32*g) (g*k) ps)
    (t : Ark.batch (row h g (g*k) w S) l n=true)
    (check : ∀ y ∈ w, X y.1 y.2.1 y.2.2) : Pane h g k l n X := by
  subst S
  intro a b lb ub r
  have z : row h g (g*k) w (parameters (32*g) (g*k) ps) b=true := batch_ok t lb ub
  exact check _ (contained ok gp r z)

theorem stitch (p : Pane h g k l n X)
    (q : Pane h g k r₀ m X) (x : r₀=l+n) (y : n+m=j) : Pane h g k l j X := by
  intro a b low high
  by_cases v : b < r₀
  · exact p a b low (by omega)
  exact q a b (by omega) (by omega)

def Strip (h g : ℕ) (l : ℤ) (n : ℕ) (X : Verdict) :=
  ∀ k : ℤ, l ≤ k → k < l+n →
    Pane h g k (-((h/24000+1:ℕ):ℤ)) (2*(h/24000+1)+1) X

theorem of_pane (z : Pane h g k (-((h/24000+1:ℕ):ℤ)) (2*(h/24000+1)+1) X) :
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

theorem covered (gp : 0 < g) (cap : h/450000+1 < g*(m+1))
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
end A366724.Cedar
#print axioms A366724.Cedar.contained
#print axioms A366724.Cedar.of_raw
#print axioms A366724.Cedar.covered
end

/- CedarVerify -/
section
namespace A366724.Cedar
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

theorem apply_pane {X : Verdict} (gp : 0 < g) (ok : Valid (32*g) (g*k) S)
    (t : Ark.batch (row h g (g*k) w S) b n=true)
    (r : ∀ y ∈ w, X y.1 y.2.1 y.2.2) : Pane h g k b n X := by
  obtain ⟨ps,z,v⟩ := ok
  exact of_raw z gp v t r

end
end A366724.Cedar
#print axioms A366724.Cedar.convert
#print axioms A366724.Cedar.apply_pane
end
