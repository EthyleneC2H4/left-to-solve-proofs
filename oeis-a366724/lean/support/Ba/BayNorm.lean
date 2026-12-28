import BayRing
namespace A366724.Bay.Elm
variable {R S : Type} [CommRing R] [CommRing S]

def tr (a : Elm R) := 3*a.x+a.y-a.z
def adj (a : Elm R) : Elm R :=
  ⟨a.x^2+a.x*a.y-a.x*a.z-206474*a.y^2-19289872*a.y*a.z+71616324*a.z^2,
    -a.x*a.y+214*a.y^2+6687*a.y*a.z+386894*a.z^2,
    -a.x*a.z+48*a.y^2-429*a.y*a.z-3343*a.z^2⟩
def Nm (a : Elm R) :=
  a.x^3+a.x^2*a.y-a.x^2*a.z-619256*a.x*a.y^2-57862500*a.x*a.y*a.z+215239209*a.x*a.z^2+
  1014078420*a.y^3-8280182756*a.y^2*a.z+285810530789*a.y*a.z^2+7941890473271*a.z^3

theorem norm_def (a : Elm ℤ) : Nm a=norm a.x a.y a.z := rfl

theorem char (a : Elm R) : a^2-emb (tr a)*a+emb (tr (adj a))=adj a := by
  rw [emul,sq]
  ext <;> simp only [mul_def,add_def,sub_def,prod,sum,tr,adj,emb_def] <;> ring

theorem mul_adj (a : Elm R) : a*adj a=emb (Nm a) := by
  ext <;> simp only [mul_def,prod,adj,Nm,emb_def] <;> ring

set_option maxHeartbeats 1800000 in
theorem adj_mul (a b : Elm R) : adj (a*b)=adj a*adj b := by
  ext <;> simp only [adj,mul_def,prod] <;> ring

theorem Nm_mul (a b : Elm R) : Nm (a*b)=Nm a*Nm b := by
  apply emb_inj
  rw [map_mul,← mul_adj,← mul_adj,← mul_adj,adj_mul]
  ring

theorem tr_square (a : Elm R) : tr (a^2)=(tr a)^2-2*tr (adj a) := by
  rw [sq]
  simp only [tr,adj,mul_def,prod]
  ring

theorem tr2_square (a : Elm R) : tr (adj (a^2))=(tr (adj a))^2-2*tr a*Nm a := by
  rw [sq,adj_mul,← sq,tr_square]
  simp only [tr,adj,Nm]
  ring

theorem Nm_square (a : Elm R) : Nm (a^2)=(Nm a)^2 := by rw [sq,Nm_mul,sq]

theorem Nm_alpha (u v : R) : Nm (alpha u v)=F u v := by
  unfold Nm alpha F
  ring

theorem adj_alpha (u v : R) : adj (alpha u v)=
    ⟨u^2-u*v-206474*v^2,(u+214*v)*v,48*v^2⟩ := by
  ext <;> simp only [adj,alpha] <;> ring

theorem tr_alpha (u v : R) : tr (alpha u v)=3*u-v := by unfold tr alpha;ring
theorem tr2_alpha (u v : R) : tr (adj (alpha u v))=3*u^2-2*u*v-619256*v^2 := by
  rw [adj_alpha];unfold tr;ring

@[simp] theorem lift_Nm (f : R →+* S) (a : Elm R) : Nm (lift f a) = f (Nm a) := by
  simp only [lift_def,Nm,map_add,map_sub,map_mul,map_pow,map_ofNat]
@[simp] theorem lift_adj (f : R →+* S) (a : Elm R) : lift f (adj a)=adj (lift f a) := by
  simp only [lift_def,adj,map_add,map_sub,map_mul,map_pow,map_ofNat,map_neg]
@[simp] theorem lift_alpha (f : R →+* S) (u v : R) : lift f (alpha u v)=alpha (f u) (f v) := by
  simp only [lift_def,alpha,map_neg,map_zero]

end A366724.Bay.Elm
#print axioms A366724.Bay.Elm.adj_mul
#print axioms A366724.Bay.Elm.Nm_mul
#print axioms A366724.Bay.Elm.tr2_square
