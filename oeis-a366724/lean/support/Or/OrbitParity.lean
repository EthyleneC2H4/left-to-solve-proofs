import OrbitConstraints
import MeasureDone

namespace A366724.Bay.Orbit
open WeierstrassCurve WeierstrassCurve.Affine MW

variable {x y z t : ℚ} {i j a b : ℤ}

theorem equal (f : word i j=word a b) : i=a ∧ j=b := independent f

theorem sum (i j a b : ℤ) : word i j+word a b=word (i+a) (j+b) := by
  rw [word,word,word,add_zsmul,add_zsmul];abel

theorem twice_even {S : W.Point} (e : word i j=S+S) : 2 ∣ i+j := by
  obtain ⟨r,s,g⟩ := generates examined S
  change S=word r s at g
  rw [g,sum] at e
  obtain ⟨u,v⟩ := equal e
  omega

theorem same_parity (p : y^2=cubic x) (q : t^2=cubic z)
    (g : pt p=word i j) (h : pt q=word a b) (u : Chord.related x z) :
    2 ∣ i+j+(a+b) := by
  by_cases k : x=z
  · rcases same (A:=pt p) (B:=pt q) k with v|v
    · rw [g,h] at v
      obtain ⟨d,e⟩ := equal v
      omega
    have w : word i j+word a b=0+0 := by rw [← g,← h,v,neg_add_cancel,zero_add]
    rw [sum] at w
    have r := twice_even w
    omega
  obtain ⟨X,Y,f,d⟩ := Chord.bisect p q k u
  obtain ⟨S,_,l⟩ := MW.double (A:=pt p+pt q) f (by rwa [addition p q k])
  rw [g,h,sum] at l
  have r := twice_even l
  omega

theorem parity (p : y^2=cubic x) (g : pt p=word i j) :
    3 ∣ indexG x ↔ ¬ 2 ∣ i+j := by
  obtain ⟨k,u,v⟩ := full_classes p
  unfold Kind at u
  have z : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases z with rfl|rfl|rfl|rfl
  · obtain ⟨X,Y,f,d⟩ := Chord.from_zero v
    obtain ⟨S,_,l⟩ := MW.double (A:=pt p) f d
    rw [g] at l
    have r := twice_even l
    omega
  · have r := same_parity p first g (a:=1) (b:=0) (by simp [word,A]) (MW.relatedA v)
    omega
  · have r := same_parity p second g (a:=0) (b:=1) (by simp [word,B]) (MW.relatedB v)
    omega
  have r := same_parity p third g (a:=1) (b:= -1)
      (by change C=_;rw [← subtract,sub_eq_add_neg];simp [word]) (MW.relatedC v)
  omega

theorem actual_odd {x m : ℤ} (e : plane x m=0) (s : 6 ≤ m)
    (g : point e s=word i j) (u : ¬ (4:ℤ) ∣ x) : ¬ 2 ∣ i+j := by
  have a := (project e s).1.ne'
  obtain ⟨P,v,k⟩ := model (image e a)
  have r := P.index
  rw [v,sub_add_cancel] at r
  have n : (den x m:ℚ) ≠ 0 := by exact_mod_cast a
  have l : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have z : num x m*P.v=P.u*den x m := by exact_mod_cast (div_eq_div_iff n l).mp r
  have j0 : den x m*(P.u+214*P.v)=24*line x m*P.v := by
    rw [← shift_eq]
    linear_combination -z
  apply (parity (image e a) g).mp
  rw [← k,triple j0]
  exact fun b ↦ u ((all_integers examined e).mp b)

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.parity
#print axioms A366724.Bay.Orbit.actual_odd
