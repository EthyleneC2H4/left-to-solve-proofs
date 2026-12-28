import ArkRing
namespace A366724.Ark.Elm
variable {R S : Type} [CommRing R] [CommRing S]

def tr (a : Elm R) := 3*a.x+a.y-a.z
def adj (a : Elm R) : Elm R :=
  ⟨a.x^2+a.x*a.y-a.x*a.z-49410*a.y^2-6096940*a.y*a.z+2583864*a.z^2,
    -a.x*a.y+54*a.y^2+775*a.y*a.z+50630*a.z^2,
    -a.x*a.z+120*a.y^2-109*a.y*a.z-387*a.z^2⟩
def Nm (a : Elm R) :=
  a.x^3+a.x^2*a.y-a.x^2*a.z-148296*a.x*a.y^2-18289936*a.x*a.y*a.z+7802609*a.x*a.z^2+
  736919604*a.y^3-884920140*a.y^2*a.z+7940882609*a.y*a.z^2+310685348055*a.z^3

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
    ⟨u^2-u*v-49410*v^2,(u+54*v)*v,120*v^2⟩ := by
  ext <;> simp only [adj,alpha] <;> ring

theorem tr_alpha (u v : R) : tr (alpha u v)=3*u-v := by unfold tr alpha;ring
theorem tr2_alpha (u v : R) : tr (adj (alpha u v))=3*u^2-2*u*v-148296*v^2 := by
  rw [adj_alpha];unfold tr;ring

@[simp] theorem lift_Nm (f : R →+* S) (a : Elm R) : Nm (lift f a) = f (Nm a) := by
  simp only [lift_def,Nm,map_add,map_sub,map_mul,map_pow,map_ofNat]
@[simp] theorem lift_adj (f : R →+* S) (a : Elm R) : lift f (adj a)=adj (lift f a) := by
  simp only [lift_def,adj,map_add,map_sub,map_mul,map_pow,map_ofNat,map_neg]
@[simp] theorem lift_alpha (f : R →+* S) (u v : R) : lift f (alpha u v)=alpha (f u) (f v) := by
  simp only [lift_def,alpha,map_neg,map_zero]

end A366724.Ark.Elm
#print axioms A366724.Ark.Elm.adj_mul
#print axioms A366724.Ark.Elm.Nm_mul
#print axioms A366724.Ark.Elm.tr2_square
