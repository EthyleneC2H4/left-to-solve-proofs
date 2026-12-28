import HavenCore
import FjordTests

/- HavenLift -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

variable {e x y : ℕ}

def constr (d k h e x y : ℕ) :=
  roll 128 h (arc x y) &&
  roll 128 (e*(d%8)) ((y:ℤ)-x) &&
  roll 128 (24*k*(d%8)) (R (x:ℤ))

theorem constr_ok (o : Odd d) (f : Jade.hit b c w) (a : w=z^2*(k*d))
    (u : arc b c=(↑(h*j^2:ℕ):ℤ)) (m : c-b=e*d*i^2)
    (l : (b:ℤ) ≡ x [ZMOD (128:ℕ)]) (r : (c:ℤ) ≡ y [ZMOD (128:ℕ)]) :
    constr (d%24) k h e x y=true := by
  have v := (mod_arc l r).symm
  rw [u] at v
  push_cast at v
  have t := (r.sub l).symm
  rw [← Nat.cast_sub f.2.1.le,m] at t
  push_cast at t
  have p := (modR l).symm
  rw [f.2.2.1,a] at p
  push_cast at p
  obtain ⟨w',q⟩ := limit128 o
  unfold constr
  rw [Nat.mod_mod_of_dvd d (show 8 ∣ 24 by decide)]
  refine Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨roll_pass (by decide) v,roll_pass (i:=w'*i) (by decide) ?_⟩,
      roll_pass (i:=w'*z) (by decide) ?_⟩
  · rw [Nat.cast_mul (m:=e),Nat.cast_mul (m:=w'),mul_pow,mul_assoc,
      ← mul_assoc (↑(d%8:ℕ):ℤ),← mul_assoc]
    exact t.trans ((q.mul_left e).mul_right _)
  push_cast
  rw [mul_pow,show (24:ℤ)*k*(d%8)*(w'^2*z^2)=24*(z^2*(k*((d%8)*w'^2))) by ring]
  exact p.trans (((q.mul_left k).mul_left _).mul_left _)

theorem place {n : ℕ} (f : Jade.hit b c w) (l : (b:ℤ) ≡ x [ZMOD n])
    (r : (c:ℤ) ≡ y [ZMOD n]) : R (y:ℤ)%n=(2*R (x:ℤ))%n := by
  have a : R (c:ℤ)=2*R (b:ℤ) := by rw [f.2.2.1,f.2.2.2];ring
  have k := (modR r).symm
  rw [a] at k
  exact k.trans ((Int.ModEq.refl _).mul (modR l))

end
end A366724.Haven
#print axioms A366724.Haven.constr_ok
#print axioms A366724.Haven.place
end

/- HavenRooms -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}
variable {e x y B : ℕ}

def size (d k h : ℕ) := if k=2 ∧ h=6 ∧ d%8=5 then 216 else 48
def rooms (B x : ℕ) := (List.range (B/24)).map fun i ↦ x+576*i

theorem room (P : B=48 ∨ B=216) (b : ℕ) :
    b%(24*B) ∈ rooms B (b%576) := by
  apply List.mem_map.mpr
  refine ⟨b%(24*B)/576,List.mem_range.mpr ?_,?_⟩
  · rcases P with rfl|rfl <;> norm_num <;> omega
  rw [← Nat.mod_mod_of_dvd b (show 576 ∣ 24*B by rcases P with rfl|rfl <;> decide),
      Nat.mod_add_div]

def detail (d k h e x y : ℕ) :=
  let B := size d k h
  (rooms B x).any fun b ↦ (rooms B y).any fun c ↦
    R (c:ℤ)%(24*B:ℕ) == (2*R (b:ℤ))%(24*B:ℕ) &&
    (B != 48 || constr d k h e b c) && together B d k b c

theorem detail_ok (l : 10 ≤ b) (o : Odd d) (p : d%3≠0) (v : k ∈ units)
    (f : Jade.hit b c w) (a : w=z^2*(k*d))
    (u : arc b c=(↑(h*j^2:ℕ):ℤ)) (m : c-b=e*d*i^2) :
    detail (d%24) k h e (b%576) (c%576)=true := by
  let B := size (d%24) k h
  have P : B=48 ∨ B=216 := by unfold B size;split <;> simp
  have t := cm b (24*B)
  have r := cm c (24*B)
  have y : d ∣ c-b := by rw [m];exact dvd_mul_of_dvd_left (dvd_mul_left _ _) _
  refine List.any_eq_true.mpr ⟨_,room P b,List.any_eq_true.mpr ⟨_,room P c,
    Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨beq_iff_eq.mpr (place f t r),?_⟩,high P l f a v o p y t r⟩⟩⟩
  by_cases g : B=48
  · have q : ((128:ℕ):ℤ) ∣ (↑(24*B:ℕ):ℤ) := by rw [g];decide
    exact Bool.or_eq_true_iff.mpr (.inr (constr_ok o f a u m (t.of_dvd q) (r.of_dvd q)))
  exact Bool.or_eq_true_iff.mpr (.inl (bne_iff_ne.mpr g))

def finer (d k h e x y : ℕ) :=
  roll 24 (e*d) ((y:ℤ)-x) && roll 576 h (arc x y) && detail d k h e x y

theorem finer_ok (l : 10 ≤ b) (o : Odd d) (p : d%3≠0) (v : k ∈ units)
    (f : Jade.hit b c w) (a : w=z^2*(k*d))
    (u : arc b c=(↑(h*j^2:ℕ):ℤ)) (m : c-b=e*d*i^2) :
    finer (d%24) k h e (b%576) (c%576)=true := by
  have t := cm b 576
  have r := cm c 576
  have z' := (mod_arc t r).symm
  rw [u,Nat.cast_mul,Nat.cast_pow] at z'
  have q := (r.sub t).symm.of_dvd (show ((24:ℕ):ℤ) ∣ ((576:ℕ):ℤ) by decide)
  rw [← Nat.cast_sub f.2.1.le,m,Nat.cast_mul,Nat.cast_mul,Nat.cast_pow] at q
  refine Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨roll_pass (i:=i) (by decide) ?_,roll_pass (by decide) z'⟩,
    detail_ok l o p v f a u m⟩
  rw [Nat.cast_mul]
  exact q.trans (((cm d 24).mul_left e).mul_right _)

end
end A366724.Haven
#print axioms A366724.Haven.room
#print axioms A366724.Haven.detail_ok
#print axioms A366724.Haven.finer_ok
end

/- HavenAssess -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}
variable {e x y B : ℕ}

def profile (d k h e : ℕ) : Prop :=
  (k=1 ∧ (h=2 ∧ e=6 ∨ h=3 ∧ e=1) ∧ d%8=7) ∨
  (k=1 ∧ (h=6 ∧ e=2 ∨ h=3 ∧ e=1) ∧ d%8=3) ∨
  (k=3 ∧ h=2 ∧ e=2 ∧ d%8=5)
instance (d k h e : ℕ) : Decidable (profile d k h e) := by unfold profile;infer_instance

def pool (d k : ℕ) := (List.range 576).filter (choices d k)

def compareAt (d k x y : ℕ) :=
  (slot d k x &&& slot d (2*k) y == 0) ||
  (R (y:ℤ)%576 != (2*R (x:ℤ))%576) ||
  (units.all fun h ↦ units.all fun e ↦
    scale h e != k || decide (profile d k h e) || !(finer d k h e x y))

def certify (d k : ℕ) := (pool d k).all fun x ↦ (pool d (2*k)).all (compareAt d k x)

def All := ∀ d ∈ keys, ∀ k ∈ units, certify d k=true

theorem pool_mem (e : R (b:ℤ)=24*k*d*z^2) : b%576 ∈ pool (d%24) k :=
  List.mem_filter.mpr ⟨List.mem_range.mpr (Nat.mod_lt _ (by decide)),can e⟩

theorem impose (A : All) (l : 10 ≤ b) (o : Odd d) (p : d%3≠0) (s : Squarefree d)
    (v : h ∈ units) (q : e ∈ units)
    (f : Jade.hit b c w) (u : arc b c=(↑(h*j^2:ℕ):ℤ)) (m : c-b=e*d*i^2) :
    profile (d%24) (scale h e) h e := by
  let k := scale h e
  have a : k ∈ units := (indices h v e q).1
  obtain ⟨w',z⟩ := shape f v q o p s u m
  have x : R (b:ℤ)=24*k*d*w'^2 := by rw [f.2.2.1,z];unfold k;push_cast;ring
  have y : R (c:ℤ)=24*(↑(2*k:ℕ))*d*w'^2 := by rw [f.2.2.2,z];unfold k;push_cast;ring
  have t := List.all_eq_true.mp (List.all_eq_true.mp
    (A _ (key o p) _ a) _ (pool_mem x)) _ (pool_mem y)
  have r := shared l f z a o p (by rw [m];exact dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  have w := place f (cm b 576) (cm c 576)
  rw [Nat.cast_ofNat] at w
  unfold compareAt at t
  rw [beq_eq_false_iff_ne.mpr r,w,bne_self_eq_false,Bool.false_or,Bool.false_or] at t
  have j := List.all_eq_true.mp (List.all_eq_true.mp t h v) e q
  rw [finer_ok l o p a f z u m,Bool.not_true,Bool.or_false,
    show k=scale h e from rfl,bne_self_eq_false,Bool.false_or] at j
  exact of_decide_eq_true j

end
end A366724.Haven
#print axioms A366724.Haven.pool_mem
#print axioms A366724.Haven.impose
end


