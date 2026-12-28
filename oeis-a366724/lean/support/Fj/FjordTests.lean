import FjordCore

/- FjordChars -/
section
namespace A366724.Fjord
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn
variable {a b c d g h i j k m n r s t z w : ℕ}

theorem sq_sign {x : ℤ} (o : Odd d) (u : n ∣ d)
    (e : x ≡ (r:ℤ)*i^2 [ZMOD d]) : result ((r:ℤ)*x) n ≠ -1 := by
  have h : Odd n := by
    rw [Nat.odd_iff] at o ⊢
    have y : ¬2 ∣ n := fun s ↦ by have := s.trans u;omega
    omega
  intro k
  have q := result_eq h (q:=(r:ℤ)*x) (by omega)
  rw [q] at k
  apply ZMod.nonsquare_of_jacobiSym_eq_neg_one k
  refine ⟨(((r:ℤ)*i:ℤ):ZMod n),?_⟩
  rw [← Int.cast_mul,ZMod.intCast_eq_intCast_iff]
  have w : (r:ℤ)*x ≡ r*((r:ℤ)*i^2) [ZMOD d] := (Int.ModEq.refl _).mul e
  rw [show (r:ℤ)*i*(r*i)=r*(r*i^2) by ring]
  exact w.of_dvd (Int.ofNat_dvd.mpr u)

theorem mod_arc (u : (b:ℤ) ≡ a [ZMOD n]) (v : (c:ℤ) ≡ h [ZMOD n]) :
    arc b c ≡ arc a h [ZMOD n] := by
  have t := (u.add v).add (Int.ModEq.refl 1)
  exact ((((t.pow 3).sub ((Int.ModEq.refl 29).mul t)).add (Int.ModEq.refl 192))).add
    (t.mul ((v.sub u).pow 2))

def delta (d i j : ℕ) := j+d-i

theorem shift (p : b < c) (u : 0 < d) :
    delta d (b%d) (c%d) ≡ c-b [MOD d] := by
  apply Int.natCast_modEq_iff.mp
  have y := Nat.mod_lt b u
  rw [delta,Nat.cast_sub (by omega),Nat.cast_add,Nat.cast_sub p.le]
  have s : (d:ℤ) ≡ 0 [ZMOD d] := by simp [Int.ModEq]
  have w := (((cm c d).symm.add s).sub (cm b d).symm)
  rwa [add_zero] at w

def signs (d i j r s : ℕ) : Bool :=
  let h := (delta d i j).gcd d
  result ((r:ℤ)*(delta d i j)) (d/h) != -1 &&
  result ((s:ℤ)*arc i j) h != -1 &&
  result ((s:ℤ)*arc i j) (Nat.gcd 19 h) != -1

theorem sign_pass (o : Odd d) (p : b < c)
    (e : c-b=r*i^2) (t : (g:ℤ)=arc b c) (f : g=s*j^2) :
    signs d (b%d) (c%d) r s=true := by
  have dp : 0 < d := by have := Nat.odd_iff.mp o;omega
  have q := Int.natCast_modEq_iff.mpr (shift p dp)
  rw [e] at q
  push_cast at q
  have a := (mod_arc (cm b d) (cm c d)).symm
  rw [← t,f] at a
  push_cast at a
  have u := Nat.gcd_dvd_right (delta d (b%d) (c%d)) d
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨bne_iff_ne.mpr (sq_sign o (Nat.div_dvd_of_dvd u) q),
      bne_iff_ne.mpr (sq_sign o u a)⟩,bne_iff_ne.mpr
      (sq_sign o ((Nat.gcd_dvd_right 19 _).trans u) a)⟩

end
end A366724.Fjord
#print axioms A366724.Fjord.sq_sign
#print axioms A366724.Fjord.mod_arc
#print axioms A366724.Fjord.shift
#print axioms A366724.Fjord.sign_pass
end

/- FjordLast -/
section
namespace A366724.Fjord
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn
variable {a b c d g h i j k m n r s t z w : ℕ}

theorem deny (h : Jade.hit b c w) (e : w=z^2*1823) (p : c%3=2)
    (u : c%1823=113) (v : c%128=48 ∨ c%128=80) : False := by
  have y := h.2.2.2
  rw [e] at y
  push_cast at y
  let x := c/16
  have h₁ : c=16*x := by
    have l : c%16=0 := by
      rw [← Nat.mod_mod_of_dvd c (show 16 ∣ 128 by decide)]
      rcases v with a|a <;> rw [a]
    exact (Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero l)).symm
  have h₂ : x%8=3 ∨ x%8=5 := by
    rw [show x%8=c%128/16 from (Nat.mod_mul_right_div_self c 16 8).symm]
    rcases v with a|a <;> rw [a] <;> decide
  have h₃ : x%3=2 := by rw [h₁,Nat.mul_mod] at p;simpa using p
  have r : x%14584=7413 ∨ x%14584=11059 := by
    rcases v with a|a
    · right
      change x ≡ 11059 [MOD 14584]
      exact Nat.ModEq.mul_left_cancel' (c:=16) (by decide)
        (by rw [← h₁];exact (Nat.modEq_and_modEq_iff_modEq_mul
          (show Nat.Coprime 128 1823 by decide)).mp ⟨a,u⟩)
    left
    change x ≡ 7413 [MOD 14584]
    exact Nat.ModEq.mul_left_cancel' (c:=16) (by decide)
      (by rw [← h₁];exact (Nat.modEq_and_modEq_iff_modEq_mul
        (show Nat.Coprime 128 1823 by decide)).mp ⟨a,u⟩)
  clear u v p
  have f : (c:ℤ) ∣ R (c:ℤ)+96 := by
    exact ⟨(c:ℤ)^3+2*c^2-13*c+82,by unfold R;ring⟩
  have l : (x:ℤ) ∣ (c:ℤ) := by exact_mod_cast (show x ∣ c by rw [h₁];exact dvd_mul_left _ _)
  have a : (x:ℤ) ∣ (48*1823*(z:ℤ))^2-(-3646)*48^2 := by
    rw [show (48*1823*(z:ℤ))^2-(-3646)*48^2=48*1823*(R (c:ℤ)+96) by rw [y];ring]
    exact l.trans (dvd_mul_of_dvd_right f _)
  have t := permitted (by omega) (by omega) (by omega) a (by decide)
  rw [Int.toNat_natCast,jacobiSym.mod_right _ (Nat.odd_iff.mpr (by omega)),
    show 4*Int.natAbs (-3646)=14584 by decide] at t
  apply t
  rcases r with r|r <;> rw [r] <;> norm_num

end
end A366724.Fjord
#print axioms A366724.Fjord.deny
end

/- FjordSquares -/
section
namespace A366724.Fjord
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn
variable {a b c d g h i j k m n r s t z w : ℕ}

def tiles (n : ℕ) : List ℕ :=
  if n=288 then [0,1,4,9,16,25,36,49,64,73,81,97,100,112,121,144,145,153,160,169,193,196,208,217,225,241,256,265] else [0,1,4,9,16,17,25,33,36,41,49,57,64,65,68,73,81,89,97,100,105,113,121,129,132,137,144,145,153,161,164,169,177,185,193,196,201,209,217,225,228,233,241,249]

set_option maxRecDepth 16000 in
set_option maxHeartbeats 2100000 in
theorem tiles_288 : ∀ i : Fin 288, i.val^2%288 ∈ tiles 288 := by decide +kernel

set_option maxRecDepth 16000 in
set_option maxHeartbeats 2100000 in
theorem tiles_256 : ∀ i : Fin 256, i.val^2%256 ∈ tiles 256 := by decide +kernel

theorem tiled (h : n=288 ∨ n=256) (i : ℕ) : i^2%n ∈ tiles n := by
  have e : i^2%n=(i%n)^2%n := (show i ≡ i%n [MOD n] from
    Int.natCast_modEq_iff.mp (cm _ _)).pow 2
  rw [e]
  rcases h with rfl|rfl
  · exact tiles_288 ⟨_,Nat.mod_lt _ (by decide)⟩
  exact tiles_256 ⟨_,Nat.mod_lt _ (by decide)⟩

def qr (n r : ℕ) (x : ℤ) :=
  (tiles n).any fun t ↦ (r*t)%n == (x%n).toNat

theorem qr_pass {x : ℤ} (h : n=288 ∨ n=256) (e : x ≡ (r:ℤ)*i^2 [ZMOD n]) :
    qr n r x=true := by
  apply List.any_eq_true.mpr
  refine ⟨i^2%n,tiled h i,beq_iff_eq.mpr ?_⟩
  have p := (cm (i^2) n).symm
  rw [e.eq]
  rw [Nat.cast_pow] at p
  have u := ((Int.ModEq.refl (r:ℤ)).mul p).eq
  rw [← u,← Nat.cast_mul,← Int.natCast_mod,Int.toNat_natCast]

end
end A366724.Fjord
#print axioms A366724.Fjord.tiled
#print axioms A366724.Fjord.qr_pass
end

/- FjordLattice -/
section
namespace A366724.Fjord
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn
variable {a b c d g h i j k m n r s t z w : ℕ}

def lattice (n r s x y : ℕ) : Bool :=
  R (y:ℤ)%n == (2*R (x:ℤ))%n && qr n r ((y:ℤ)-x) && qr n s (arc x y)

theorem lattice_pass {x y : ℕ} (v : n=288 ∨ n=256)
    (u : (b:ℤ) ≡ x [ZMOD n]) (p : (c:ℤ) ≡ y [ZMOD n])
    (f : Jade.hit b c w) (e : c-b=r*i^2)
    (t : (g:ℤ)=arc b c) (q : g=s*j^2) : lattice n r s x y=true := by
  have l := f.2.1
  have a : R (c:ℤ)=2*R (b:ℤ) := by rw [f.2.2.1,f.2.2.2];ring
  have k := (modR p).symm
  rw [a] at k
  have m := (p.sub u).symm
  rw [← Nat.cast_sub l.le,e] at m
  push_cast at m
  have z := (mod_arc u p).symm
  rw [← t,q] at z
  push_cast at z
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨beq_iff_eq.mpr (k.trans ((Int.ModEq.refl _).mul (modR u))).eq,qr_pass v m⟩,qr_pass v z⟩

def lifts (b : ℕ) := (List.range 4).map fun i ↦ (b%64)+64*i

theorem lift_mem (b : ℕ) : b%256 ∈ lifts (b%576) := by
  apply List.mem_map.mpr
  refine ⟨b%256/64,List.mem_range.mpr (by omega),?_⟩
  rw [Nat.mod_mod_of_dvd b (show 64 ∣ 576 by decide),
    ← Nat.mod_mod_of_dvd b (show 64 ∣ 256 by decide),Nat.mod_add_div]

def refineAt (d k r s j x y : ℕ) : Bool :=
  (lifts x).any fun v ↦ (lifts y).any fun u ↦
    lattice 256 r s v u &&
    !(d==1823 && k==1 && j==113 && y%3==2 && (u%128==48 || u%128==80))

theorem refine_pass (f : Jade.hit b c w) (a : w=z^2*(k*d))
    (e : c-b=r*i^2) (t : (g:ℤ)=arc b c) (q : g=s*j^2) :
    refineAt d k r s (c%d) (b%576) (c%576)=true := by
  refine List.any_eq_true.mpr ⟨_,lift_mem b,List.any_eq_true.mpr ⟨_,lift_mem c,
    Bool.and_eq_true_iff.mpr ⟨lattice_pass (Or.inr rfl) (cm b 256) (cm c 256) f e t q,?_⟩⟩⟩
  rw [Nat.mod_mod_of_dvd c (show 3 ∣ 576 by decide),
    Nat.mod_mod_of_dvd c (show 128 ∣ 256 by decide)]
  rw [Bool.not_eq_true']
  apply Bool.eq_false_iff.mpr
  intro r
  simp only [Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq] at r
  obtain ⟨⟨⟨⟨rfl,rfl⟩,p⟩,s⟩,v⟩ := r
  rw [one_mul] at a
  exact deny f a s p v

end
end A366724.Fjord
#print axioms A366724.Fjord.lattice_pass
#print axioms A366724.Fjord.lift_mem
#print axioms A366724.Fjord.refine_pass
end
