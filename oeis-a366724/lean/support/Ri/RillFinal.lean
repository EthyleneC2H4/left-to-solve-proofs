import SpireGap

/- RillForm -/
section
namespace A366724.Rill
open Finset 
noncomputable section

open Bend
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}

def center (k : ℕ) := 2*(k:ℤ)+1
def val (x : ℕ) := 384*((x:ℤ)+1)
def slope (v : ℕ) := 768+96*(v:ℤ)*(v+1)
def residue (x k : ℕ) := val x-center k^4+58*center k^2

theorem bounds (h : 2 ≤ v) (p : Cross.located v x k) :
    0 ≤ residue x k ∧ residue x k ≤ slope v*center k := by
  obtain ⟨a,b⟩ := Rigid.slot_cap h p
  have g := b.trans (add_le_add_right (Rigid.upper_W v k) _)
  have t : (2:ℤ) ≤ k := by have := (Local.as_pos p).2.1;omega
  unfold residue val center slope
  unfold Quartic.P at a g
  constructor <;> linarith only [a,g,t,Int.natCast_nonneg v,sq_nonneg (v:ℤ)]

theorem large_v (g : 20 ≤ v) : 1000*(v+1)^2 ≤ 2^v := by
  induction v,g using Nat.le_induction with
  | base => decide
  | succ v g ih => rw [pow_succ 2 v];nlinarith

theorem margin (a : 1000000 ≤ K) (g : 5^v ≤ K^2) : 1000*(v+1)^2 ≤ K := by
  rcases lt_or_ge v 20 with h|h
  · have := Nat.pow_le_pow_left (by omega : v+1 ≤ 20) 2
    omega
  apply le_trans (large_v h)
  apply (Nat.pow_le_pow_iff_left (by decide : 2≠0)).mp
  rw [← pow_mul,mul_comm v 2,pow_mul]
  exact (Nat.pow_le_pow_left (by decide : 2^2 ≤ 5) _).trans g

theorem charge (g : 1000*(v+1)^2 ≤ K) :
    slope v ≤ K ∧ 1000*(v+1:ℤ) ≤ K := by
  have s : 1000*(v+1:ℤ)^2 ≤ K := by exact_mod_cast g
  unfold slope
  constructor <;> nlinarith [Int.natCast_nonneg v]

theorem residual (a : 1000*(v+1)^2 ≤ K) (h : 2 ≤ v)
    (p : Cross.located v x k) (t : k ≤ K) :
    |val x-center k^4| ≤ 240*(K:ℤ)^2 := by
  have s := (charge a).1
  have l : 0 ≤ center k := by unfold center;omega
  have w : center k ≤ 3*K := by unfold center;have := (charge a).2;omega
  have c : center k ≤ 2*K+1 := by unfold center;omega
  have big := (charge a).2
  have kc : 1000*(K:ℤ) ≤ (K:ℤ)^2 := by nlinarith [Int.natCast_nonneg v]
  obtain ⟨g,b⟩ := bounds h p
  have d := b.trans (mul_le_mul s w l (Int.natCast_nonneg _))
  rw [abs_le]
  unfold residue at g d
  constructor <;> linarith only [g,d,sq_nonneg (center k),sq_nonneg (K:ℤ),
    pow_le_pow_left₀ l c 2,kc,big,Int.natCast_nonneg v]

theorem last_val (t : 3 ≤ K) (p : Cross.located v x K) :
    16*(K:ℤ)^4 ≤ val x := by
  have a := (outer t).1.trans (Cross.enclosure p).1
  unfold val
  linarith only [a]

theorem zoom (a : 1000*(v+1)^2 ≤ K) (h : 2 ≤ v)
    (p : Cross.path v x m u) (e : K=u (v+1)) (l : 1 ≤ j) (w : j ≤ v+1) :
    15*(K:ℤ)^4 ≤ (v+1:ℤ)*center (u j)^4 := by
  have kp := (charge a).2
  have z := (Cross.path_mono p w le_rfl).trans_eq e.symm
  have y := (abs_le.mp (residual a h (p j w) z)).2
  have g := last_val (K:=K) (by omega) (by rw [e];exact p _ le_rfl)
  have t := Bend.subscale (i:=v+1) (j:=j) (a:=1) (b:=v+1) (by nlinarith) (by omega) x m
  rw [one_mul] at t
  have r : val (x+(v+1)*m) ≤ (v+1:ℤ)*val (x+j*m) := by
    have u := Int.ofNat_le.mpr t
    unfold stamp at u
    unfold val
    push_cast at u ⊢
    linarith only [u]
  have b : 240*(v+1:ℤ) ≤ (K:ℤ)^2 := by nlinarith only [kp,Int.natCast_nonneg v]
  linarith only [g,r,mul_le_mul_of_nonneg_left b (sq_nonneg (K:ℤ)),
    mul_le_mul_of_nonneg_left y (by positivity : 0 ≤ (v+1:ℤ)),show 0 ≤ (K:ℤ)^4 by positivity]

end
end A366724.Rill
#print axioms A366724.Rill.bounds
#print axioms A366724.Rill.margin
#print axioms A366724.Rill.residual
#print axioms A366724.Rill.zoom
end

/- RillScaled -/
section
namespace A366724.Rill
open Finset 
noncomputable section

variable {X Y A B V W C D E F L M N : ℤ}

theorem quartic_separate (hx : 0 ≤ X) (hy : 0 ≤ Y) (e : X ≠ Y) :
    Y^3 ≤ |X^4-Y^4| := by
  have h : 1 ≤ |X-Y| := by have := abs_pos.mpr (sub_ne_zero.mpr e);omega
  rw [show X^4-Y^4=(X-Y)*(X+Y)*(X^2+Y^2) by ring,abs_mul,abs_mul,
    abs_of_nonneg (by positivity : 0 ≤ X+Y),abs_of_nonneg (by positivity : 0 ≤ X^2+Y^2)]
  calc
    _ = 1*Y*Y^2 := by ring
    _ ≤ _ := by gcongr <;> linarith only [hx,hy,sq_nonneg X,h]

theorem weaken (hx : 0 < X) (hy : 0 ≤ Y) (l : 1 ≤ L) (h : 15*X^4 ≤ L*Y^4) (q : 7*Y ≤ 15*X) :
    X ≤ L*Y ∧ X^2 ≤ L*Y^2 ∧ 7*X^3 ≤ L*Y^3 := by
  have l₀ : 0 ≤ L := by omega
  have a : 7*X^3 ≤ L*Y^3 := by
    apply le_of_mul_le_mul_right _ (by omega : 0 < 15*X)
    have j := mul_le_mul_of_nonneg_left q (by positivity : 0 ≤ L*Y^3)
    linarith only [j,h]
  rcases le_or_gt X Y with u|u
  · exact ⟨u.trans (le_mul_of_one_le_left hy l),
      (pow_le_pow_left₀ hx.le u 2).trans (le_mul_of_one_le_left (by positivity) l),a⟩
  have b : X^2 ≤ L*Y^2 := by
    apply le_of_mul_le_mul_right _ hx
    have j := mul_le_mul_of_nonneg_left u.le (by positivity : 0 ≤ L*Y^2)
    linarith only [j,a,show 0 ≤ X^3 by positivity]
  have c : X ≤ L*Y := by
    apply le_of_mul_le_mul_right _ hx
    have j := mul_le_mul_of_nonneg_left u.le (by positivity : 0 ≤ L*Y)
    linarith only [j,b]
  exact ⟨c,b,a⟩

theorem expanded (_a : 0 ≤ A) (_b : 0 ≤ B)
    (v : |V-X^4| ≤ 240*M^2) (w : |W-Y^4| ≤ 240*M^2) :
    |(A*X)^4-(B*Y)^4| ≤ |A^4*V-B^4*W|+240*(A^4+B^4)*M^2 := by
  have x := abs_le.mp v
  have y := abs_le.mp w
  have a₀ := mul_le_mul_of_nonneg_left x.1 (show 0 ≤ A^4 by positivity)
  have a₁ := mul_le_mul_of_nonneg_left x.2 (show 0 ≤ A^4 by positivity)
  have b₀ := mul_le_mul_of_nonneg_left y.1 (show 0 ≤ B^4 by positivity)
  have b₁ := mul_le_mul_of_nonneg_left y.2 (show 0 ≤ B^4 by positivity)
  have r := le_abs_self (A^4*V-B^4*W)
  have s := neg_le_abs (A^4*V-B^4*W)
  rw [abs_le]
  constructor <;> linarith only [a₀,a₁,b₀,b₁,r,s]

theorem apart (a : 0 ≤ A) (b : 0 ≤ B) (x : 0 ≤ X) (y : 0 ≤ Y)
    (l : 1 ≤ L) (u : 7*M^3 ≤ L*Y^3)
    (v : |V-X^4| ≤ 240*M^2) (w : |W-Y^4| ≤ 240*M^2)
    (cap : 480*(A^4+B^4)*L ≤ 7*B^3*M) (q : A*X ≠ B*Y) :
    7*B^3*M^3 ≤ 2*L*|A^4*V-B^4*W| := by
  have h := (quartic_separate (by positivity) (by positivity) q).trans (expanded a b v w)
  have e := mul_le_mul_of_nonneg_left h (by omega : 0 ≤ L)
  have f := mul_le_mul_of_nonneg_right cap (sq_nonneg M)
  have g := mul_le_mul_of_nonneg_left u (by positivity : 0 ≤ B^3)
  linarith only [e,f,g]

theorem coincide (_a : 0 ≤ A) (b : 0 ≤ B) (_x : 0 ≤ X) (y : 0 ≤ Y)
    (l : 1 ≤ L) (u : M ≤ L*Y) (n : M^2 ≤ L*Y^2)
    (v : V-X^4+58*X^2 ≤ E*X) (w : 0 ≤ W-Y^4+58*Y^2)
    (lt : B < A) (cap : A^3*E*L ≤ 29*(A^2-B^2)*B*M) (q : A*X=B*Y) :
    29*(A^2-B^2)*B^2*M^2 ≤ L*|A^4*V-B^4*W| := by
  have j : 0 ≤ A^2-B^2 := sub_nonneg.mpr (pow_le_pow_left₀ b lt.le _)
  have g := (cap.trans (mul_le_mul_of_nonneg_left u
    (show 0 ≤ 29*(A^2-B^2)*B by positivity)))
  have r : A^3*E ≤ 29*(A^2-B^2)*B*Y := by
    apply le_of_mul_le_mul_right _ (show 0 < L by omega)
    linarith only [g]
  have f := mul_le_mul_of_nonneg_right r (show 0 ≤ B*Y by positivity)
  rw [← q] at f
  have e : 29*(A^2-B^2)*B^2*Y^2 ≤ |A^4*V-B^4*W| := by
    refine le_trans ?_ (neg_le_abs _)
    have q₄ := congrArg (fun i : ℤ ↦ i^4) q
    have q₂ := congrArg (fun i : ℤ ↦ A^2*i^2) q
    have q₁ := congrArg (fun i : ℤ ↦ 29*(A^2-B^2)*B*Y*i) q
    linarith only [f,q₄,q₂,q₁,mul_le_mul_of_nonneg_left v (show 0 ≤ A^4 by positivity),
      mul_nonneg (show 0 ≤ B^4 by positivity) w]
  have u₁ := mul_le_mul_of_nonneg_left e (by omega : 0 ≤ L)
  have u₂ := mul_le_mul_of_nonneg_left n (show 0 ≤ 29*(A^2-B^2)*B^2 by positivity)
  linarith only [u₁,u₂]

end
end A366724.Rill
#print axioms A366724.Rill.quartic_separate
#print axioms A366724.Rill.weaken
#print axioms A366724.Rill.expanded
#print axioms A366724.Rill.apart
#print axioms A366724.Rill.coincide
end

/- RillPair -/
section
namespace A366724.Rill
open Finset 
noncomputable section

open Bend
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}

def delta (a b r s : ℕ) := (a:ℤ)^4*((r:ℤ)+1)-(b:ℤ)^4*((s:ℤ)+1)

def Fits (v K a b : ℕ) :=
  480*((a:ℤ)^4+(b:ℤ)^4)*(v+1:ℤ) ≤ 7*(b:ℤ)^3*K

def Holds (v K a b : ℕ) :=
  (a:ℤ)^3*slope v*(v+1:ℤ) ≤ 29*((a:ℤ)^2-(b:ℤ)^2)*b*K

theorem value_eq (a b r s : ℕ) :
    |(a:ℤ)^4*val r-(b:ℤ)^4*val s|=384*|delta a b r s| := by
  rw [show (a:ℤ)^4*val r-(b:ℤ)^4*val s=384*delta a b r s by unfold delta val;ring,
    abs_mul,abs_of_pos (show (0:ℤ)<384 by decide)]

theorem front (p : Cross.path v x m u) (e : K=u (v+1))
    (h : 2 ≤ v) (z : 1000*(v+1)^2 ≤ K)
    (ij : i<j) (jv : j ≤ v+1) (f : Fits v K a b)
    (q : (a:ℤ)*center (u i) ≠ b*center (u j)) :
    7*(b:ℤ)^3*K^3 ≤ 768*(v+1:ℤ)*|delta a b (x+i*m) (x+j*m)| := by
  have r := zoom z h p e (by omega) jv
  have w := (charge z).2
  have a₀ : 7*center (u j) ≤ 15*K := by
    have := (Cross.path_mono p jv le_rfl).trans_eq e.symm
    unfold center;omega
  have s (n : ℕ) : 0 ≤ center n := by unfold center;omega
  have y := (weaken (by omega) (s _) (by omega) r a₀).2.2
  have iv := ij.le.trans jv
  have t := residual z h (p i iv) ((Cross.path_mono p iv le_rfl).trans_eq e.symm)
  have v₀ := residual z h (p j jv) ((Cross.path_mono p jv le_rfl).trans_eq e.symm)
  have b₁ := apart (Nat.cast_nonneg a) (Nat.cast_nonneg b)
    (s _) (s _) (by omega) y t v₀ f q
  rw [value_eq] at b₁
  linarith only [b₁]

theorem back (p : Cross.path v x m u) (e : K=u (v+1))
    (h : 2 ≤ v) (z : 1000*(v+1)^2 ≤ K)
    (ij : i<j) (jv : j ≤ v+1) (lt : b<a) (f : Holds v K a b)
    (q : (a:ℤ)*center (u i)=b*center (u j)) :
    29*((a:ℤ)^2-(b:ℤ)^2)*b^2*K^2 ≤ 384*(v+1:ℤ)*|delta a b (x+i*m) (x+j*m)| := by
  have r := zoom z h p e (by omega) jv
  have w := (charge z).2
  have a₀ : 7*center (u j) ≤ 15*K := by
    have := (Cross.path_mono p jv le_rfl).trans_eq e.symm
    unfold center;omega
  have s (n : ℕ) : 0 ≤ center n := by unfold center;omega
  obtain ⟨c,d,_⟩ := weaken (by omega) (s _) (by omega) r a₀
  have v₀ := (bounds h (p i (ij.le.trans jv))).2
  have w₀ := (bounds h (p j jv)).1
  unfold residue at v₀ w₀
  have b₁ := coincide (Nat.cast_nonneg a) (Nat.cast_nonneg b) (s _) (s _) (by omega)
    c d v₀ w₀ (by exact_mod_cast lt) f q
  rw [value_eq] at b₁
  linarith only [b₁]

theorem none (p : Cross.path v x m u) (e : K=u (v+1))
    (h : 2 ≤ v) (z : 1000*(v+1)^2 ≤ K)
    (ij : i<j) (jv : j ≤ v+1) (pb : 0 < b) (lt : b<a)
    (f : Fits v K a b) (w : Holds v K a b) :
    delta a b (x+i*m) (x+j*m) ≠ 0 := by
  intro t
  have kp : 0<K := by have := (charge z).2;omega
  by_cases g : (a:ℤ)*center (u i)=b*center (u j)
  · have b₁ := back p e h z ij jv lt w g
    rw [t,abs_zero,mul_zero] at b₁
    have o : 0 < (a:ℤ)^2-(b:ℤ)^2 :=
      sub_pos.mpr (pow_lt_pow_left₀ (by exact_mod_cast lt) (by positivity) (by decide))
    exact (by positivity : (0:ℤ)<29*((a:ℤ)^2-(b:ℤ)^2)*b^2*K^2).not_ge b₁
  have b₁ := front p e h z ij jv f g
  rw [t,abs_zero,mul_zero] at b₁
  exact (by positivity : 0 < 7*(b:ℤ)^3*K^3).not_ge b₁

end
end A366724.Rill
#print axioms A366724.Rill.front
#print axioms A366724.Rill.back
#print axioms A366724.Rill.none
end

/- RillSize -/
section
namespace A366724.Rill
open Finset 
noncomputable section

open Bend
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}

theorem tall (h : 21 ≤ v) :
    50000*(v+1) ≤ 2^v ∧ 100*(v+1)^3 ≤ 2^v := by
  induction v,h using Nat.le_induction with
  | base => decide
  | succ v h ih =>
    have w := Nat.pow_le_pow_left (show 10*(v+1+1) ≤ 11*(v+1) by omega) 3
    rw [pow_succ 2 v]
    exact ⟨by omega,by linarith only [ih.2,w,Nat.zero_le ((v+1)^3)]⟩

theorem tall_enough (a : 1000000 ≤ K) (z : 5^v ≤ K^2) :
    50000*(v+1:ℤ) ≤ K ∧ slope v*(v+1:ℤ) ≤ K := by
  have h : 50000*(v+1) ≤ K ∧ 100*(v+1)^3 ≤ K := by
    rcases lt_trichotomy v 20 with s|rfl|s
    · have t := Nat.pow_le_pow_left (show v+1 ≤ 20 by omega) 3
      omega
    · have m : 1050000 ≤ K := by
        apply (Nat.pow_le_pow_iff_left (by decide : 2≠0)).mp
        exact (by decide : 1050000^2 ≤ (5:ℕ)^20).trans z
      omega
    have b : 2^v ≤ K := by
      apply (Nat.pow_le_pow_iff_left (by decide : 2≠0)).mp
      rw [← pow_mul,mul_comm v 2,pow_mul]
      exact (Nat.pow_le_pow_left (by decide : 2^2 ≤ 5) v).trans z
    exact ⟨(tall s).1.trans b,(tall s).2.trans b⟩
  have r : 50000*(v+1:ℤ) ≤ K := by exact_mod_cast h.1
  refine ⟨r,?_⟩
  rcases lt_or_ge v 7 with t|t
  · have u : slope v ≤ 50000 := by unfold slope;interval_cases v <;> norm_num
    exact (mul_le_mul_of_nonneg_right u (by positivity)).trans r
  have l : slope v ≤ 100*(v+1:ℤ)^2 := by
    unfold slope
    nlinarith only [show (7:ℤ) ≤ v by omega]
  have c : 100*(v+1:ℤ)^3 ≤ K := by exact_mod_cast h.2
  linarith only [mul_le_mul_of_nonneg_right l (by positivity : (0:ℤ) ≤ v+1),c]

def modest (a b : ℕ) := 480*(a^4+b^4) ≤ 350000*b^3

def narrow (a b : ℕ) := (a:ℤ)^3 ≤ 29*((a:ℤ)^2-(b:ℤ)^2)*b

theorem fits_of (a₀ : 1000000 ≤ K) (z : 5^v ≤ K^2) (h : modest a b) :
    Fits v K a b := by
  have w := (tall_enough a₀ z).1
  have l : 480*((a:ℤ)^4+(b:ℤ)^4) ≤ 350000*(b:ℤ)^3 := by unfold modest at h;exact_mod_cast h
  unfold Fits
  linarith only [mul_le_mul_of_nonneg_right l (by positivity : (0:ℤ) ≤ v+1),
    mul_le_mul_of_nonneg_right w (by positivity : 0 ≤ (b:ℤ)^3)]

theorem holds_of (a₀ : 1000000 ≤ K) (z : 5^v ≤ K^2) (h : narrow a b) :
    Holds v K a b := by
  have w := (tall_enough a₀ z).2
  unfold narrow at h
  unfold Holds
  linarith only [mul_le_mul_of_nonneg_left w (by positivity : 0 ≤ (a:ℤ)^3),
    mul_le_mul_of_nonneg_right h (Int.natCast_nonneg K)]

theorem diff_parity (p : a%2 ≠ b%2) (k l : ℕ) :
    (a:ℤ)*center k ≠ b*center l := by
  intro e
  unfold center at e
  have g : (a:ℤ)=b+2*(b*(l:ℤ)-a*(k:ℤ)) := by linarith only [e]
  omega

end
end A366724.Rill
#print axioms A366724.Rill.tall_enough
#print axioms A366724.Rill.fits_of
#print axioms A366724.Rill.holds_of
#print axioms A366724.Rill.diff_parity
end

/- RillGate -/
section
namespace A366724.Rill
open Finset 
noncomputable section

open Bend
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}

def separation (v x m K : ℕ) (u₀ : ℕ → ℕ) := ∀ i j a b : ℕ, i < j → j ≤ v+1 →
    Fits v K a b → ((a:ℤ)*center (u₀ i) ≠ b*center (u₀ j) →
    7*(b:ℤ)^3*K^3 ≤ 768*(v+1:ℤ)*|delta a b (x+i*m) (x+j*m)|) ∧
    (0<b → b<a → Holds v K a b → delta a b (x+i*m) (x+j*m) ≠ 0)

def powers (v x m : ℕ) := ∀ i j a b : ℕ, i < j → j ≤ v+1 →
    0 < b → b < a → modest a b →
    (a%2 ≠ b%2 ∨ narrow a b) → a^4*(x+i*m+1) ≠ b^4*(x+j*m+1)

theorem combine (p : Cross.path v x m u) (e : K=u (v+1)) (h : 2 ≤ v)
    (b₀ : 1000000 ≤ K) (z : 5^v ≤ K^2) : separation v x m K u := by
  intro i j a b t w f
  have g := margin b₀ z
  exact ⟨front p e h g t w f,fun pb lt s ↦ none p e h g t w pb lt f s⟩

theorem all_pairs (p : separation v x m K u)
    (b₀ : 1000000 ≤ K) (z : 5^v ≤ K^2) : powers v x m := by
  intro i j a b t w pb lt s h r
  have d : delta a b (x+i*m) (x+j*m)=0 := by
    apply sub_eq_zero.mpr
    exact_mod_cast r
  obtain ⟨f,k⟩ := p i j a b t w (fits_of b₀ z s)
  rcases h with h|h
  · have g := f (diff_parity h _ _)
    rw [d,abs_zero,mul_zero] at g
    have k₀ : 0 < K := by omega
    exact (by positivity : 0 < 7*(b:ℤ)^3*K^3).not_ge g
  exact k pb lt (holds_of b₀ z h) d

set_option maxHeartbeats 2000000 in
theorem all_neighbours : ∀ b : Fin 363, 0 < b.val →
    480*((b.val+1)^4+b.val^4) ≤ 350000*b.val^3 := by decide +kernel

theorem guard (p : separation v x m K u)
    (b₀ : 1000000 ≤ K) (z : 5^v ≤ K^2) (ij : i < j) (jv : j ≤ v+1)
    (pb : 1 ≤ b) (bu : b ≤ 362) :
    7*(b:ℤ)^3*K^3 ≤ 768*(v+1:ℤ)*|delta (b+1) b (x+i*m) (x+j*m)| := by
  have l : modest (b+1) b := all_neighbours ⟨b,by omega⟩ pb
  exact (p i j (b+1) b ij jv (fits_of b₀ z l)).1 (diff_parity (by omega) _ _)

theorem first_five (p : powers v x m) (ij : i < j) (jv : j ≤ v+1)
    (b₁ : 1 ≤ b) (lt : b<a) (a₀ : a≤5) :
    a^4*(x+i*m+1) ≠ b^4*(x+j*m+1) := by
  have f : ∀ a b : Fin 6, 0 < b.val → b.val < a.val →
      480*(a.val^4+b.val^4) ≤ 350000*b.val^3 ∧
      (a.val:ℤ)^3 ≤ 29*((a.val:ℤ)^2-(b.val:ℤ)^2)*b.val := by decide +kernel
  have s := f ⟨a,by omega⟩ ⟨b,by omega⟩ b₁ lt
  exact p i j a b ij jv b₁ lt s.1 (.inr s.2)

end
end A366724.Rill
#print axioms A366724.Rill.combine
#print axioms A366724.Rill.all_pairs
#print axioms A366724.Rill.guard
#print axioms A366724.Rill.first_five
end
