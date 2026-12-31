import JuncoLocalProof

/- JuncoTaylor -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}
open Ark (reduce read_mod mod_lt)

def du (u v : ℤ) := 3*u^2-2*u*v-836102296*v^2
def dv (u v : ℤ) := -u^2-2*836102296*u*v-3*724549367621780*v^2
def factor (q : ℕ) (u v : ℤ) := Nat.gcd q (Int.gcd (du u v) (dv u v))

theorem center (hq : 0<q) (u : ℤ) : ∃ z : ℤ, u=reduce q u+(q:ℤ)*z := by
  use u/q
  unfold reduce
  rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega)),Int.emod_add_mul_ediv]

theorem taylor (x y u v h : ℤ) :
    form (u+h*x) (v+h*y) = form u v +
    h*(du u v*x+dv u v*y+h*(h*form x y+(3*u-v)*x^2-
      (2*u+2*836102296*v)*x*y-(836102296*u+3*724549367621780*v)*y^2)) := by
  unfold form du dv
  ring

theorem lift (hq : 0<q) (u v : ℤ) :
    let x : ℤ := reduce q u
    let y : ℤ := reduce q v
    (↑(q*factor q x y):ℤ) ∣ form u v-form x y := by
  intro x y
  obtain ⟨i,h⟩ := center hq u
  obtain ⟨j,l⟩ := center hq v
  change u=x+(q:ℤ)*i at h
  change v=y+(q:ℤ)*j at l
  have g : (factor q x y:ℤ) ∣ q := Int.natCast_dvd_natCast.mpr (Nat.gcd_dvd_left _ _)
  have z : (factor q x y:ℤ) ∣ Int.gcd (du x y) (dv x y) :=
    Int.natCast_dvd_natCast.mpr (Nat.gcd_dvd_right _ _)
  have e := z.trans (Int.gcd_dvd_left _ _)
  have f := z.trans (Int.gcd_dvd_right _ _)
  rw [h,l,taylor,add_sub_cancel_left,Nat.cast_mul]
  exact mul_dvd_mul_left _ (dvd_add (dvd_add (dvd_mul_of_dvd_left e _)
    (dvd_mul_of_dvd_left f _)) (dvd_mul_of_dvd_left g _))

def square (p : ℕ) (x : ℤ) := (Ark.squares p).testBit (reduce p x)

theorem sign (hp : 0<p) (h : (p:ℤ) ∣ U^2-V) : square p V=true := by
  have s := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr h
  rw [Int.cast_sub,sub_eq_zero] at s
  exact square_mask hp _ U (mod_lt V hp) ((read_mod V hp).trans s.symm)

end
end A366724.Junco
#print axioms A366724.Junco.center
#print axioms A366724.Junco.taylor
#print axioms A366724.Junco.lift
#print axioms A366724.Junco.sign
end

/- JuncoResidue -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}
open Ark (reduce read_mod mod_lt)

def residue (q a b : ℕ) :=
  decide (14171911163362429494286265164800 % (Nat.gcd q (Nat.gcd a b))=0) &&
  square (Nat.gcd q (4*a)) ((b:ℤ)-a) &&
  square (q*factor q b a) (form b a)

theorem res_survives (hq : 0<q) (h : Fen.Live U V) :
    residue q (reduce q V) (reduce q U)=true := by
  obtain ⟨i,f⟩ := center hq U
  obtain ⟨j,g⟩ := center hq V
  let a : ℕ := reduce q V
  let b : ℕ := reduce q U
  change U=b+(q:ℤ)*i at f
  change V=a+(q:ℤ)*j at g
  simp only [residue,Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨⟨?_,?_⟩,?_⟩
  · let n := Nat.gcd q (Nat.gcd a b)
    have c : (n:ℤ) ∣ q := Int.natCast_dvd_natCast.mpr (Nat.gcd_dvd_left _ _)
    have s : n ∣ Nat.gcd a b := Nat.gcd_dvd_right _ _
    have v : (n:ℤ) ∣ V := by
      rw [g]
      exact dvd_add (Int.natCast_dvd_natCast.mpr (s.trans (Nat.gcd_dvd_left _ _)))
        (dvd_mul_of_dvd_left c _)
    have u : (n:ℤ) ∣ U := by
      rw [f]
      exact dvd_add (Int.natCast_dvd_natCast.mpr (s.trans (Nat.gcd_dvd_right _ _)))
        (dvd_mul_of_dvd_left c _)
    exact Nat.dvd_iff_mod_eq_zero.mp ((Int.dvd_gcd u v).trans (Nat.dvd_iff_mod_eq_zero.mpr (live_gcd h)))
  · obtain ⟨w,r,t,_,s⟩ := h.res
    have i₀ : (↑(Nat.gcd q (4*a)):ℤ) ∣ q := Int.natCast_dvd_natCast.mpr (Nat.gcd_dvd_left _ _)
    have j₀ : (↑(Nat.gcd q (4*a)):ℤ) ∣ 4*(a:ℤ) :=
      by exact_mod_cast (Nat.gcd_dvd_right q (4*a))
    apply sign (U:=r) (Nat.gcd_pos_of_pos_left _ hq)
    have e : r^2-((b:ℤ)-a)=4*(a:ℤ)*t+(q:ℤ)*(i+(4*t-1)*j) := by
      linear_combination -s+f+(4*t-1)*g
    rw [e]
    exact dvd_add (dvd_mul_of_dvd_left j₀ _) (dvd_mul_of_dvd_left i₀ _)
  obtain ⟨w,s⟩ := live_square h
  apply sign (U:=w) (Nat.mul_pos hq (Nat.gcd_pos_of_pos_left _ hq))
  rw [← s]
  exact lift hq _ _

end
end A366724.Junco
#print axioms A366724.Junco.res_survives
end

/- JuncoChoose -/
section
namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}
open Ark (reduce read_mod mod_lt)

def tag (s c a b : ℕ) :=
  decide (s=0) || c.testBit (a%s*s+b%s)

def compatible (q s c : ℕ) :=
  ∀ u v : ℤ, Fen.Live u v → tag s c (reduce q v) (reduce q u)=true

theorem reduce_reduce (hq : 0<q) (hs : 0<s) (d : s ∣ q) (u : ℤ) :
    reduce q u % s = reduce s u := by
  apply rel_val hs _ _ (Nat.mod_lt _ hs)
  rw [ZMod.natCast_mod,rcast hs hq d]

theorem accepted (hp : 1 < p) (hs : 0 < s) (hq : 0 < q) (i : p ∣ s) (d : s ∣ q)
    (w : ∀ a < s, checkAll p s r a=true) : compatible q s r := by
  intro u v y
  rw [tag,reduce_reduce hq hs d,reduce_reduce hq hs d,live_local hp hs i w y]
  simp

def packed (q b a : ℕ) :=
  decide (a ≤ M) && decide (a%q=b) && decide (a%(M/q)=0)

def has (q b : ℕ) : ℕ → ℕ → Bool
  | 0,_ => false
  | i+1,x => if x=0 then false else packed q b (x &&& 65535) || has q b i (x >>> 16)

theorem pick {f : ℕ → Bool} (l : has q b n w=true) (h : visit f n w=true) :
    ∃ a : ℕ, a ≤ M ∧ a%q=b ∧ M/q ∣ a ∧ f a=true := by
  induction n generalizing w with
  | zero => simp [has] at l
  | succ n ih =>
    have e : w ≠ 0 := by intro u;simp [has,u] at l
    simp only [visit,beq_iff_eq,if_neg e,Bool.and_eq_true] at h
    simp only [has,if_neg e,Bool.or_eq_true] at l
    rcases l with l|l
    · simp only [packed,Bool.and_eq_true,decide_eq_true_eq] at l
      exact ⟨_,l.1.1,l.1.2,Nat.dvd_iff_mod_eq_zero.mpr l.2,h.1⟩
    exact ih l h.2

def wheel (q s c r a t : ℕ) :=
  let v := reduce q (vAt t)
  every (fun b ↦ !(tag s c v b && residue q v b) ||
    has q b r (slice q (r*16) a t)) q

theorem vmod (h : 0<q) (t : ℕ) :
    reduce q (vAt (t%q))=reduce q (vAt t) := by
  apply rel_val h _ _ (mod_lt _ h)
  rw [read_mod _ h,vt,vt]
  push_cast
  rfl

theorem choose {f : ℕ → Bool} (h : Fen.Live U (vAt t)) (hq : 0<q)
    (i : compatible q s e) (j : ∀ y < q, wheel q s e r a y=true)
    (l : visitPage q r a t f=true) :
    ∃ b : ℕ, b ≤ M ∧ b%q=reduce q U ∧ M/q ∣ b ∧ f b=true := by
  have g := every_at (j _ (Nat.mod_lt t hq)) _ (mod_lt U hq)
  rw [vmod hq,i _ _ h,res_survives hq h] at g
  simp only [Bool.and_true,Bool.not_true,Bool.false_or] at g
  unfold slice at g
  rw [Nat.mod_mod] at g
  exact pick g l

end
end A366724.Junco
#print axioms A366724.Junco.reduce_reduce
#print axioms A366724.Junco.accepted
#print axioms A366724.Junco.pick
#print axioms A366724.Junco.vmod
#print axioms A366724.Junco.choose
end
