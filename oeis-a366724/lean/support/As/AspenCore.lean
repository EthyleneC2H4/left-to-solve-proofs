import CressCore

/- AspenPrime -/
section
namespace A366724.Aspen
open Finset Ample Glyph Fjord Cairn Larch
noncomputable section

variable {a b c d g h i j k m n p r s w z x : ℕ}

def primeFactors : List ℕ :=
  [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,
   89,97,101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,
   179,181,191,193,197,199,211,223,227,229,233,239,241,251]

set_option maxRecDepth 6000 in
theorem small_primes : ∀ a : Fin 256, Nat.Prime a.val → a.val∈primeFactors := by
  decide +kernel

def smallPrime (p : ℕ) := decide (2≤p ∧ p<65536) &&
  primeFactors.all fun i ↦ p%i != 0 || p < i^2

theorem prime (h : smallPrime p=true) : p.Prime ∧ p < 65536 := by
  obtain ⟨z,s⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨q,l⟩ := of_decide_eq_true z
  refine ⟨?_,l⟩
  by_contra v
  have a := Nat.minFac_sq_le_self (by omega) v
  have k := Nat.minFac_prime (show p ≠ 1 by omega)
  have y : p.minFac < 256 := by nlinarith
  have r := List.all_eq_true.mp s p.minFac (small_primes ⟨p.minFac,y⟩ k)
  simp [Nat.mod_eq_zero_of_dvd (Nat.minFac_dvd p),not_lt.mpr a] at r

def rd (a : ℕ) : Larch.Q :=
  ⟨a%65536,(a>>>16)%65536,(a>>>32)%65536,(a>>>48)%65536⟩

def verified (p w : ℕ) := decide (Larch.mul p ((power p 16 p).add ⟨0,p-1,0,0⟩)
    (rd (w>>>64))=Larch.norm p (rd w))

theorem fermat16 (h : p.Prime) (l : p < 65536) (v : R (x:ZMod p)=0)
    (t : verified p w=true) : x%p ∈ options p (rd w) := by
  apply from_norm h v
  unfold verified at t
  have e := of_decide_eq_true t
  rw [← e]
  exact zero_aux h v _ _ (val_power h.pos v 16 l)

end
end A366724.Aspen
#print axioms A366724.Aspen.small_primes
#print axioms A366724.Aspen.prime
#print axioms A366724.Aspen.fermat16
end

/- AspenCandidates -/
section
namespace A366724.Aspen
open Finset Ample Glyph Fjord Cairn Larch
noncomputable section

variable {a b c d g h i j k m n p r s w z x : ℕ}

open Chart
def pool (w d p : ℕ) :=
  (((options p (rd w)).filter (root p)).flatMap fun i ↦
    (List.range (d/p)).map fun j ↦ i+p*j).filter (root d)

theorem contain (e : smallPrime p=true) (u : p ∣ d) (q : verified p w=true)
    (t : x<d) (v : R (x:ℤ)%d=0) : x ∈ pool w d p := by
  obtain ⟨pp,lt⟩ := prime e
  have g := (Int.ofNat_dvd.mpr u).trans (Int.dvd_of_emod_eq_zero v)
  have y : R (↑(x%p:ℕ):ℤ)%p=0 := by
    rw [← (Fjord.modR (Fjord.cm x p)).eq]
    exact Int.emod_eq_zero_of_dvd g
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr g
  unfold R at z
  push_cast at z
  have h := fermat16 pp lt (x:=x) z q
  refine List.mem_filter.mpr ⟨List.mem_flatMap.mpr ⟨x%p,
    List.mem_filter.mpr ⟨h,yes_root y⟩,
    List.mem_map.mpr ⟨x/p,List.mem_range.mpr ?_,Nat.mod_add_div x p⟩⟩,yes_root v⟩
  rw [Nat.div_lt_iff_lt_mul pp.pos,Nat.div_mul_cancel u];exact t


def optionsAt (l : List ℕ) (d k : ℕ) : List (ℕ × ℕ) :=
  (l.filter (fit d k)).flatMap fun b ↦
    ((List.range 576).filter fun t ↦ slot (d%24) k t &&& column d b != 0).map (fun t ↦ (b,t))

theorem present (e : smallPrime p=true) (u : p ∣ d) (q : verified p w=true)
    (o : Odd d) (p₀ : d%3≠0) (e₁ : k ∈ ks)
    (b₀ : 10 ≤ b) (f : R (b:ℤ)=24*k*d*z^2) :
    (pool w d p).any (fit d k)=true ∧
    (b%d,b%576) ∈ optionsAt (pool w d p) d k := by
  have dp : 0 < d := by omega
  have v := Fjord.cm b d
  have h : R (↑(b%d:ℕ):ℤ)%d=0 := by
    rw [← (Fjord.modR v).eq,f]
    exact Int.emod_eq_zero_of_dvd (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  have b₁ := contain e u q (Nat.mod_lt _ dp) h
  obtain ⟨i,l,y⟩ := List.mem_flatMap.mp (ticket Chart.complete o p₀ e₁ b₀ f)
  obtain ⟨t,m,a⟩ := List.mem_map.mp y
  change (i,t)=(b%d,b%576) at a
  obtain ⟨rfl,rfl⟩ := Prod.mk.inj a
  have t := (List.mem_filter.mp l).2
  exact ⟨List.any_eq_true.mpr ⟨_,b₁,t⟩,List.mem_flatMap.mpr ⟨_,List.mem_filter.mpr
    ⟨b₁,t⟩,List.mem_map.mpr ⟨_,m,rfl⟩⟩⟩

end
end A366724.Aspen
#print axioms A366724.Aspen.contain
#print axioms A366724.Aspen.present
end

/- AspenSurvive -/
section
namespace A366724.Aspen
open Finset Ample Glyph Fjord Cairn Larch
noncomputable section

variable {a b c d g h i j k m n p r s w z x : ℕ}

open Joint Chart
def passes (d k : ℕ) (L : List ℕ) :=
  L.any (fit d k) && L.any (fit d (2*k)) &&
  (optionsAt L d k).any fun p ↦ (optionsAt L d (2*k)).any fun q ↦
    (List.range (12*k+1)).any (Cress.tighter d k p q)

theorem survives {P W : ℕ} (e₀ : smallPrime P=true)
    (v₀ : P ∣ d) (t₀ : verified P W=true)
    (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*(k*d)) (u : k ∈ units) (o : Odd d) (p : d%3≠0) :
    passes d k (pool W d P)=true := by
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
  obtain ⟨one,left⟩ := present (b:=b) (z:=z) e₀ v₀ t₀ o p t₁.1 l (by rw [m];ring)
  obtain ⟨two,right⟩ := present (b:=c) (z:=z) e₀ v₀ t₀ o p t₁.2 (by omega) (by rw [n];push_cast;ring)
  refine Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨one,two⟩,?_⟩
  refine List.any_eq_true.mpr ⟨_,left,List.any_eq_true.mpr ⟨_,right,List.any_eq_true.mpr
    ⟨a,List.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_of_dvd (by positivity) a₁)),?_⟩⟩⟩
  have dp : 0 < d := by have := Nat.odd_iff.mp o;omega
  unfold Cress.tighter
  dsimp only
  rw [(shift bc dp).gcd_eq]
  have v : (b:ℤ) ≡ (b%576:ℕ) [ZMOD (288:ℕ)] :=
    (cm b 576).of_dvd (by norm_num)
  have w : (c:ℤ) ≡ (c%576:ℕ) [ZMOD (288:ℕ)] :=
    (cm c 576).of_dvd (by norm_num)
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨Bool.and_eq_true_iff.mpr ⟨decide_eq_true ⟨a₂,a₁⟩,sign_pass o bc f₁ y f₂⟩,
    lattice_pass (Or.inl rfl) v w h f₁ y f₂⟩,refine_pass h e f₁ y f₂⟩,Cress.common l h e o u f₁ y f₂⟩

end
end A366724.Aspen
#print axioms A366724.Aspen.survives
end

/- AspenBlock -/
section
namespace A366724.Aspen
open Finset Ample Glyph Fjord Cairn Larch
noncomputable section

variable {a b c d g h i j k m n p r s w z x : ℕ}

def certifies (w n : ℕ) : Bool :=
  let p := w%65536
  let u := w>>>16
  let k := n.gcd 6
  let d := n/k
  decide (2 ≤ p ∧ p^2∣n) ||
    (smallPrime p && decide (p∣d) && verified p u && !(passes d k (pool u d p)))

theorem excludes (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) (a : certifies m n=true) : False := by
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
  have m₂ := z' 2 (by decide)
  have f := z' 3 (by decide)
  have e' : w=z^2*(k*d) := by rw [← eq,e]
  rcases Bool.or_eq_true_iff.mp a with y|y
  · obtain ⟨i,q⟩ := of_decide_eq_true y
    rw [sq] at q
    have := Nat.isUnit_iff.mp (u _ q);omega
  obtain ⟨y,o⟩ := Bool.and_eq_true_iff.mp y
  obtain ⟨y,t⟩ := Bool.and_eq_true_iff.mp y
  obtain ⟨y,p⟩ := Bool.and_eq_true_iff.mp y
  have w₁ := survives (d:=d) (k:=k) y (of_decide_eq_true p) t l h e' v
    (Nat.odd_iff.mpr (by omega)) (by omega)
  change (!passes d k (pool (m>>>16) d (m%65536)))=true at o
  rw [w₁] at o
  contradiction

def No (n : ℕ) := ∀ b c w z : ℕ, 10 ≤ b → Jade.hit b c w →
  w=z^2*n → Squarefree n → False

def Block (b e : ℕ) := ∀ n : ℕ, b ≤ n → n < e → No n

def slice (w b length : ℕ) : Bool :=
  (List.range length).all fun i ↦
    certifies ((w >>> (144*i))%2^144) (b+i)

theorem part (w b k : ℕ) (q : slice w b k=true) : Block b (b+k) := by
  intro n l r x c v z t h e u
  have a := List.all_eq_true.mp q (n-b) (List.mem_range.mpr (by omega))
  rw [Nat.add_sub_of_le l] at a
  exact excludes t h e u a

theorem concat {m n r : ℕ} (a : Block m n) (b : Block n r) : Block m r := by
  intro i l h
  rcases lt_or_ge i n with y|y
  · exact a i l y
  exact b i y h

end
end A366724.Aspen
#print axioms A366724.Aspen.excludes
#print axioms A366724.Aspen.part
#print axioms A366724.Aspen.concat
end
