import RowanSeries
import ThornCore
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Continuity
import Mathlib.Tactic.Abel
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum.Prime

/- PollenRoot -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

def plane (x m : ℤ) := x^3-431*x*m^2-29*x-3600*m^3+192

def core (r : ℝ) := r^3-431*r-3600
def height (r : ℝ) := 448044019*r^2+10699833600*r+55301724061
def center (r : ℝ) := height r/4730625
def Limit (r : ℝ) := 24 ≤ r ∧ r ≤ 25 ∧ core r=0

theorem root : ∃ r, Limit r := by
  have h : Continuous core := by unfold core;continuity
  have s : (0:ℝ) ∈ Set.Icc (core 24) (core 25) := by constructor <;> norm_num [core]
  obtain ⟨r,⟨a,b⟩,w⟩ := intermediate_value_Icc (by norm_num : (24:ℝ) ≤ 25)
    h.continuousOn s
  exact ⟨r,a,b,w⟩

theorem grow (g : 24 ≤ r) (h : 24 ≤ t) (w : r ≤ t) :
    1200*(t-r) ≤ core t-core r := by
  have q : 1200 ≤ t^2+r*t+r^2-431 := by
    nlinarith only [mul_le_mul h h (by norm_num) (by linarith),
      mul_le_mul g g (by norm_num) (by linarith),mul_le_mul g h (by norm_num) (by linarith)]
  unfold core
  linarith only [mul_le_mul_of_nonneg_right q (sub_nonneg.mpr w)]

theorem compare (g : 24 ≤ r) (h : 24 ≤ t) (w : core r ≤ core t) : r ≤ t := by
  by_contra! k
  linarith only [grow h g k.le,k,w]

theorem original (f : plane x m=0) (p : 100 ≤ m) :
    core ((x:ℝ)/m)*(m:ℝ)^3=29*x-192 := by
  have g : (m:ℝ) ≠ 0 := by exact_mod_cast (by omega : m ≠ 0)
  have h := congrArg (Int.castRingHom ℝ) f
  simp only [plane,Int.coe_castRingHom,Int.cast_pow,Int.cast_mul,Int.cast_sub,Int.cast_add,
    Int.cast_ofNat,Int.cast_zero] at h
  unfold core
  field_simp
  linear_combination h

theorem window (f : plane x m=0) (p : 100 ≤ m) (q : 0 < x) :
    24*m < x ∧ x < 25*m := by
  have t : 100^3 ≤ m^3 := pow_le_pow_left₀ (by decide) p _
  constructor
  · by_contra! l
    have s : 0 ≤ x^2+24*x*m+145*m^2 := by positivity
    unfold plane at f
    linarith only [mul_nonneg (sub_nonneg.mpr l) s,t,f,q]
  by_contra! l
  have s : 0 ≤ x^2+25*x*m+194*m^2-29 := by nlinarith
  unfold plane at f
  linarith only [mul_nonneg (sub_nonneg.mpr l) s,t,f,
    show 2*m ≤ m^3 by linarith only [mul_le_mul_of_nonneg_right (show 2 ≤ m^2 by nlinarith only [p]) (show 0 ≤ m by omega)]]

theorem adjacent (f : plane x m=0) (p : 100 ≤ m) (q : 0 < x) (k : Limit r) :
    24 ≤ (x:ℝ)/m ∧ (x:ℝ)/m ≤ 25 ∧ |(x:ℝ)/m-r| * m ≤ 1 := by
  obtain ⟨u,v⟩ := window f p q
  have s : (100:ℝ) ≤ m := by exact_mod_cast p
  have mp : (0:ℝ)<m := by linarith
  have h : 24 ≤ (x:ℝ)/m := (le_div_iff₀ mp).mpr (by exact_mod_cast u.le)
  have b : (x:ℝ)/m ≤ 25 := (div_le_iff₀ mp).mpr (by exact_mod_cast v.le)
  refine ⟨h,b,?_⟩
  have e := original f p
  obtain ⟨c,_,a⟩ := k
  have z : r ≤ (x:ℝ)/m := by
    apply compare c h
    apply le_of_mul_le_mul_right _ (by positivity : 0 < (m:ℝ)^3)
    rw [a,e,zero_mul]
    linarith only [show (24:ℝ)*m < x by exact_mod_cast u,s]
  rw [abs_of_nonneg (sub_nonneg.mpr z)]
  apply le_of_mul_le_mul_right _ (by positivity : 0 < (m:ℝ)^2)
  have t := mul_le_mul_of_nonneg_right (grow c h z) (by positivity : 0 ≤ (m:ℝ)^3)
  rw [a,sub_zero,e] at t
  linarith only [s,t,show (x:ℝ) < 25*m by exact_mod_cast v,
    show (m:ℝ) ≤ (m:ℝ)^2 by nlinarith only [s]]

end
end A366724.Pollen
#print axioms A366724.Pollen.root
#print axioms A366724.Pollen.grow
#print axioms A366724.Pollen.window
#print axioms A366724.Pollen.adjacent
end

/- PollenIrr -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

local instance prime7 : Fact (Nat.Prime 7) := ⟨by decide⟩
theorem check7 : ∀ i j : Fin 7, let a : ZMod 7 := i.val;let b : ZMod 7 := j.val;
    a^3-431*a*b^2-3600*b^3=0 → a=0 ∧ b=0 := by decide +kernel

theorem plain (h : Limit r) (t : ℚ) : r ≠ (t:ℝ) := by
  intro z
  have p : (t.num:ℝ)/(t.den:ℝ)=r := by
    rw [z];exact_mod_cast t.num_div_den
  have w := h.2.2
  rw [← p,core] at w
  have d : (t.den:ℝ) ≠ 0 := by exact_mod_cast t.den_nz
  field_simp at w
  have f : t.num^3-431*t.num*(t.den:ℤ)^2-3600*(t.den:ℤ)^3=0 := by
    apply (Int.cast_injective (α:=ℝ))
    push_cast
    linear_combination w
  have v := congrArg (Int.castRingHom (ZMod 7)) f
  simp only [map_pow,map_sub,map_ofNat,map_zero,map_mul,Int.coe_castRingHom] at v
  have u := check7 ⟨_,(t.num:ZMod 7).val_lt⟩ ⟨_,((t.den:ℤ):ZMod 7).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at u
  obtain ⟨a,b,c⟩ := Rowan.prim t
  have y := congrArg (Int.castRingHom (ZMod 7)) c
  simp only [map_add,map_mul,map_one,Int.coe_castRingHom,(u v).1,(u v).2,mul_zero,add_zero] at y
  exact zero_ne_one y

theorem high (h : Limit r) : 1 ≤ height r := by
  unfold height
  nlinarith only [h.1,sq_nonneg r]

theorem not_center (h : Limit r) (t : ℚ) : center r ≠ (t:ℝ) := by
  intro e
  let a : ℚ := (4730625*t-55301724061)/448044019
  let b : ℚ := 10699833600/448044019
  have l : r^2+(b:ℝ)*r=a := by
    unfold center height at e
    unfold a b
    push_cast
    linarith only [e]
  have u : 0 < (b:ℝ) := by unfold b;norm_num
  have c : 431 < (a:ℝ) := by
    have m := h.1
    nlinarith only [m,l,mul_nonneg u.le (by linarith only [m] : 0 ≤ r)]
  have n : (a:ℝ)+b^2-431 ≠ 0 := by nlinarith only [c,sq_nonneg (b:ℝ)]
  apply plain h ((a*b+3600)/(a+b^2-431))
  push_cast
  apply (eq_div_iff n).mpr
  have p := h.2.2
  unfold core at p
  linear_combination p+((b:ℝ)-r)*l

end
end A366724.Pollen
#print axioms A366724.Pollen.check7
#print axioms A366724.Pollen.plain
#print axioms A366724.Pollen.high
#print axioms A366724.Pollen.not_center
end

/- PollenOutput -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

def U (x m : ℤ) := 1242484387061841420624*m^6+200324470460719849200*m^5*x-71885769198733497600*m^5+8314867681536689626*m^4*x^2-11586344947424065728*m^4*x+41325696985409594352*m^4-480961674265708800*m^3*x^2+15551570829349000800*m^3*x-72076758066992217600*m^3+462579370032152828*m^2*x^2-3862306320461777280*m^2*x+4034499191075129904*m^2-96549537402489600*m*x^2+503556424827994800*m*x-2186996926570732800*m+11464091924009290*x^2-99830891902014912*x+377780699049325200
def leadU (r : ℝ) := 8314867681536689626*r^2+200324470460719849200*r+1242484387061841420624
def posU (x m : ℝ) := 41325696985409594352*m^4+15551570829349000800*m^3*x+462579370032152828*m^2*x^2+4034499191075129904*m^2+503556424827994800*m*x+11464091924009290*x^2+377780699049325200
def negU (x m : ℝ) := 71885769198733497600*m^5+11586344947424065728*m^4*x+480961674265708800*m^3*x^2+72076758066992217600*m^3+3862306320461777280*m^2*x+96549537402489600*m*x^2+2186996926570732800*m+99830891902014912*x

set_option maxHeartbeats 4500000 in
theorem expandU (h : plane x m=0) :
    Thorn.out (-431) (-3600) (-29) x m+12*Thorn.J (-431) (-3600) (-29) x m^2=
      576*U x m := by
  simp only [Thorn.out,Thorn.J,Thorn.W,Thorn.G,Rafter.N,Rafter.L,Rafter.F,Rafter.U,
    Plumb.dx,Plumb.dy,U]
  unfold plane at h
  linear_combination (-2176181210374196097600*m^9-1017384768723123392796*m^8*x-203061247666223155200*m^7*x^2-13416379578244800*m^7-22570142118921788400*m^6*x^3-17536634985119392872*m^6*x-116062997886623791872*m^6-1511487815790096000*m^5*x^4-6097982460888369600*m^5*x^2-40365200973806899200*m^5*x-11283175225303876800*m^5-56748325761131112*m^4*x^5-905945531466322584*m^4*x^3-5997321647834464512*m^4*x^2-2251447378290520704*m^4*x-715540244173056*m^4-207628783142400*m^3*x^6-78237993969979200*m^3*x^4-517967959584153600*m^3*x^3-29115201391689600*m^3*x^2-249605718220800*m^3*x+195007211517015172800*m^3+109306016467344*m^2*x^7-4502912363373816*m^2*x^5-29812964173537536*m^2*x^4+27856323872272512*m^2*x^3-31728940448256*m^2*x^2+7217915067326713896*m^2*x-12103492417146899712*m^2+5850134020800*m*x^8-169644837672000*m*x^6-1123225731993600*m*x^5+2733225144494400*m*x^4-1737394790400*m*x^3+210377472865992000*m*x^2-524829612191846400*m*x+6560990779712198400*m+106658558244*x^9-3092917629384*x^7-20478443182848*x^6+81614036951424*x^5-34667460864*x^4+3528336267697032*x^3-15670900451038464*x^2+128529115196355036*x-1131896676477945600)*h

theorem lowerU (h : Limit r) :
    2 ≤ leadU r ∧ leadU r ≤ 2^81 := by
  have g : 0 ≤ r := by linarith only [h.1]
  unfold leadU
  constructor <;> linarith only [g,sq_nonneg r,pow_le_pow_left₀ g h.2.1 2,h.2.1]

theorem formulaU (p : 0 < m) :
    (↑(U x m):ℝ)=leadU (x/m)*(m:ℝ)^6+(posU x m-negU x m) := by
  have g : (m:ℝ) ≠ 0 := by exact_mod_cast p.ne'
  unfold U leadU posU negU
  push_cast
  field_simp
  ring

theorem remainU (h : 1 ≤ w) (s : 0 ≤ t) (v : t ≤ 25*w) :
    |posU t w-negU t w| ≤ 2^80*w^5 := by
  have l : 0 ≤ posU t w := by unfold posU;positivity
  have u : 0 ≤ negU t w := by unfold negU;positivity
  have f : posU t w ≤ posU (25*w) w := by unfold posU;gcongr
  have g : negU t w ≤ negU (25*w) w := by unfold negU;gcongr
  have a : posU (25*w) w ≤ 2^80*w^5 ∧ negU (25*w) w ≤ 2^80*w^5 := by
    unfold posU negU
    obtain ⟨b,p,q⟩ := exists_nonneg_add_of_le h
    rw [← q]
    constructor <;> apply sub_nonneg.mp <;> ring_nf <;> positivity
  rw [abs_le]
  constructor <;> linarith only [a.1,a.2,l,u,f,g]

theorem movesU (v : Limit r) (h : 24 ≤ t) (k : t ≤ 25)
    (_s : 0 < w) (b : |t-r| * w ≤ 1) :
    |leadU t-leadU r| * w ≤ 2^80 := by
  have f : 0 ≤ r := by linarith only [v.1]
  have g : 0 ≤ t := by linarith only [h]
  have u : 0 ≤ 8314867681536689626*(t+r)+200324470460719849200 := by positivity
  rw [show leadU t-leadU r=(8314867681536689626*(t+r)+200324470460719849200)*(t-r)
      by unfold leadU;ring,abs_mul,abs_of_nonneg u,mul_assoc]
  exact (mul_le_of_le_one_right u b).trans (by linarith only [k,v.2.1])

def V (x m : ℤ) := 10249922315610000*m^6+1653033105309600*m^5*x-16918098329232000*m^5+68656716260761*m^4*x^2-2727328866634368*m^4*x+7736461430713056*m^4-113102591068800*m^3*x^2+1318944413246400*m^3*x-1214805607776000*m^3+53242865805638*m^2*x^2-250482776673024*m^2*x+907454656049040*m^2-7610151139200*m*x^2+90558584733600*m*x-374449129948800*m+1806979167601*x^2-11875317319296*x+29155334586624
def leadV (r : ℝ) := 68656716260761*r^2+1653033105309600*r+10249922315610000
def posV (x m : ℝ) := 7736461430713056*m^4+1318944413246400*m^3*x+53242865805638*m^2*x^2+907454656049040*m^2+90558584733600*m*x+1806979167601*x^2+29155334586624
def negV (x m : ℝ) := 16918098329232000*m^5+2727328866634368*m^4*x+113102591068800*m^3*x^2+1214805607776000*m^3+250482776673024*m^2*x+7610151139200*m*x^2+374449129948800*m+11875317319296*x

set_option maxHeartbeats 4500000 in
theorem expandV (h : plane x m=0) :
    36*Thorn.J (-431) (-3600) (-29) x m^2=
      576*V x m := by
  simp only [Thorn.J,Rafter.L,
    Plumb.dx,Plumb.dy,V]
  unfold plane at h
  linear_combination (-40249138734734400*m^7-18859037981772924*m^6*x-3465691408857600*m^5*x^2-300222723976020*m^4*x^3-108076391046972*m^4*x-2146620732519168*m^4-9750223368000*m^3*x^4-37700863689600*m^3*x^2-748817154662400*m^3*x+2004429252830400*m^3+262301012748*m^2*x^5-4792392046872*m^2*x^3-95186821344768*m^2*x^2+146251330705836*m^2*x-2706895732677120*m^2+27146793600*m*x^6-262419004800*m*x^4-5212184371200*m*x^3+7610151139200*m*x^2-100768897843200*m*x+1123347389846400*m+541679076*x^7-5236231068*x^5-104002382592*x^4+151850700972*x^3-2010712730112*x^2+22414940973324*x-87466003759872)*h

theorem lowerV (h : Limit r) :
    2 ≤ leadV r ∧ leadV r ≤ 2^81 := by
  have g : 0 ≤ r := by linarith only [h.1]
  unfold leadV
  constructor <;> linarith only [g,sq_nonneg r,pow_le_pow_left₀ g h.2.1 2,h.2.1]

theorem formulaV (p : 0 < m) :
    (↑(V x m):ℝ)=leadV (x/m)*(m:ℝ)^6+(posV x m-negV x m) := by
  have g : (m:ℝ) ≠ 0 := by exact_mod_cast p.ne'
  unfold V leadV posV negV
  push_cast
  field_simp
  ring

theorem remainV (h : 1 ≤ w) (s : 0 ≤ t) (v : t ≤ 25*w) :
    |posV t w-negV t w| ≤ 2^80*w^5 := by
  have l : 0 ≤ posV t w := by unfold posV;positivity
  have u : 0 ≤ negV t w := by unfold negV;positivity
  have f : posV t w ≤ posV (25*w) w := by unfold posV;gcongr
  have g : negV t w ≤ negV (25*w) w := by unfold negV;gcongr
  have a : posV (25*w) w ≤ 2^80*w^5 ∧ negV (25*w) w ≤ 2^80*w^5 := by
    unfold posV negV
    obtain ⟨b,p,q⟩ := exists_nonneg_add_of_le h
    rw [← q]
    constructor <;> apply sub_nonneg.mp <;> ring_nf <;> positivity
  rw [abs_le]
  constructor <;> linarith only [a.1,a.2,l,u,f,g]

theorem movesV (v : Limit r) (h : 24 ≤ t) (k : t ≤ 25)
    (_s : 0 < w) (b : |t-r| * w ≤ 1) :
    |leadV t-leadV r| * w ≤ 2^80 := by
  have f : 0 ≤ r := by linarith only [v.1]
  have g : 0 ≤ t := by linarith only [h]
  have u : 0 ≤ 68656716260761*(t+r)+1653033105309600 := by positivity
  rw [show leadV t-leadV r=(68656716260761*(t+r)+1653033105309600)*(t-r)
      by unfold leadV;ring,abs_mul,abs_of_nonneg u,mul_assoc]
  exact (mul_le_of_le_one_right u b).trans (by linarith only [k,v.2.1])

theorem limit_value (l : Limit r) :
    4730625*leadU r=height r*leadV r := by
  have p := l.2.2
  unfold leadU leadV height
  unfold core at p
  linear_combination (-30761231084814010438459*r-1475247035555520332652000)*p

end
end A366724.Pollen
#print axioms A366724.Pollen.expandU
#print axioms A366724.Pollen.expandV
#print axioms A366724.Pollen.remainU
#print axioms A366724.Pollen.remainV
#print axioms A366724.Pollen.movesU
#print axioms A366724.Pollen.movesV
#print axioms A366724.Pollen.limit_value
end

/- PollenLimit -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

structure Cap (y u a : ℝ) : Prop where
  above : y^6 ≤ u
  below : u ≤ 2^82*y^6
  low : 2 ≤ a
  high : a ≤ 2^81
  gap : |u-a*y^6| * y ≤ 2^81*y^6

theorem cap {u a b c : ℝ} (s : 2^100 ≤ y)
    (w : 2 ≤ a ∧ a ≤ 2^81) (v : u=b*y^6+c)
    (p : |b-a| * y ≤ 2^80) (q : |c| ≤ 2^80*y^5) : Cap y u a := by
  have l : 1 ≤ y := by linarith only [s]
  have yp : 0<y := by linarith only [l]
  have z : |u-a*y^6| * y ≤ 2^81*y^6 := by
    rw [show u-a*y^6=(b-a)*y^6+c by rw [v];ring]
    have t := mul_le_mul_of_nonneg_right (abs_add_le ((b-a)*y^6) c) yp.le
    rw [abs_mul,abs_of_pos (by positivity : (0:ℝ)<y^6)] at t
    linarith only [t,mul_le_mul_of_nonneg_right p (by positivity : (0:ℝ) ≤ y^6),
      mul_le_mul_of_nonneg_right q yp.le]
  have h : |u-a*y^6| ≤ y^6 := by
    apply le_of_mul_le_mul_right _ yp
    exact z.trans (by rw [mul_comm];gcongr;linarith only [s])
  rw [abs_le] at h
  refine ⟨?_,?_,w.1,w.2,z⟩ <;>
    linarith only [h.1,h.2,mul_le_mul_of_nonneg_right w.1 (by positivity : (0:ℝ) ≤ y^6),
      mul_le_mul_of_nonneg_right w.2 (by positivity : (0:ℝ) ≤ y^6),show (0:ℝ) ≤ y^6 by positivity]

theorem controls (f : plane x m=0) (g : 2^100 ≤ m) (q : 0 < x) (h : Limit r) :
    Cap m (U x m) (leadU r) ∧ Cap m (V x m) (leadV r) := by
  have s : 100 ≤ m := by omega
  obtain ⟨l,v,b⟩ := adjacent f s q h
  have mp : (0:ℝ)<m := by exact_mod_cast (show 0<m by omega)
  have a : (1:ℝ) ≤ m := by exact_mod_cast (show 1 ≤ m by omega)
  have p : (0:ℝ) ≤ x := by exact_mod_cast q.le
  have z := (div_le_iff₀ mp).mp v
  have t : (2:ℝ)^100 ≤ m := by exact_mod_cast g
  exact ⟨cap t (lowerU h) (formulaU (by omega)) (movesU h l v mp b) (remainU a p z),
    cap t (lowerV h) (formulaV (by omega)) (movesV h l v mp b) (remainV a p z)⟩

theorem ratio {U V A B C : ℝ} (s : 0<y) (p : Cap y U A) (q : Cap y V B)
    (l : 0 ≤ C) (u : C ≤ 2^20) :
    |C*V/U-C*B/A| * y ≤ 2^200 := by
  have b : 0<A := by linarith only [p.low]
  have c : 0<B := by linarith only [q.low]
  have g : y^6 ≤ U*A :=
    p.above.trans (le_mul_of_one_le_right ((by positivity : 0 ≤ y^6).trans p.above)
      (by linarith only [p.low]))
  have d : 0<U := lt_of_lt_of_le (by positivity) p.above
  have k : |V*A-B*U| * y ≤ 2^163*y^6 := by
    rw [show V*A-B*U=(V-B*y^6)*A-B*(U-A*y^6) by ring]
    have t := mul_le_mul_of_nonneg_right (abs_sub ((V-B*y^6)*A) (B*(U-A*y^6))) s.le
    rw [abs_mul,abs_mul,abs_of_pos b,abs_of_pos c] at t
    linarith only [t,mul_le_mul q.gap p.high b.le (by positivity),
      mul_le_mul p.gap q.high c.le (by positivity)]
  apply le_of_mul_le_mul_right _ (show 0 < U*A by positivity)
  rw [mul_right_comm,← abs_of_pos (show 0 < U*A by positivity),← abs_mul,
    show (C*V/U-C*B/A)*(U*A)=C*(V*A-B*U) by field_simp,
    abs_mul,abs_of_nonneg l,mul_assoc,abs_of_pos (show 0 < U*A by positivity)]
  linarith only [mul_le_mul k u l (by positivity),mul_le_mul_of_nonneg_left g
    (by positivity : 0 ≤ (2:ℝ)^200),show 0 ≤ y^6 by positivity]

end
end A366724.Pollen
#print axioms A366724.Pollen.cap
#print axioms A366724.Pollen.controls
#print axioms A366724.Pollen.ratio
end

/- PollenPlace -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

open Plumb
open Rowan.MW

def imageX (x m : ℤ) : ℚ := (smallX (-431) (-3600) (-29) x m+12)/36

theorem capture (h : plane x m=0)
    (u : dx (-431) (-29) x m ≠ 0) (v : hess (-431) (-3600) (-29) x m ≠ 0) :
    (V x m:ℚ)*imageX x m=U x m := by
  have k := Thorn.exact_output u v
  simp only [Int.cast_ofNat,Int.cast_neg] at k
  have l := congrArg (Int.castRingHom ℚ) (expandU h)
  have r := congrArg (Int.castRingHom ℚ) (expandV h)
  simp only [map_mul,map_ofNat,map_add,Int.coe_castRingHom] at l r
  unfold imageX
  linear_combination (36*k+36*l-(smallX (-431) (-3600) (-29) x m+12)*r)/20736

theorem linked_curve {z y : ℚ}
    (p : Plumb.affine (I:=invI (-431) (-29))
      (J:=invJ (-431) (-3600) (-29) 192) z y) :
    (y/216)^2=Rowan.cubic ((z+12)/36) := by
  unfold Plumb.affine invI invJ at p
  unfold Rowan.cubic
  linear_combination p/46656

theorem regular (h : Fork.Ray 2 1 m) (p : 0<a) (f : Fork.AP a 2 1 m) :
    let u := Fork.Z a 2 1 m
    0<u ∧ plane u m=0 ∧ dx (-431) (-29) u m ≠ 0 ∧
      hess (-431) (-3600) (-29) u m ≠ 0 := by
  intro u
  have k := Fork.on f h.gp
  have y := Fork.start p h k
  obtain ⟨g,t⟩ := Plumb.regular h y k
  have q := Plumb.linked.trans k
  norm_num [Plumb.A,Plumb.B,Plumb.C,Plumb.D,Fork.M] at q g t
  refine ⟨lt_trans (by decide) y,?_,g.ne',t⟩
  unfold plane u
  unfold poly at q
  linear_combination q

theorem rational (h : plane x m=0)
    (u : dx (-431) (-29) x m ≠ 0) (v : hess (-431) (-3600) (-29) x m ≠ 0) :
    ∃ R : W.Point, R≠0 ∧ coord R=imageX x m := by
  have f : poly (-431) (-3600) (-29) 192 x m=0 := by
    unfold poly;unfold plane at h;linear_combination h
  have k : poly (-431:ℚ) (-3600) (-29) 192 x m=0 := by
    unfold poly at *
    exact_mod_cast f
  have p : dx (-431:ℚ) (-29) x m ≠ 0 := by
    unfold dx at *
    exact_mod_cast u
  have r : hess (-431:ℚ) (-3600) (-29) x m ≠ 0 := by
    simp only [hess,dx,dy] at v ⊢
    exact_mod_cast v
  obtain ⟨s,t⟩ := mapped k p r
  exact ⟨pt (linked_curve t),WeierstrassCurve.Affine.Point.some_ne_zero _,rfl⟩

def Address (x m : ℤ) (R : W.Point) :=
  plane x m=0 ∧ 0<x ∧ R≠0 ∧ (V x m:ℚ)*coord R=U x m

theorem address (h : Fork.Ray 2 1 m) (p : 0<a) (f : Fork.AP a 2 1 m) :
    ∃ R : W.Point, Address (Fork.Z a 2 1 m) m R := by
  obtain ⟨z,l,r,s⟩ := regular h p f
  obtain ⟨T,a,b⟩ := rational l r s
  exact ⟨T,l,z,a,by rw [b];exact capture l r s⟩

end
end A366724.Pollen
#print axioms A366724.Pollen.capture
#print axioms A366724.Pollen.linked_curve
#print axioms A366724.Pollen.regular
#print axioms A366724.Pollen.rational
#print axioms A366724.Pollen.address
end

/- PollenImage -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}
open Rowan.MW
variable {R : W.Point}

theorem bounded (l : Limit r) (d : Address x m R) (g : 2^100 ≤ m) :
    m^6 ≤ U x m ∧ U x m ≤ 2^82*m^6 ∧ m^6 ≤ V x m ∧ V x m ≤ 2^82*m^6 := by
  obtain ⟨p,q⟩ := controls d.1 g d.2.1 l
  exact ⟨by exact_mod_cast p.above,by exact_mod_cast p.below,
    by exact_mod_cast q.above,by exact_mod_cast q.below⟩

theorem mulnum {U V : ℤ} {a : ℚ} (p : (V:ℚ)*a=U) : a.num ∣ U := by
  apply (Rowan.prim a).dvd_of_dvd_mul_right
  refine ⟨V,?_⟩
  apply Int.cast_injective (α:=ℚ)
  push_cast
  rw [← p,← Rat.den_mul_eq_num]
  ring

theorem positive (d : Address x m R) (g : 2^100 ≤ m) : 0<coord R := by
  obtain ⟨r,l⟩ := root
  obtain ⟨u,_,v,_⟩ := bounded l d g
  have mp : 0<m := by omega
  have vp : (0:ℚ)<V x m := by exact_mod_cast lt_of_lt_of_le (by positivity) v
  have up : (0:ℚ)<U x m := by exact_mod_cast lt_of_lt_of_le (by positivity) u
  exact pos_of_mul_pos_right (d.2.2.2.symm ▸ up) vp.le

theorem smaller (d : Address x m R) (g : 2^100 ≤ m) :
    ht R ≤ 2^84*m^6 := by
  obtain ⟨r,l⟩ := root
  obtain ⟨u,v,_⟩ := bounded l d g
  have mp : 0<m := by omega
  rw [ht,if_neg d.2.2.1]
  have h := (Int.le_of_dvd (lt_of_lt_of_le (by positivity) u) (mulnum d.2.2.2)).trans v
  obtain ⟨y,t,f,e⟩ := affine d.2.2.1
  have k := positive d g
  rw [e] at k
  change 0<y at k
  have t₁ : 8046 < coord R := by
    rw [e]
    change 8046 < y
    rcases (Rowan.MW.interval f).2 with z|z <;> linarith
  have j := Rat.num_div_den (coord R)
  have w := (lt_div_iff₀ (show (0:ℚ)<(coord R).den by exact_mod_cast (coord R).den_pos)).mp
    (t₁.trans_eq j.symm)
  have b : 8046*((coord R).den:ℤ)<(coord R).num := by exact_mod_cast w
  linarith only [h,b,show 0 ≤ m^6 by positivity]

theorem near (C : ℝ) (h : 0<C) (b : C ≤ 2^20) (l : Limit r)
    (d : Address x m R) (g : 2^100 ≤ m) :
    C/(coord R:ℝ) ≠ C/center r ∧ |C/(coord R:ℝ)-C/center r| * m ≤ 2^200 := by
  obtain ⟨p,q⟩ := controls d.1 g d.2.1 l
  have mp : (0:ℝ)<m := by exact_mod_cast (show 0<m by omega)
  have u : (0:ℝ)<U x m := lt_of_lt_of_le (by positivity) p.above
  have v : (0:ℝ)<V x m := lt_of_lt_of_le (by positivity) q.above
  have a : 0 < leadU r := by linarith only [p.low]
  have k : 0 < height r := by linarith only [high l]
  have t : (V x m:ℝ)*(coord R:ℝ)=U x m := by exact_mod_cast d.2.2.2
  have s : 0 < (coord R:ℝ) := pos_of_mul_pos_right (t.symm ▸ u) v.le
  constructor
  · intro e
    apply not_center l (coord R)
    have z : 0 < center r := div_pos k (by norm_num)
    exact mul_left_cancel₀ h.ne' ((div_eq_div_iff s.ne' z.ne').mp e)
  have i : C/(coord R:ℝ)=C*V x m/U x m := by
    field_simp
    linear_combination -t
  have j : C/center r=C*leadV r/leadU r := by
    unfold center
    field_simp
    linear_combination limit_value l
  rw [i,j]
  exact ratio mp p q h.le b

end
end A366724.Pollen
#print axioms A366724.Pollen.bounded
#print axioms A366724.Pollen.mulnum
#print axioms A366724.Pollen.positive
#print axioms A366724.Pollen.smaller
#print axioms A366724.Pollen.near
end
