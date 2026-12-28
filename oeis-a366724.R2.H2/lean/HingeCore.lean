import SableCore

/- HingeModel -/
section
namespace A366724.Hinge
open Finset 
noncomputable section

variable {R : Type} [CommRing R] {d j x y z w h : ℤ}

def a (d : R) := -2*d^4+145*d^2-1728*d-2523
def b (d : R) := 58*d^4-1536*d^3-3364*d^2+50112*d+48778
def rhs (d x : R) := x^3+a d*x+b d

def J (d x : R) := 261-8*d^2-9*x

def Q (d : R) := 8*d^4-1044*d^2+20736*d+22707
def G (d : R) := d^6-87*d^4+2523*d^2+224443

theorem surface (f : Sable.base d h w=0) (v : Sable.S d h w=d*z) (l : 0<d) :
    z^2=rhs d (w-d^2+29) ∧ Sable.index d w=J d (w-d^2+29) := by
  constructor
  · apply mul_left_cancel₀ (show d^2≠0 by positivity)
    have g := Sable.square f
    rw [v] at g
    unfold Sable.B Sable.C Sable.index at g
    unfold rhs a b
    linear_combination g
  unfold Sable.index J;ring

theorem disc (d : R) : 4*a d^3+27*b d^2= -4*d^2*Q d*G d := by
  unfold a b Q G;ring

theorem section_T (d : R) :
    (28*d^3-783*d)^2=(261-8*d^2)^3+81*a d*(261-8*d^2)+729*b d := by
  unfold a b;ring

theorem at_infty (r : R) :
    (-(8+r))^3-162*(-(8+r))=784-30*r-24*r^2-r^3 := by ring

end
end A366724.Hinge
#print axioms A366724.Hinge.surface
#print axioms A366724.Hinge.disc
#print axioms A366724.Hinge.section_T
#print axioms A366724.Hinge.at_infty
end

/- HingeClean -/
section
namespace A366724.Hinge
open Finset 
noncomputable section

variable {R : Type} [CommRing R]

def deriv (x : R) := 88*x^10 - 15660*x^8 + 165888*x^7 + 936033*x^6 - 10824192*x^5 - 14069885*x^4 + 209267712*x^3 - 531086193*x^2 + 9308100096*x + 5096427201

def first (x : R) := -7773689234014327281936583839785365729443462211264302246930694625937751997888144*x^9 + 3712443834059377264569562364725700937328237632720286326577458334696220827889664*x^8 + 1378845965857704975866032843959473759824622615974241299791350221173491360236263296*x^7 - 15308416589236774838389230335354757661695133969222207667598065010831232389906155520*x^6 - 74884314502402322357637511383097617984190703477730581918449176133251559191474596434*x^5 + 985919225895281869237541614391934517923109694615070117995362515824613674750598182400*x^4 + 750569019833872774483121805575221246675866309552405031516190905309318387245533475355*x^3 - 18431302888899210065172263097963749471754328856676009203655052661950424275913442395136*x^2 + 55562943098137682689651922487078357086322462397624419476064887420233547151509337386025*x - 857325052271006542759509163576809713408551872803732630442180261093913441944992632347648

def second (x : R) := 706699021274029752903325803616851429949405655569482022448244965994341090717104*x^10 - 337494894005397933142687487702336448848021602974571484234314394063292802535424*x^9 - 153296367282900719852634506230254921077510370558815089050576071034639066790745776*x^8 + 1904592587050543481625687349220900976020963794929494406345231329801887370947751424*x^7 + 10848259639750910312099089332827878426479967593369549384094326887622040011114705878*x^6 - 163805194250948311999086878251107025352839967834167225444054090835312754492810902784*x^5 - 167139069088677910398545083911059042827826300812765256779385897470126693371934141697*x^4 + 4635314005462846611883040036495294480988377124690473462980047268966652080056640048896*x^3 - 17840383378288086194331067755063396061179552209870844974241376917600980716078421644329*x^2 + 421619802892015120922254311621752424373847186734759237527765695284617118266706644507648*x + 238559970525867048024174043290496862030069427723962645469415787659907687638957367040000

def res : ℕ := 1215803522857787097659973899783839752455189911370906745878250033808793676432193792661996855040000

set_option maxHeartbeats 3000000 in
theorem resultant (x : R) : first x*(x*Q x*G x)+second x*deriv x=(res:R) := by
  unfold first Q G second deriv res
  push_cast
  ring

theorem deriv_eq (x : R) : deriv x=Q x*G x+
    x*(32*x^3-2088*x+20736)*G x+x*Q x*(6*x^5-348*x^3+5046*x) := by
  unfold deriv Q G
  ring

theorem unit7 : res%7=4 := by decide

theorem simple (x : R) (h : (res:R)≠0) (p : x*Q x*G x=0) : deriv x≠0 := by
  intro t
  have i := resultant x
  rw [p,t,mul_zero,mul_zero,zero_add] at i
  exact h i.symm

end
end A366724.Hinge
#print axioms A366724.Hinge.resultant
#print axioms A366724.Hinge.deriv_eq
#print axioms A366724.Hinge.unit7
#print axioms A366724.Hinge.simple
end

/- HingeFibers -/
section
namespace A366724.Hinge
open Finset 
noncomputable section

variable {s u n v a c m h : ℤ}

theorem component (p : 0≤s) (q : s≤1) :
    0 ≤ a^2-a*s := by
  rcases show s=0 ∨ s=1 by omega with f|f
  · rw [f];nlinarith only [sq_nonneg a]
  rw [f]
  rcases show a≤0 ∨ 1≤a by omega with t|t
  · nlinarith only [t,sq_nonneg a]
  nlinarith only [mul_nonneg (show 0≤a by omega) (sub_nonneg.mpr t)]

theorem reduction_cases
    (p : 0≤s) (q : s≤1) (z : v+n=0)
    (t : -1+2*n+2*a*s-2*a^2= -1)
    (l : 0≤s-2*a) (k : s-2*a≤1) :
    v=0 ∧ n=0 ∧ a=0 := by
  have i : a=0 := by omega
  rw [i] at t
  simp at t
  omega

theorem section_cases (p : 0≤s) (q : s≤1) (v₀ : 0≤v) (z : v+n=0)
    (t : c-m^2+1= -1+2*n+2*a*s-2*a^2)
    (l : 0≤c-m-m*(m-1)+2) :
    v=0 ∧ n=0 ∧ c=m^2-2 ∧ a^2=a*s := by
  rw [mul_assoc 2 a s] at t
  have h := component (a:=a) p q
  have i : c≥m^2-2 := by linarith only [l]
  omega

theorem adjunction (p : m≤h) (y : 1≤m) (t : 0≤c-m-h*(h-1)+2) :
    0≤c-m-m*(m-1)+2 := by
  linarith only [t,mul_nonneg (sub_nonneg.mpr p) (show 0≤h+m-1 by omega)]

theorem order_one {G : Type} [AddCommGroup G] {P : G}
    (n : ∀ t : ℤ, t • P=0 → t=0) (p : 0<m) (k : m • P=P ∨ m • P= -P) :
    m=1 := by
  rcases k with t|t
  · have := n (m-1) (by rw [sub_smul,one_smul,t,sub_self])
    omega
  have := n (m+1) (by rw [add_smul,one_smul,t,neg_add_cancel])
  omega

end
end A366724.Hinge
#print axioms A366724.Hinge.component
#print axioms A366724.Hinge.reduction_cases
#print axioms A366724.Hinge.section_cases
#print axioms A366724.Hinge.adjunction
#print axioms A366724.Hinge.order_one
end

/- HingeSeven -/
section
namespace A366724.Hinge
open Finset 
noncomputable section

abbrev R7 := ZMod 7

def form (d x : R7) := x^3+(5*d^4+5*d^2+d+4)*x+(2*d^4+4*d^3+3*d^2+6*d+2)

theorem modseven (d x : R7) : rhs d x=form d x := by
  unfold rhs a b form
  have e : (7:R7)=0 := by decide
  rw [show (-2:R7)=5 by decide,show (145:R7)=5 by decide,
    show (1728:R7)=6 by decide,show (2523:R7)=3 by decide,show (58:R7)=2 by decide,
    show (1536:R7)=3 by decide,show (3364:R7)=4 by decide,
    show (50112:R7)=6 by decide,show (48778:R7)=2 by decide]
  linear_combination (-x*d-x-d^3-d^2)*e

def curve7 (x y z s t u v : R7) :=
  ∀ r : R7, (((v*r+u)*r+t)*r+s)^2=form r ((z*r+y)*r+x)

def answer7 (x y z s t u v : R7) :=
  x=1 ∧ y=0 ∧ z=3 ∧ s=0 ∧ (t=1 ∨ t=6) ∧ u=0 ∧ v=0

instance {x y z s t u v : R7} : Decidable (curve7 x y z s t u v) := by unfold curve7;infer_instance
instance {x y z s t u v : R7} : Decidable (answer7 x y z s t u v) := by unfold answer7;infer_instance

set_option synthInstance.maxSize 4096 in
set_option maxRecDepth 4000 in
set_option maxHeartbeats 3500000 in
theorem seven :
    ∀ x s : R7, s^2=form 0 x → ∀ z v : R7, v^2=z^3-2*z →
    ∀ y t u : R7, curve7 x y z s t u v → answer7 x y z s t u v := by
  decide +kernel

theorem sections {x y z s t u v : R7}
    (top : v^2=z^3-2*z)
    (h : ∀ r : R7, (((v*r+u)*r+t)*r+s)^2=rhs r ((z*r+y)*r+x)) :
    x=1 ∧ y=0 ∧ z=3 ∧ s=0 ∧ (t=1 ∨ t=6) ∧ u=0 ∧ v=0 := by
  have k : curve7 x y z s t u v := fun r ↦ (h r).trans (modseven _ _)
  exact seven x s (by simpa using k 0) z v top y t u k

end
end A366724.Hinge
#print axioms A366724.Hinge.modseven
#print axioms A366724.Hinge.seven
#print axioms A366724.Hinge.sections
end
