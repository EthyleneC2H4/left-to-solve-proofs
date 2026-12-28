import CairnEngine

/- FjordTicket -/
section
namespace A366724.Fjord
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn
variable {a b c d g h i j k m n r s t z w : ℕ}

def pts (d k : ℕ) : List (ℕ × ℕ) :=
  ((Cairn.roots d).filter (fit d k)).flatMap fun b ↦
    ((List.range 576).filter fun t ↦ slot (d%24) k t &&& column d b != 0).map (fun t ↦ (b,t))

theorem cm (x m : ℕ) : (x:ℤ) ≡ (x%m:ℕ) [ZMOD m] := by
  change (x:ℤ)%m=((x%m:ℕ):ℤ)%m
  rw [Int.natCast_mod,Int.emod_emod]

theorem modR {x y M : ℤ} (s : x ≡ y [ZMOD M]) : R x ≡ R y [ZMOD M] :=
  ((((s.pow 4).add ((Int.ModEq.refl 2).mul (s.pow 3))).sub
    ((Int.ModEq.refl 13).mul (s.pow 2))).add ((Int.ModEq.refl 82).mul s)).sub (Int.ModEq.refl 96)

theorem ticket (q : Chart.Cache) (o : Odd d) (p : d%3≠0) (e₁ : k ∈ ks)
    (l : 10 ≤ b) (e : R (b:ℤ)=24*k*d*z^2) : (b%d,b%576) ∈ pts d k := by
  have dp : 0 < d := by omega
  have u : (b:ℤ) ≡ (b%576:ℕ) [ZMOD 576] := cm b 576
  have v := cm b d
  have ll : (10:ℤ) ≤ b := by exact_mod_cast l
  have m : R ((b%d:ℕ):ℤ)%d=0 := by
    rw [show R ((b%d:ℕ):ℤ)%d=R (b:ℤ)%d from modR v.symm,e]
    exact Int.emod_eq_zero_of_dvd (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  have f : fit d k (b%d)=true := by
    unfold fit
    rw [← q _ (key o p) _ e₁]
    exact bne_iff_ne.mpr (visible o e₁ ll e v)
  have yes : choices (d%24) k (b%576)=true := by
    rw [choice_mod]
    have w := check_choices (d:=1) (k:=k*d) (x:=b) (y:=z) (n:=b%576)
      (by rwa [Nat.cast_one,mul_one]) (by push_cast;rw [e];ring)
    simpa only [choices,mul_one,mul_assoc] using w
  refine List.mem_flatMap.mpr ⟨b%d,List.mem_filter.mpr
    ⟨List.mem_filter.mpr ⟨List.mem_range.mpr (Nat.mod_lt _ dp),yes_root m⟩,f⟩,
    List.mem_map.mpr ⟨b%576,List.mem_filter.mpr
      ⟨List.mem_range.mpr (Nat.mod_lt _ (by decide)),bne_iff_ne.mpr ?_⟩,rfl⟩⟩
  obtain ⟨a,y,n⟩ := overlap _ _ (match_at o e₁ ll e (b%576) u v)
  intro h
  have r : (slot (d%24) k (b%576) &&& column d (b%d)).testBit a=true := by
    rw [Nat.testBit_and,slot,yes,if_pos rfl,column,y,n];rfl
  rw [h] at r
  simp at r

end
end A366724.Fjord
#print axioms A366724.Fjord.cm
#print axioms A366724.Fjord.modR
#print axioms A366724.Fjord.ticket
end

/- FjordExtract -/
section
namespace A366724.Fjord
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn
variable {a b c d g h i j k m n r s t z w : ℕ}

def arc (b c : ℕ) := chord ((b:ℤ)+c+1) ((c:ℤ)-b)

theorem extract (x : Jade.hit b c w) :
    ∃ g : ℕ, (g:ℤ)=arc b c ∧ (c-b).gcd g ∣ 4 ∧ Split (c-b) g w := by
  obtain ⟨_,bc,e,v⟩ := x
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le bc.le
  rw [Nat.cast_add] at v
  have p : 0 < m := by omega
  let t := m+2*b+1
  have a : quartic ((t:ℤ)-m)=16*R (b:ℤ) := by
    rw [show (t:ℤ)-m=2*b+1 by unfold t;omega,Jade.quartic_eq]
  have y : pair t m := by
    unfold pair
    rw [a,show (t:ℤ)+m=2*((b:ℤ)+m)+1 by unfold t;omega,Jade.quartic_eq,v,e]
    ring
  have j : (m:ℤ)*chord (t:ℤ) m=48*w := by linarith only [a,factor y,e]
  have h : 0 ≤ chord (t:ℤ) m := by
    apply nonneg_of_mul_nonneg_right _ (by exact_mod_cast p : (0:ℤ)<m)
    rw [j]
    positivity
  let g := (chord (t:ℤ) m).toNat
  have d : (g:ℤ)=chord (t:ℤ) m := Int.toNat_of_nonneg h
  have u : m.gcd g ∣ 4 := by
    have k := joint y
    rwa [← d,Int.gcd_natCast_natCast] at k
  rw [← d] at j
  rw [Nat.add_sub_cancel_left]
  refine ⟨g,?_,u,prepare (t:=t) u (by unfold t;omega) d (by exact_mod_cast j)⟩
  rw [d,arc]
  unfold t
  congr 1 <;> omega

theorem decompose (p : 0 < n) (f : b.Coprime c) (e : b*c=n*z^2) :
    ∃ i j u v : ℕ, i*j=n ∧ b=i*u^2 ∧ c=j*v^2 := by
  obtain ⟨i,j,hi,hj,a⟩ := Nat.dvd_mul.mp (show n ∣ b*c by rw [e];exact dvd_mul_right _ _)
  have co := f
  obtain ⟨x,rfl⟩ := hi
  obtain ⟨y,rfl⟩ := hj
  have eq : x*y=z^2 := by
    apply Nat.eq_of_mul_eq_mul_left p
    rw [← e,← a];ring
  obtain ⟨u,v,ux,vy⟩ := power_parts (co.of_dvd (dvd_mul_left _ _) (dvd_mul_left _ _)) eq
  exact ⟨i,j,u,v,a,by rw [ux],by rw [vy]⟩

end
end A366724.Fjord
#print axioms A366724.Fjord.extract
#print axioms A366724.Fjord.decompose
end

/- FjordFactors -/
section
namespace A366724.Fjord
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn
variable {a b c d g h i j k m n r s t z w : ℕ}

theorem factors (kp : 0 < k) (dp : 0 < d)
    (e : w=z^2*(k*d)) (x : Split m g w) :
    ∃ r s i j : ℕ, r*s=48*k*d ∧ r ∣ 12*k*d ∧ m=r*i^2 ∧ g=s*j^2 := by
  obtain ⟨A,B,U,V,p,a,b,c,co,t⟩ := x
  have y : U*V=3*k*d*z^2 := by rw [t,e];ring
  obtain ⟨r,s,i,j,rs,ri,sj⟩ := decompose (by positivity) co y
  refine ⟨A*r,B*s,i,j,?_,?_,by rw [b,ri,mul_assoc],by rw [c,sj,mul_assoc]⟩
  · rw [mul_mul_mul_comm A r B s,p,rs];ring
  have l : A ∣ 4 := by rcases a with rfl|rfl|rfl <;> decide
  have h := mul_dvd_mul l (dvd_mul_right r s)
  rwa [rs,show 4*(3*k*d)=12*k*d by ring] at h

theorem select (kp : 0 < k) (o : Odd d) (q : m.gcd g ∣ 4)
    (e : w=z^2*(k*d)) (x : Split m g w) :
    ∃ l i j : ℕ, l ∣ 12*k ∧ 0 < l ∧ m=(m.gcd d*l)*i^2 ∧ g=(48*k*d/(m.gcd d*l))*j^2 := by
  have dp : 0 < d := by have := Nat.odd_iff.mp o;omega
  obtain ⟨r,s,i,j,rs,rd,ri,sj⟩ := factors kp dp e x
  have p := Nat.gcd_dvd_right m d
  have f := Nat.gcd_dvd_left m d
  have co : (m.gcd d).Coprime s := strip q f ⟨j^2,sj⟩ (Or.inl (fun a ↦ by
    have := a.trans p
    have := Nat.odd_iff.mp o
    omega))
  have hr : m.gcd d ∣ r := co.dvd_of_dvd_mul_right (by rw [rs];exact p.trans (dvd_mul_left _ _))
  have hp : 0 < m.gcd d := Nat.gcd_pos_of_pos_right _ dp
  have hm : r ∣ m := ⟨i^2,ri⟩
  have u := Nat.dvd_gcd (hm.trans (dvd_mul_left m (12*k))) rd
  rw [Nat.gcd_mul_left,mul_comm (12*k)] at u
  have pr : 0 < r := Nat.pos_of_dvd_of_pos rd (by positivity)
  obtain ⟨l,rfl⟩ := hr
  refine ⟨l,i,j,(Nat.mul_dvd_mul_iff_left hp).mp u,?_,ri,?_⟩
  · exact Nat.pos_of_mul_pos_left pr
  rw [← rs,Nat.mul_div_cancel_left _ pr,sj]

end
end A366724.Fjord
#print axioms A366724.Fjord.factors
#print axioms A366724.Fjord.select
end
