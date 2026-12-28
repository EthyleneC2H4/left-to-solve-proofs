import FjordGate
import HavenGate

/- MapleSites -/
section
namespace A366724.Maple
open Finset 
noncomputable section

open Ample Glyph Chart Fjord
variable {b c d k g i j m n p w r s z : ℕ}

structure Site where
  a : ℤ
  p : ℕ
  q : ℤ
  inv : ℤ
  lift : ℕ

def sites : List Site := [⟨3,7,1,247,5⟩,⟨-2,13,-1,133,7⟩,⟨6,23,3,551,12⟩]

def denom (k : ℕ) (t : Site) : ℤ :=
  (if t.q*k%4=0 then 2 else 1)*(if t.q*k%9=0 then 3 else 1)

def pcode (k : ℕ) (t : Site) := t.q*k/(denom k t)^2

def Spec (t : Site) (k : ℕ) : Prop :=
  t.a < 10 ∧ t.p.Prime ∧ t.p%2=1 ∧ ¬t.p ∣ 24*k ∧ (t.inv*t.p)%576=1 ∧
    R t.a%t.p=0 ∧ (24:ℤ)*k*R t.a=pcode k t*t.p*(24*denom k t)^2 ∧
    24*denom k t ∣ 6^11 ∧ (pcode k t).natAbs ∣ 6 ∧
    (∀ i : Fin t.p, R (t.a+t.p*(i.val:ℤ))%(t.p:ℤ)^2=0 → i.val=t.lift)

instance (t : Site) (k : ℕ) : Decidable (Spec t k) := by unfold Spec;infer_instance

set_option maxRecDepth 12000 in
set_option maxHeartbeats 1200000 in
theorem good : ∀ t ∈ sites, ∀ k ∈ ks, Spec t k := by decide +kernel

variable {t : Site}

theorem point (u : Spec t k) (e : R (b:ℤ)=24*k*d*z^2) :
    (b:ℤ)-t.a ∣ (24*k*d*(z:ℤ))^2 - (pcode k t*(↑(d*t.p:ℕ)))*(24*denom k t)^2 := by
  have a := dvd_mul_of_dvd_right (diff 1 t.a b) (24*k*d:ℤ)
  have tmp : F t.a 1=R t.a := by unfold F R;ring
  rw [one_pow,one_mul,one_mul,tmp,e] at a
  rw [Nat.cast_mul,show (24*k*d*(z:ℤ))^2 - (pcode k t*((d:ℤ)*t.p))*(24*denom k t)^2 =
       (24*k*d:ℤ)*(24*k*d*z^2-R t.a) by
    linear_combination (d:ℤ)*u.2.2.2.2.2.2.1]
  exact a

end
end A366724.Maple
#print axioms A366724.Maple.good
#print axioms A366724.Maple.point
end

/- MapleRaise -/
section
namespace A366724.Maple
open Finset 
noncomputable section

open Ample Glyph Chart Fjord
variable {b c d k g i j m n p w r s z : ℕ}

variable {t : Site} {x j' : ℤ}

theorem raise (u : Spec t k) (p : ¬t.p ∣ d)
    (e : R (b:ℤ)=24*k*d*z^2) (v : (b:ℤ)-t.a=t.p*x) :
    x ≡ t.lift [ZMOD t.p] := by
  have pr := u.2.1
  have h : (b:ℤ) ≡ t.a [ZMOD t.p] :=
    (Int.modEq_iff_dvd.mpr (show (t.p:ℤ) ∣ b-t.a from ⟨x,v⟩)).symm
  have y := (modR h).eq
  rw [u.2.2.2.2.2.1,e] at y
  have a : t.p ∣ 24*k*d*z^2 := by exact_mod_cast Int.dvd_of_emod_eq_zero y
  have f := pr.dvd_of_dvd_pow ((pr.dvd_or_dvd a).resolve_left (fun l ↦
    ((pr.dvd_or_dvd l).elim u.2.2.2.1 p)))
  have r : (t.p:ℤ)^2 ∣ R (b:ℤ) := by
    rw [e]
    exact dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd (Int.ofNat_dvd.mpr f) 2) _
  let i := (x%t.p).toNat
  have pos : (0:ℤ) < t.p := by exact_mod_cast pr.pos
  have a₀ : (i:ℤ)=x%t.p := Int.toNat_of_nonneg (Int.emod_nonneg _ pos.ne')
  have l : i < t.p := by have := Int.emod_lt_of_pos x pos;omega
  have o : x ≡ i [ZMOD t.p] := by rw [a₀,Int.ModEq,Int.emod_emod]
  have m : (b:ℤ) ≡ t.a+t.p*(i:ℤ) [ZMOD (t.p:ℤ)^2] := by
    rw [show (b:ℤ)=t.a+t.p*x by omega]
    apply Int.modEq_iff_dvd.mpr
    rw [add_sub_add_left_eq_sub,← mul_sub,sq]
    exact mul_dvd_mul_left _ o.dvd
  have c := (modR m).dvd_iff.mp r
  have d' : i=t.lift := u.2.2.2.2.2.2.2.2.2 ⟨i,l⟩ (Int.emod_eq_zero_of_dvd c)
  rwa [← d']

def ram (t : Site) (y : ℕ) := (y:ℤ)%t.p=t.a%t.p
instance (t : Site) (y : ℕ) : Decidable (ram t y) := by unfold ram;infer_instance

def divisor (t : Site) (y : ℕ) := if ram t y then t.p else 1

def small (t : Site) (i y : ℕ) :=
  (if ram t y then t.inv else 1)*((i:ℤ)-t.a)

def near (t : Site) (y : ℕ) : ℤ :=
  if ram t y then t.lift else (y:ℤ)-t.a

end
end A366724.Maple
#print axioms A366724.Maple.raise
end

/- MapleShift -/
section
namespace A366724.Maple
open Finset 
noncomputable section

open Ample Glyph Chart Fjord
variable {b c d k g i j m n p w r s z : ℕ}
variable {t : Site} {x : ℤ} {y : ℕ}

theorem shift_to (u : Spec t k) (p : ¬t.p ∣ d)
    (e : R (b:ℤ)=24*k*d*z^2) (l : 10 ≤ b) (a : (b:ℤ) ≡ i [ZMOD 576])
    (v : (b:ℤ) ≡ y [ZMOD t.p]) :
    ∃ x : ℤ, 0 < x ∧ (b:ℤ)-t.a=divisor t y*x ∧
    x ≡ small t i y [ZMOD 576] ∧ x ≡ near t y [ZMOD t.p] := by
  have b₁ : 0 < (b:ℤ)-t.a := by have := u.1;omega
  by_cases h : ram t y
  · have r := (show (b:ℤ) ≡ t.a [ZMOD t.p] from v.trans h).symm
    obtain ⟨x,g⟩ := r.dvd
    have pp : 0 < (t.p:ℤ) := by exact_mod_cast u.2.1.pos
    have xp := pos_of_mul_pos_right (g ▸ b₁ : 0 < (t.p:ℤ)*x) pp.le
    simp only [divisor,small,near,if_pos h]
    refine ⟨x,xp,g,?_,Maple.raise u p e g⟩
    have c : t.inv*t.p ≡ 1 [ZMOD 576] := u.2.2.2.2.1
    have f := c.symm.mul_right x
    rw [one_mul,mul_assoc,← g] at f
    exact f.trans ((a.sub_right t.a).mul_left _)
  simp only [divisor,small,near,if_neg h,Nat.cast_one,one_mul]
  exact ⟨_,b₁,rfl,a.sub_right _,v.sub_right _⟩

theorem remove (q : n.Coprime d) (m : (b:ℤ)-t.a=n*x)
    (v : (b:ℤ) ≡ i [ZMOD d]) :
    jacobiSym x d=jacobiSym (n:ℤ) d*jacobiSym ((i:ℤ)-t.a) d := by
  have s : jacobiSym ((i:ℤ)-t.a) d=jacobiSym ((b:ℤ)-t.a) d := by
    rw [jacobiSym.mod_left,jacobiSym.mod_left ((b:ℤ)-t.a)]
    exact congrArg (fun u ↦ jacobiSym u d) (v.symm.sub_right _)
  have r : jacobiSym (n:ℤ) d ≠ 0 := jacobiSym.ne_zero (by rw [Int.gcd_natCast_natCast];exact q)
  rw [s,m,jacobiSym.mul_left (n:ℤ)]
  rcases (jacobiSym.trichotomy (n:ℤ) d).resolve_left r with u|u <;> rw [u] <;> ring

end
end A366724.Maple
#print axioms A366724.Maple.shift_to
#print axioms A366724.Maple.remove
end

/- MapleSide -/
section
namespace A366724.Maple
open Finset 
noncomputable section

open Ample Glyph Chart Fjord
variable {b c d k g i j m n p w r s z : ℕ}
variable {t : Site} {x : ℤ} {y : ℕ}

def test (t : Site) (d k r i y : ℕ) : ℤ :=
  localCode (d*t.p%24) (pcode k t) (small t i y) *
    (result (divisor t y) d * result ((r:ℤ)-t.a) d * result (near t y) t.p)

theorem side (u : Spec t k) (o : Odd d) (p : ¬t.p ∣ d)
    (e : R (b:ℤ)=24*k*d*z^2) (l : 10 ≤ b)
    (v : (b:ℤ) ≡ y [ZMOD t.p]) : test t d k (b%d) (b%576) y ≠ -1 := by
  obtain ⟨x,g,w,f,a⟩ := shift_to u p e l (cm b 576) v
  have i : Odd t.p := Nat.odd_iff.mpr u.2.2.1
  have dp : d ≠ 0 := by have := Nat.odd_iff.mp o;omega
  let : NeZero d := ⟨dp⟩
  let : NeZero t.p := ⟨u.2.1.ne_zero⟩
  have cop : (divisor t y).Coprime d := by
    rw [divisor]
    split
    · exact u.2.1.coprime_iff_not_dvd.mpr p
    exact Nat.coprime_one_left _
  intro h
  unfold test at h
  have y₀ := left_ne_zero_of_mul (show localCode (d*t.p%24) (pcode k t) (small t (b%576) y) *
    (result (divisor t y) d * result (↑(b%d:ℕ)-t.a) d * result (near t y) t.p) ≠ 0 by omega)
  have u₀ := right_ne_zero_of_mul (show localCode (d*t.p%24) (pcode k t) (small t (b%576) y) *
    (result (divisor t y) d * result (↑(b%d:ℕ)-t.a) d * result (near t y) t.p) ≠ 0 by omega)
  have h₀ := left_ne_zero_of_mul u₀
  have l₀ : jacobiSym x t.p=jacobiSym (near t y) t.p := by
    rw [jacobiSym.mod_left,jacobiSym.mod_left (near t y)]
    exact congrArg (fun l ↦ jacobiSym l t.p) a
  rw [result_eq o (left_ne_zero_of_mul h₀),result_eq o (right_ne_zero_of_mul h₀),
    result_eq i (right_ne_zero_of_mul u₀),← remove cop w (cm b d),← l₀,← jacobiSym.mul_right] at h
  obtain ⟨n,m,bn,no,n3,q⟩ := local_law (o.mul i) u.2.2.2.2.2.2.2.2.1 g f y₀
  have x₁ : x ∣ (b:ℤ)-t.a := by rw [w];exact dvd_mul_left _ _
  have h' := permitted (by exact_mod_cast bn : (0:ℤ) < n) (by exact_mod_cast no)
    (by exact_mod_cast n3) (m.trans (x₁.trans (point u e))) u.2.2.2.2.2.2.2.1
  rw [Int.toNat_natCast,q] at h'
  exact h' h

end
end A366724.Maple
#print axioms A366724.Maple.side
end

/- MapleTest -/
section
namespace A366724.Maple
open Finset 
noncomputable section

open Ample Glyph Chart Fjord
variable {b c d k g i j m n p w r s z : ℕ}
variable {t : Site} {x : ℤ} {y : ℕ}

def qr (p r : ℕ) (x : ℤ) := (List.range p).any fun t ↦ (r*t^2)%p==(x%p).toNat

theorem qr_ok (h : 0 < p) (e : x ≡ (r:ℤ)*i^2 [ZMOD p]) : qr p r x=true := by
  have m := ((cm i p).symm.pow 2).mul_left (r:ℤ)
  apply List.any_eq_true.mpr
  refine ⟨i%p,List.mem_range.mpr (Nat.mod_lt _ h),beq_iff_eq.mpr ?_⟩
  rw [e.eq,← m.eq,← Nat.cast_pow,← Nat.cast_mul,← Int.natCast_mod,Int.toNat_natCast]

def path (p D r s x y : ℕ) :=
  R (y:ℤ)%p==(2*R (x:ℤ))%p && qr p (24*D) (R (x:ℤ)) &&
  qr p r ((y:ℤ)-x) && qr p s (arc x y)

theorem path_ok (h : 0 < p) (f : Jade.hit b c w) (e : w=z^2*n)
    (m : c-b=r*i^2) (t : (g:ℤ)=arc b c) (q : g=s*j^2) :
    path p n r s (b%p) (c%p)=true := by
  have v := cm b p
  have u := cm c p
  have a := (mod_arc v u).symm
  rw [← t,q,Nat.cast_mul,Nat.cast_pow] at a
  have k := (u.sub v).symm
  rw [← Nat.cast_sub f.2.1.le,m,Nat.cast_mul,Nat.cast_pow] at k
  have d := (modR v).symm
  rw [f.2.2.1,e,Nat.cast_mul,Nat.cast_pow] at d
  refine Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨Bool.and_eq_true_iff.mpr ⟨beq_iff_eq.mpr (Haven.place f v u),qr_ok (i:=z) h ?_⟩,
    qr_ok h k⟩,qr_ok h a⟩
  rw [Nat.cast_mul,Nat.cast_ofNat,show (24:ℤ)*n*z^2=24*((z:ℤ)^2*n) by ring]
  exact d

def extra (d k r s : ℕ) (B C : ℕ × ℕ) (t : Site) : Bool :=
  (d%t.p==0) ||
    (List.range t.p).any fun x ↦ (List.range t.p).any fun y ↦
      path t.p (k*d) r s x y &&
      test t d k B.1 B.2 x != -1 && test t d (2*k) C.1 C.2 y != -1

theorem passed (l : 10 ≤ b) (f : Jade.hit b c w) (e : w=z^2*(k*d))
    (o : Odd d) (a : k ∈ Cairn.units)
    (m : c-b=r*i^2) (w₁ : (g:ℤ)=arc b c) (q : g=s*j^2) :
    sites.all (extra d k r s (b%d,b%576) (c%d,c%576))=true := by
  have bc := f.2.1
  have h : k ∈ ks ∧ 2*k ∈ ks := by
    simp only [Cairn.units,List.mem_cons,List.not_mem_nil,or_false] at a
    rcases a with rfl|rfl|rfl|rfl <;> decide
  have x : R (b:ℤ)=24*k*d*z^2 := by rw [f.2.2.1,e];push_cast;ring
  have y : R (c:ℤ)=24*(↑(2*k:ℕ))*d*z^2 := by rw [f.2.2.2,e];push_cast;ring
  apply List.all_eq_true.mpr
  intro t v
  have z₁ := good t v _ h.1
  have pp := z₁.2.1.pos
  by_cases p : t.p ∣ d
  · exact Bool.or_eq_true_iff.mpr (.inl (beq_iff_eq.mpr (Nat.mod_eq_zero_of_dvd p)))
  refine Bool.or_eq_true_iff.mpr (.inr
    (List.any_eq_true.mpr ⟨b%t.p,List.mem_range.mpr (Nat.mod_lt _ pp),List.any_eq_true.mpr
      ⟨c%t.p,List.mem_range.mpr (Nat.mod_lt _ pp),Bool.and_eq_true_iff.mpr
        ⟨Bool.and_eq_true_iff.mpr ⟨path_ok pp f e m w₁ q,
          bne_iff_ne.mpr (side z₁ o p x l (cm _ _))⟩,
        bne_iff_ne.mpr (side (good t v _ h.2) o p y (by omega) (cm _ _))⟩⟩⟩))

end
end A366724.Maple
#print axioms A366724.Maple.qr_ok
#print axioms A366724.Maple.path_ok
#print axioms A366724.Maple.passed
end

/- MapleCheck -/
section
namespace A366724.Maple
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

def deeper (d k : ℕ) (p q : ℕ × ℕ) (l : ℕ) : Bool :=
  let r := (delta d p.1 q.1).gcd d*l
  let s := 48*k*d/r
  decide (0 < l ∧ l ∣ 12*k) &&
    signs d p.1 q.1 r s &&
    lattice 288 r s p.2 q.2 &&
    refineAt d k r s q.1 p.2 q.2 &&
    sites.all (extra d k r s p q)

def examine (d k : ℕ) : Bool :=
  (pts d k).any fun p ↦ (pts d (2*k)).any fun q ↦
    (List.range (12*k+1)).any (deeper d k p q)

theorem force (cache : Chart.Cache) (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*(k*d)) (u : k ∈ units) (o : Odd d) (p : d%3≠0) :
    examine d k=true := by
  have kp : 0 < k := by simp only [units,List.mem_cons,List.not_mem_nil,or_false] at u;omega
  obtain ⟨g,y,gg,t⟩ := extract h
  obtain ⟨a,i,j,a₁,a₂,f₁,f₂⟩ := select kp o gg e t
  have bc := h.2.1
  have t₁ : k ∈ ks ∧ 2*k ∈ ks := by
    simp only [units,List.mem_cons,List.not_mem_nil,or_false] at u
    rcases u with rfl|rfl|rfl|rfl <;> decide
  have m := h.2.2.1
  have n := h.2.2.2
  rw [e] at m n
  push_cast at m n
  have left := ticket (z:=z) cache o p t₁.1 l (by rw [m];ring)
  have right := ticket (b:=c) (z:=z) cache o p t₁.2 (by omega) (by rw [n];push_cast;ring)
  refine List.any_eq_true.mpr ⟨_,left,List.any_eq_true.mpr ⟨_,right,List.any_eq_true.mpr
    ⟨a,List.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_of_dvd (by positivity) a₁)),?_⟩⟩⟩
  have dp : 0 < d := by have := Nat.odd_iff.mp o;omega
  unfold deeper
  dsimp only
  rw [(shift bc dp).gcd_eq]
  have v : (b:ℤ) ≡ (b%576:ℕ) [ZMOD (288:ℕ)] :=
    (cm b 576).of_dvd (by norm_num)
  have w : (c:ℤ) ≡ (c%576:ℕ) [ZMOD (288:ℕ)] :=
    (cm c 576).of_dvd (by norm_num)
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨Bool.and_eq_true_iff.mpr ⟨decide_eq_true ⟨a₂,a₁⟩,sign_pass o bc f₁ y f₂⟩,
    lattice_pass (Or.inl rfl) v w h f₁ y f₂⟩,refine_pass h e f₁ y f₂⟩,passed l h e o u f₁ y f₂⟩


def discard (n : ℕ) := decide (n ∣ 6) || !(examine (n/n.gcd 6) (n.gcd 6))

theorem extend {xs : List ℕ} (h : discard n=true) (t : xs.all discard=true) :
    (n::xs).all discard=true := by rw [List.all_cons,h,t];rfl

theorem deny_case (cache : Chart.Cache) (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) (a : discard n=true) : False := by
  let k := n.gcd 6
  have hk : k ∣ 6 := Nat.gcd_dvd_right _ _
  have kp := Nat.pos_of_dvd_of_pos hk (by decide)
  have v : k ∈ units := by
    have f : ∀ x : Fin 7, x.val ∣ 6 → x.val ∈ units := by decide
    exact f ⟨k,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) hk)⟩ hk
  let d := n/k
  have eq : n=k*d := (Nat.mul_div_cancel' (Nat.gcd_dvd_left n 6)).symm
  have z' (p : ℕ) (t : p ∣ 6) (j : p ∣ d) : p=1 := by
    have y : p ∣ k := Nat.dvd_gcd (show p ∣ n by rw [eq];exact dvd_mul_of_dvd_right j _) t
    exact Nat.isUnit_iff.mp (u _ (show p*p ∣ n by rw [eq];exact mul_dvd_mul y j))
  have m := z' 2 (by decide)
  have f := z' 3 (by decide)
  have e' : w=z^2*(k*d) := by rw [← eq,e]
  have r := force cache l h e' v (Nat.odd_iff.mpr (by omega)) (by omega)
  change (decide (n ∣ 6) || !(examine d k))=true at a
  rw [decide_eq_false (Jade.outside h e),r] at a
  contradiction

end
end A366724.Maple
#print axioms A366724.Maple.force
#print axioms A366724.Maple.extend
#print axioms A366724.Maple.deny_case
end


