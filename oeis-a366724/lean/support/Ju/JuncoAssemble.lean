import JuncoFacts
import JuncoRowsA
import JuncoRowsB
import JuncoRowsC
import JuncoRowsD
import JuncoRowsE

namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}

theorem bit0 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab0 t n) (Nat.mod (Nat.add (Nat.mul z 30268) 23323) 46189)).testBit j=true := by
  rw [test_right]
  simp only [tab0,Nat.testBit_and,Bool.and_eq_true,and_assoc]
  have f : M*30268%46189 = 1 := by decide
  have r : (K*30268+23323)%46189=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT11,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT13,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT17,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT19⟩

theorem bit1 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab1 t n) (Nat.mod (Nat.add (Nat.mul z 6879) 10155) 20677)).testBit j=true := by
  rw [test_right]
  simp only [tab1,Nat.testBit_and,Bool.and_eq_true,and_assoc]
  have f : M*6879%20677 = 1 := by decide
  have r : (K*6879+10155)%20677=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT23,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT29,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT31⟩

theorem bit2 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab2 t n) (Nat.mod (Nat.add (Nat.mul z 45199) 26155) 65231)).testBit j=true := by
  rw [test_right]
  simp only [tab2,Nat.testBit_and,Bool.and_eq_true,and_assoc]
  have f : M*45199%65231 = 1 := by decide
  have r : (K*45199+26155)%65231=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT37,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT41,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT43⟩

theorem bit3 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab3 t n) (Nat.mod (Nat.add (Nat.mul z 57089) 140907) 146969)).testBit j=true := by
  rw [test_right]
  simp only [tab3,Nat.testBit_and,Bool.and_eq_true,and_assoc]
  have f : M*57089%146969 = 1 := by decide
  have r : (K*57089+140907)%146969=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT47,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT53,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT59⟩

theorem bit4 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab4 t n) (Nat.mod (Nat.add (Nat.mul z 1828) 2438) 4087)).testBit j=true := by
  rw [test_right]
  simp only [tab4,Nat.testBit_and,Bool.and_eq_true]
  have f : M*1828%4087 = 1 := by decide
  have r : (K*1828+2438)%4087=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT61,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT67⟩

theorem bit5 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab5 t n) (Nat.mod (Nat.add (Nat.mul z 4739) 614) 5183)).testBit j=true := by
  rw [test_right]
  simp only [tab5,Nat.testBit_and,Bool.and_eq_true]
  have f : M*4739%5183 = 1 := by decide
  have r : (K*4739+614)%5183=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT71,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT73⟩

theorem bit6 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab6 t n) (Nat.mod (Nat.add (Nat.mul z 295) 1622) 6557)).testBit j=true := by
  rw [test_right]
  simp only [tab6,Nat.testBit_and,Bool.and_eq_true]
  have f : M*295%6557 = 1 := by decide
  have r : (K*295+1622)%6557=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT79,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT83⟩

theorem bit7 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab7 t n) (Nat.mod (Nat.add (Nat.mul z 2819) 2155) 8633)).testBit j=true := by
  rw [test_right]
  simp only [tab7,Nat.testBit_and,Bool.and_eq_true]
  have f : M*2819%8633 = 1 := by decide
  have r : (K*2819+2155)%8633=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT89,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT97⟩

theorem bit8 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab8 t n) (Nat.mod (Nat.add (Nat.mul z 2174) 1687) 10403)).testBit j=true := by
  rw [test_right]
  simp only [tab8,Nat.testBit_and,Bool.and_eq_true]
  have f : M*2174%10403 = 1 := by decide
  have r : (K*2174+1687)%10403=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT101,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT103⟩

theorem bit9 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab9 t n) (Nat.mod (Nat.add (Nat.mul z 6082) 3238) 11663)).testBit j=true := by
  rw [test_right]
  simp only [tab9,Nat.testBit_and,Bool.and_eq_true]
  have f : M*6082%11663 = 1 := by decide
  have r : (K*6082+3238)%11663=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT107,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT109⟩

theorem bit10 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab10 t n) (Nat.mod (Nat.add (Nat.mul z 6527) 1371) 14351)).testBit j=true := by
  rw [test_right]
  simp only [tab10,Nat.testBit_and,Bool.and_eq_true]
  have f : M*6527%14351 = 1 := by decide
  have r : (K*6527+1371)%14351=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT113,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT127⟩

theorem bit11 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab11 t n) (Nat.mod (Nat.add (Nat.mul z 15879) 5099) 17947)).testBit j=true := by
  rw [test_right]
  simp only [tab11,Nat.testBit_and,Bool.and_eq_true]
  have f : M*15879%17947 = 1 := by decide
  have r : (K*15879+5099)%17947=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT131,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT137⟩

theorem bit12 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab12 t n) (Nat.mod (Nat.add (Nat.mul z 10036) 10665) 20711)).testBit j=true := by
  rw [test_right]
  simp only [tab12,Nat.testBit_and,Bool.and_eq_true]
  have f : M*10036%20711 = 1 := by decide
  have r : (K*10036+10665)%20711=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT139,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT149⟩

theorem bit13 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab13 t n) (Nat.mod (Nat.add (Nat.mul z 655) 8191) 23707)).testBit j=true := by
  rw [test_right]
  simp only [tab13,Nat.testBit_and,Bool.and_eq_true]
  have f : M*655%23707 = 1 := by decide
  have r : (K*655+8191)%23707=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT151,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT157⟩

theorem bit14 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab14 t n) (Nat.mod (Nat.add (Nat.mul z 23682) 26652) 27221)).testBit j=true := by
  rw [test_right]
  simp only [tab14,Nat.testBit_and,Bool.and_eq_true]
  have f : M*23682%27221 = 1 := by decide
  have r : (K*23682+26652)%27221=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT163,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT167⟩

theorem bit15 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab15 t n) (Nat.mod (Nat.add (Nat.mul z 24173) 9670) 30967)).testBit j=true := by
  rw [test_right]
  simp only [tab15,Nat.testBit_and,Bool.and_eq_true]
  have f : M*24173%30967 = 1 := by decide
  have r : (K*24173+9670)%30967=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT173,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT179⟩

theorem bit16 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab16 t n) (Nat.mod (Nat.add (Nat.mul z 31877) 11139) 34571)).testBit j=true := by
  rw [test_right]
  simp only [tab16,Nat.testBit_and,Bool.and_eq_true]
  have f : M*31877%34571 = 1 := by decide
  have r : (K*31877+11139)%34571=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT181,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT191⟩

theorem bit17 {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (Nat.shiftRight (tab17 t n) (Nat.mod (Nat.add (Nat.mul z 31720) 4168) 38021)).testBit j=true := by
  rw [test_right]
  simp only [tab17,Nat.testBit_and,Bool.and_eq_true]
  have f : M*31720%38021 = 1 := by decide
  have r : (K*31720+4168)%38021=0 := by decide
  exact ⟨keep_bit hj l (by decide) (by decide) (by decide) f r matchT193,
    keep_bit hj l (by decide) (by decide) (by decide) f r matchT197⟩

set_option maxHeartbeats 1000000 in
theorem inside {d : ℤ} (hj : j<n) (l : form (uAt (z+M*j)) (vAt t)=d^2) :
    (mark t n z).testBit j=true := by
  simp only [mark,test_and]
  exact ⟨bit0 hj l,
    bit1 hj l,
    bit2 hj l,
    bit3 hj l,
    bit4 hj l,
    bit5 hj l,
    bit6 hj l,
    bit7 hj l,
    bit8 hj l,
    bit9 hj l,
    bit10 hj l,
    bit11 hj l,
    bit12 hj l,
    bit13 hj l,
    bit14 hj l,
    bit15 hj l,
    bit16 hj l,
    bit17 hj l,bit_last hj⟩

end
end A366724.Junco
#print axioms A366724.Junco.bit0
#print axioms A366724.Junco.bit17
#print axioms A366724.Junco.inside
