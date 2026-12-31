import LilacCore
import DahliaSites
import LarchEngine

/- CressRam -/
section
namespace A366724.Cress
open Finset Ample Glyph Chart Fjord Maple
noncomputable section

variable {a b c d g h i j k m n p r s w z : ℕ} {x : ℤ} {t : Site}

def residue (t : Site) (d k i j : ℕ) :=
  let v := d/t.p
  localCode (v%24) (pcode k t) (Maple.small t j i) *
  (result (divisor t i) v * result ((i:ℤ)-t.a) v)

theorem transfer (u : Spec t k) (e : R (b:ℤ)=24*k*(↑(t.p*d:ℕ))*z^2) :
    (b:ℤ)-t.a ∣ t.p*((24*k*d*(z:ℤ))^2 - (pcode k t*d)*(24*denom k t)^2) := by
  have a := dvd_mul_of_dvd_right (diff 1 t.a b) (24*k*d:ℤ)
  have j : F t.a 1=R t.a := by unfold F R;ring
  rw [one_pow,one_mul,one_mul,j,e,Nat.cast_mul] at a
  rw [show (t.p:ℤ)*((24*k*d*(z:ℤ))^2 - (pcode k t*d)*(24*denom k t)^2) =
      (24*k*d:ℤ)*(24*k*(t.p:ℤ)*d*z^2-R t.a) by
    linear_combination (d:ℤ)*u.2.2.2.2.2.2.1]
  simpa only [mul_assoc] using a

theorem ram_reduce (u : Spec t k) (v : t.p∣d) (l : 10≤b)
    (y : ℤ) (a : (b:ℤ)-t.a ∣ t.p*y) :
    ∃ x : ℤ, 0<x ∧ (b:ℤ)-t.a=divisor t (b%d)*x ∧
      x ≡ Maple.small t (b%576) (b%d) [ZMOD 576] ∧ x ∣ y := by
  have g := cm b 576
  have w := (cm b d).of_dvd (Int.ofNat_dvd.mpr v)
  have b₀ : 0<(b:ℤ)-t.a := by have := u.1;omega
  have pp : 0<(t.p:ℤ) := by exact_mod_cast u.2.1.pos
  by_cases r : ram t (b%d)
  · have z := (show (b:ℤ) ≡ t.a [ZMOD t.p] from w.trans r).symm
    obtain ⟨x,h⟩ := z.dvd
    have xp := pos_of_mul_pos_right (h ▸ b₀ : 0 < (t.p:ℤ)*x) pp.le
    rw [h] at a
    simp only [divisor,Maple.small,if_pos r]
    refine ⟨x,xp,h,?_,(mul_dvd_mul_iff_left pp.ne').mp a⟩
    have c : t.inv*t.p ≡ 1 [ZMOD 576] := u.2.2.2.2.1
    have f := c.symm.mul_right x
    rw [one_mul,mul_assoc,← h] at f
    exact f.trans ((g.sub_right t.a).mul_left _)
  have s : ¬(t.p:ℤ)∣(b:ℤ)-t.a := fun h ↦ r (w.symm.trans (Int.modEq_iff_dvd.mpr h).symm)
  have cop : IsCoprime (t.p:ℤ) ((b:ℤ)-t.a) := by
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast]
    exact u.2.1.coprime_iff_not_dvd.mpr fun n ↦ s (Int.natAbs_dvd_natAbs.mp (by simpa using n))
  simp only [divisor,Maple.small,if_neg r,Nat.cast_one,one_mul]
  exact ⟨_,b₀,rfl,g.sub_right _,cop.symm.dvd_of_dvd_mul_left a⟩

end
end A366724.Cress
#print axioms A366724.Cress.transfer
#print axioms A366724.Cress.ram_reduce
end

/- CressFilter -/
section
namespace A366724.Cress
open Finset Ample Glyph Chart Fjord Maple
noncomputable section

variable {a b c d g h i j k m n p r s w z : ℕ} {x : ℤ} {t : Site}

theorem ram_filter (u : Spec t k) (l : 10≤b) (e : R (b:ℤ)=24*k*d*z^2)
    (o : Odd d) (v : t.p∣d) (a : ¬t.p^2∣d) :
    residue t d k (b%d) (b%576) ≠ -1 := by
  let m := d/t.p
  have f : d=t.p*m := (Nat.mul_div_cancel' v).symm
  have y : R (b:ℤ)=24*k*(↑(t.p*m:ℕ))*z^2 := by rw [←f,e]
  have j : ¬t.p ∣ m := fun r ↦ a (by rw [f,sq];exact mul_dvd_mul (dvd_refl _) r)
  have c : (divisor t (b%d)).Coprime m := by
    unfold divisor
    split
    · exact u.2.1.coprime_iff_not_dvd.mpr j
    exact Nat.coprime_one_left _
  have g : m∣d := ⟨t.p,f.trans (mul_comm _ _)⟩
  have i : Odd m := by
    rw [Nat.odd_iff] at o ⊢
    by_contra k
    have := dvd_trans (show 2∣m by omega) g
    omega
  obtain ⟨x,w,h,a₀,s⟩ := ram_reduce u v l _ (transfer u y)
  intro r
  change localCode (m%24) (pcode k t) (Maple.small t (b%576) (b%d)) *
      (result (divisor t (b%d)) m * result (↑(b%d:ℕ)-t.a) m) = -1 at r
  have z₁ : localCode (m%24) (pcode k t) (Maple.small t (b%576) (b%d)) ≠ 0 := by
    intro k₀
    rw [k₀,zero_mul] at r;omega
  have z₂ : result (divisor t (b%d)) m * result (↑(b%d:ℕ)-t.a) m ≠ 0 := by
    intro p
    rw [p,mul_zero] at r;omega
  rw [result_eq i (left_ne_zero_of_mul z₂),result_eq i (right_ne_zero_of_mul z₂),
    ← Maple.remove c h ((cm b d).of_dvd (Int.ofNat_dvd.mpr g))] at r
  obtain ⟨n,t',bn,no,n3,q⟩ := local_law i u.2.2.2.2.2.2.2.2.1 w a₀ z₁
  have a₁ := permitted (by exact_mod_cast bn : (0:ℤ) < n) (by exact_mod_cast no)
    (by exact_mod_cast n3) (t'.trans s) u.2.2.2.2.2.2.2.1
  rw [Int.toNat_natCast,q] at a₁
  exact a₁ r

end
end A366724.Cress
#print axioms A366724.Cress.ram_filter
end

/- CressThirteen -/
section
namespace A366724.Cress
open Finset Ample Glyph Chart Fjord Maple
noncomputable section

variable {a b c d g h i j k m n p r s w z : ℕ} {x : ℤ} {t : Site}

theorem at_minus_two (l : Odd b) (m : d%3=2) (e : R (b:ℤ)=24*d*z^2) :
    jacobiSym (-13*d) (b+2) ≠ -1 := by
  have f : ((↑(b+2:ℕ)):ℤ)∣24*((d:ℤ)*(z:ℤ)^2+13) := by
    refine ⟨(b:ℤ)^3-13*b+108,?_⟩
    unfold R at e
    push_cast
    linear_combination -e
  intro h
  obtain ⟨p,hp,t,u⟩ := jacobiSym.eq_neg_one_at_prime_divisor_of_eq_neg_one h
  apply ZMod.nonsquare_of_jacobiSym_eq_neg_one u
  by_cases i : p=3
  · subst p
    have v : (d:ZMod 3)=2 := (ZMod.natCast_eq_natCast_iff d 2 3).mpr m
    refine ⟨1,?_⟩
    push_cast;rw [v];decide
  let : Fact p.Prime := ⟨hp⟩
  have p₂ : p≠2 := by intro k;rw [k] at t;rw [Nat.odd_iff] at l;omega
  have q : (24:ZMod p)≠0 := by
    intro g
    have j : p ∣ 24 := (ZMod.natCast_eq_zero_iff (24:ℕ) p).mp (by simpa using g)
    have a := hp.dvd_of_dvd_pow (j.trans (by decide : 24 ∣ (2*3)^3))
    rcases hp.dvd_or_dvd a with c|c
    · exact p₂ ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp c)
    exact i ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp c)
  have a := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr ((Int.ofNat_dvd.mpr t).trans f)
  push_cast at a ⊢
  have w := (mul_eq_zero.mp a).resolve_left q
  refine ⟨(d:ZMod p)*z,?_⟩
  linear_combination -(d:ZMod p)*w

theorem reflect (l : Odd n) (o : d%4=3) :
    jacobiSym (-13*d) n=jacobiSym n 13*jacobiSym n d := by
  have h := Nat.odd_iff.mp l
  have b := jacobiSym.quadratic_reciprocity_if (a:=13) (by decide) h
  have c := jacobiSym.quadratic_reciprocity_if (a:=d) (by omega) h
  rw [if_neg (by omega),Nat.cast_ofNat] at b
  rw [show (-13:ℤ)*d=(-1)*(13*d) by ring,jacobiSym.mul_left,jacobiSym.mul_left 13,
    ← b,← c,jacobiSym.mod_right (-1) l,show 4*Int.natAbs (-1)=4 by decide]
  rcases (show n%4=1 ∨ n%4=3 by omega) with a|a
  · rw [if_neg (by omega),a,show jacobiSym (-1) 1=1 by norm_num,one_mul]
  rw [if_pos ⟨o,a⟩,a,show jacobiSym (-1) 3= -1 by norm_num];ring

theorem side13 (l : Odd b) (m : d%12=11) (e : R (b:ℤ)=24*d*z^2) :
    jacobiSym (↑(b+2:ℕ)) 13*jacobiSym (↑(b+2:ℕ)) d ≠ -1 := by
  have a := at_minus_two l (by omega) e
  rw [reflect (Nat.odd_iff.mpr (by rw [Nat.odd_iff] at l;omega)) (by omega)] at a
  exact a

end
end A366724.Cress
#print axioms A366724.Cress.at_minus_two
#print axioms A366724.Cress.reflect
#print axioms A366724.Cress.side13
end

/- CressCodes -/
section
namespace A366724.Cress
open Finset Ample Glyph Chart Fjord Maple
noncomputable section

variable {a b c d g h i j k m n p r s w z : ℕ} {x : ℤ} {t : Site}

def test13 (d k p : ℕ) (B : ℕ × ℕ) (x : ℕ) :=
  if k=1 ∧ d%12=11 ∧ p=13 ∧ B.2%2=1 then
    result ((x:ℤ)+2) 13 * result ((B.1:ℤ)+2) d != -1
  else true

theorem pass13 (p : ℕ) (e : R (b:ℤ)=24*k*d*z^2) :
    test13 d k p (b%d,b%576) (b%p)=true := by
  unfold test13
  split
  · rename_i u
    dsimp only at u
    obtain ⟨rfl,w,rfl,l⟩ := u
    rw [Nat.cast_one,mul_one] at e
    have h := side13 (Nat.odd_iff.mpr (by omega)) w e
    dsimp only
    apply bne_iff_ne.mpr
    intro r
    have s : result ((↑(b%13:ℕ):ℤ)+2) 13 * result ((↑(b%d:ℕ):ℤ)+2) d ≠0 := by omega
    rw [result_eq (by decide : Odd 13) (left_ne_zero_of_mul s),
      result_eq (Nat.odd_iff.mpr (show d%2=1 by omega)) (right_ne_zero_of_mul s)] at r
    have y (m : ℕ) : jacobiSym ((↑(b%m:ℕ):ℤ)+2) m = jacobiSym ((b:ℤ)+2) m := by
      rw [jacobiSym.mod_left,jacobiSym.mod_left ((b:ℤ)+2)]
      exact congrArg (fun t ↦ jacobiSym t m) ((cm b m).symm.add_right (2:ℤ))
    rw [y,y] at r
    push_cast at h
    exact h r
  rfl

def single (t : Site) (d k : ℕ) (B : ℕ × ℕ) (x : ℕ) :=
  if t.p ∣ d then decide (t.p^2 ∣ d) || residue t d k B.1 B.2 != -1
  else Maple.test t d k B.1 B.2 x != -1

theorem pass (u : Spec t k) (l : 10≤b) (e : R (b:ℤ)=24*k*d*z^2)
    (o : Odd d) : single t d k (b%d,b%576) (b%t.p)=true := by
  unfold single
  dsimp only
  split
  · rename_i a
    by_cases h : t.p^2∣d
    · exact Bool.or_eq_true_iff.mpr (.inl (decide_eq_true h))
    exact Bool.or_eq_true_iff.mpr (.inr (bne_iff_ne.mpr (ram_filter u l e o a h)))
  rename_i a
  exact bne_iff_ne.mpr (Maple.side u o a e l (cm _ _))

end
end A366724.Cress
#print axioms A366724.Cress.pass13
#print axioms A366724.Cress.pass
end

/- CressCommon -/
section
namespace A366724.Cress
open Finset Ample Glyph Chart Fjord Maple
noncomputable section

variable {a b c d g h i j k m n p r s w z : ℕ} {x : ℤ} {t : Site}

def primes : List ℕ := [7,13,17,19,23]

def combine (p d k r s : ℕ) (B C : ℕ × ℕ) :=
  (List.range p).any fun x ↦ (List.range p).any fun y ↦
    Maple.path p (k*d) r s x y && test13 d k p B x &&
    Dahlia.anchors.all fun t ↦
       (t.p != p) || (single t d k B x && single t d (2*k) C y)

def shared (d k r s : ℕ) (B C : ℕ × ℕ) :=
  primes.all fun p ↦ combine p d k r s B C

theorem common (l : 10 ≤ b) (f : Jade.hit b c w)
    (e : w=z^2*(k*d)) (o : Odd d) (a : k ∈ Cairn.units)
    (m : c-b=r*i^2) (w₁ : (g:ℤ)=arc b c) (q : g=s*j^2) :
    shared d k r s (b%d,b%576) (c%d,c%576)=true := by
  have bc := f.2.1
  have h : k ∈ ks ∧ 2*k ∈ ks := by
    simp only [Cairn.units,List.mem_cons,List.not_mem_nil,or_false] at a
    rcases a with rfl|rfl|rfl|rfl <;> decide
  have x : R (b:ℤ)=24*k*d*z^2 := by rw [f.2.2.1,e];push_cast;ring
  have y : R (c:ℤ)=24*(↑(2*k:ℕ))*d*z^2 := by rw [f.2.2.2,e];push_cast;ring
  apply List.all_eq_true.mpr
  intro p v
  have pp := (show ∀ n∈primes, 0<n by decide) p v
  refine List.any_eq_true.mpr ⟨b%p,List.mem_range.mpr (Nat.mod_lt _ pp),List.any_eq_true.mpr
    ⟨c%p,List.mem_range.mpr (Nat.mod_lt _ pp),Bool.and_eq_true_iff.mpr
      ⟨Bool.and_eq_true_iff.mpr ⟨Maple.path_ok pp f e m w₁ q,pass13 p x⟩,?_⟩⟩⟩
  apply List.all_eq_true.mpr
  intro t z
  by_cases h₀ : t.p=p
  · subst p
    exact Bool.or_eq_true_iff.mpr (.inr (Bool.and_eq_true_iff.mpr
      ⟨pass (Dahlia.valid t z _ h.1) l x o,pass (Dahlia.valid t z _ h.2) (by omega) y o⟩))
  exact Bool.or_eq_true_iff.mpr (.inl (bne_iff_ne.mpr h₀))

end
end A366724.Cress
#print axioms A366724.Cress.common
end

/- CressLedger -/
section
namespace A366724.Cress
open Finset Ample Glyph Chart Fjord Maple
noncomputable section

open Joint Cairn
variable {a b c d g h i j k m n p r s w z : ℕ} {x : ℤ} {t : Site}

def tighter (d k : ℕ) (p q : ℕ × ℕ) (l : ℕ) : Bool :=
  let r := (delta d p.1 q.1).gcd d*l
  let s := 48*k*d/r
  decide (0 < l ∧ l ∣ 12*k) &&
    signs d p.1 q.1 r s &&
    lattice 288 r s p.2 q.2 &&
    refineAt d k r s q.1 p.2 q.2 &&
    shared d k r s p q

def probe (d k : ℕ) : Bool :=
  (pts d k).any fun p ↦ (pts d (2*k)).any fun q ↦
    (List.range (12*k+1)).any (tighter d k p q)

theorem screen (cache : Chart.Cache) (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*(k*d)) (u : k ∈ units) (o : Odd d) (p : d%3≠0) :
    probe d k=true := by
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
  unfold tighter
  dsimp only
  rw [(shift bc dp).gcd_eq]
  have v : (b:ℤ) ≡ (b%576:ℕ) [ZMOD (288:ℕ)] :=
    (cm b 576).of_dvd (by norm_num)
  have w : (c:ℤ) ≡ (c%576:ℕ) [ZMOD (288:ℕ)] :=
    (cm c 576).of_dvd (by norm_num)
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨Bool.and_eq_true_iff.mpr ⟨decide_eq_true ⟨a₂,a₁⟩,sign_pass o bc f₁ y f₂⟩,
    lattice_pass (Or.inl rfl) v w h f₁ y f₂⟩,refine_pass h e f₁ y f₂⟩,common l h e o u f₁ y f₂⟩


def reject (n : ℕ) := decide (n ∣ 6) || !(probe (n/n.gcd 6) (n.gcd 6))

theorem extend_list {xs : List ℕ} (h : reject n=true) (t : xs.all reject=true) :
    (n::xs).all reject=true := by rw [List.all_cons,h,t];rfl

theorem ruled_out (cache : Chart.Cache) (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) (a : reject n=true) : False := by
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
  have r := screen cache l h e' v (Nat.odd_iff.mpr (by omega)) (by omega)
  change (decide (n ∣ 6) || !(probe d k))=true at a
  rw [decide_eq_false (Jade.outside h e),r] at a
  contradiction

end
end A366724.Cress
#print axioms A366724.Cress.screen
#print axioms A366724.Cress.ruled_out
end


