import BriarCyclic
import ThornCore
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Continuity
import Mathlib.Tactic.Abel
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum.Prime

/- LumenRoot -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

def plane (x m : ℤ) := x^3-2684*x*m^2-116*x-57600*m^3+1536

def core (r : ℝ) := r^3-2684*r-57600
def height (r : ℝ) := 520605031*r^2+25933881600*r+149627481796
def center (r : ℝ) := height r/18922500
def Limit (r : ℝ) := 60 ≤ r ∧ r ≤ 61 ∧ core r=0

theorem root : ∃ r, Limit r := by
  have h : Continuous core := by unfold core;continuity
  have s : (0:ℝ) ∈ Set.Icc (core 60) (core 61) := by constructor <;> norm_num [core]
  obtain ⟨r,⟨a,b⟩,w⟩ := intermediate_value_Icc (by norm_num : (60:ℝ) ≤ 61)
    h.continuousOn s
  exact ⟨r,a,b,w⟩

theorem grow (g : 60 ≤ r) (h : 60 ≤ t) (w : r ≤ t) :
    8000*(t-r) ≤ core t-core r := by
  have q : 8000 ≤ t^2+r*t+r^2-2684 := by
    nlinarith only [mul_le_mul h h (by norm_num) (by linarith),
      mul_le_mul g g (by norm_num) (by linarith),mul_le_mul g h (by norm_num) (by linarith)]
  unfold core
  linarith only [mul_le_mul_of_nonneg_right q (sub_nonneg.mpr w)]

theorem compare (g : 60 ≤ r) (h : 60 ≤ t) (w : core r ≤ core t) : r ≤ t := by
  by_contra! k
  linarith only [grow h g k.le,k,w]

theorem original (f : plane x m=0) (p : 100 ≤ m) :
    core ((x:ℝ)/m)*(m:ℝ)^3=116*x-1536 := by
  have g : (m:ℝ) ≠ 0 := by exact_mod_cast (by omega : m ≠ 0)
  have h := congrArg (Int.castRingHom ℝ) f
  simp only [plane,Int.coe_castRingHom,Int.cast_pow,Int.cast_mul,Int.cast_sub,Int.cast_add,
    Int.cast_ofNat,Int.cast_zero] at h
  unfold core
  field_simp
  linear_combination h

theorem window (f : plane x m=0) (p : 100 ≤ m) (q : 0 < x) :
    60*m < x ∧ x < 61*m := by
  have t : 100^3 ≤ m^3 := pow_le_pow_left₀ (by decide) p _
  constructor
  · by_contra! l
    have s : 0 ≤ x^2+60*x*m+916*m^2 := by positivity
    unfold plane at f
    linarith only [mul_nonneg (sub_nonneg.mpr l) s,t,f,q]
  by_contra! l
  have s : 0 ≤ x^2+61*x*m+1037*m^2-116 := by nlinarith
  unfold plane at f
  linarith only [mul_nonneg (sub_nonneg.mpr l) s,t,f,
    show 2*m ≤ m^3 by linarith only [mul_le_mul_of_nonneg_right (show 2 ≤ m^2 by nlinarith only [p]) (show 0 ≤ m by omega)]]

theorem adjacent (f : plane x m=0) (p : 100 ≤ m) (q : 0 < x) (k : Limit r) :
    60 ≤ (x:ℝ)/m ∧ (x:ℝ)/m ≤ 61 ∧ |(x:ℝ)/m-r| * m ≤ 1 := by
  obtain ⟨u,v⟩ := window f p q
  have s : (100:ℝ) ≤ m := by exact_mod_cast p
  have mp : (0:ℝ)<m := by linarith
  have h : 60 ≤ (x:ℝ)/m := (le_div_iff₀ mp).mpr (by exact_mod_cast u.le)
  have b : (x:ℝ)/m ≤ 61 := (div_le_iff₀ mp).mpr (by exact_mod_cast v.le)
  refine ⟨h,b,?_⟩
  have e := original f p
  obtain ⟨c,_,a⟩ := k
  have z : r ≤ (x:ℝ)/m := by
    apply compare c h
    apply le_of_mul_le_mul_right _ (by positivity : 0 < (m:ℝ)^3)
    rw [a,e,zero_mul]
    linarith only [show (60:ℝ)*m < x by exact_mod_cast u,s]
  rw [abs_of_nonneg (sub_nonneg.mpr z)]
  apply le_of_mul_le_mul_right _ (by positivity : 0 < (m:ℝ)^2)
  have t := mul_le_mul_of_nonneg_right (grow c h z) (by positivity : 0 ≤ (m:ℝ)^3)
  rw [a,sub_zero,e] at t
  linarith only [s,t,show (x:ℝ) < 61*m by exact_mod_cast v,
    show (m:ℝ) ≤ (m:ℝ)^2 by nlinarith only [s]]

end
end A366724.Lumen
#print axioms A366724.Lumen.root
#print axioms A366724.Lumen.grow
#print axioms A366724.Lumen.window
#print axioms A366724.Lumen.adjacent
end

/- LumenIrr -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

local instance prime13 : Fact (Nat.Prime 13) := ⟨by decide⟩
theorem check13 : ∀ i j : Fin 13, let a : ZMod 13 := i.val;let b : ZMod 13 := j.val;
    a^3-2684*a*b^2-57600*b^3=0 → a=0 ∧ b=0 := by decide +kernel

theorem plain (h : Limit r) (t : ℚ) : r ≠ (t:ℝ) := by
  intro z
  have p : (t.num:ℝ)/(t.den:ℝ)=r := by
    rw [z];exact_mod_cast t.num_div_den
  have w := h.2.2
  rw [← p,core] at w
  have d : (t.den:ℝ) ≠ 0 := by exact_mod_cast t.den_nz
  field_simp at w
  have f : t.num^3-2684*t.num*(t.den:ℤ)^2-57600*(t.den:ℤ)^3=0 := by
    apply (Int.cast_injective (α:=ℝ))
    push_cast
    linear_combination w
  have v := congrArg (Int.castRingHom (ZMod 13)) f
  simp only [map_pow,map_sub,map_ofNat,map_zero,map_mul,Int.coe_castRingHom] at v
  have u := check13 ⟨_,(t.num:ZMod 13).val_lt⟩ ⟨_,((t.den:ℤ):ZMod 13).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at u
  obtain ⟨a,b,c⟩ := Briar.prim t
  have y := congrArg (Int.castRingHom (ZMod 13)) c
  simp only [map_add,map_mul,map_one,Int.coe_castRingHom,(u v).1,(u v).2,mul_zero,add_zero] at y
  exact zero_ne_one y

theorem high (h : Limit r) : 1 ≤ height r := by
  unfold height
  nlinarith only [h.1,sq_nonneg r]

theorem not_center (h : Limit r) (t : ℚ) : center r ≠ (t:ℝ) := by
  intro e
  let a : ℚ := (18922500*t-149627481796)/520605031
  let b : ℚ := 25933881600/520605031
  have l : r^2+(b:ℝ)*r=a := by
    unfold center height at e
    unfold a b
    push_cast
    linarith only [e]
  have u : 0 < (b:ℝ) := by unfold b;norm_num
  have c : 2684 < (a:ℝ) := by
    have m := h.1
    nlinarith only [m,l,mul_nonneg u.le (by linarith only [m] : 0 ≤ r)]
  have n : (a:ℝ)+b^2-2684 ≠ 0 := by nlinarith only [c,sq_nonneg (b:ℝ)]
  apply plain h ((a*b+57600)/(a+b^2-2684))
  push_cast
  apply (eq_div_iff n).mpr
  have p := h.2.2
  unfold core at p
  linear_combination p+((b:ℝ)-r)*l

end
end A366724.Lumen
#print axioms A366724.Lumen.check13
#print axioms A366724.Lumen.plain
#print axioms A366724.Lumen.high
#print axioms A366724.Lumen.not_center
end

/- LumenOutput -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

def U (x m : ℤ) := 75911698135935355873536*m^6+
    4795633565455384612800*m^5*x-
    3517492289100623308800*m^5+
    79493928531084591546*m^4*x^2-
    222016397231130581376*m^4*x+
    1602584304431757343488*m^4-
    3681492139011801600*m^3*x^2+
    236939409215886499200*m^3*x-
    2214438384166892236800*m^3+
    2820477748554645468*m^2*x^2-
    47459384277853182720*m^2*x+
    98513390097458654976*m^2-
    468022370214643200*m*x^2+
    4881904965760363200*m*x-
    42405266241539942400*m+
    50408308212608010*x^2-
    888814886849948544*x+
    6714877835027877120
def leadU (r : ℝ) := 79493928531084591546*r^2+4795633565455384612800*r+75911698135935355873536
def posU (x m : ℝ) := 1602584304431757343488*m^4+236939409215886499200*m^3*x+2820477748554645468*m^2*x^2+98513390097458654976*m^2+4881904965760363200*m*x+50408308212608010*x^2+6714877835027877120
def negU (x m : ℝ) := 3517492289100623308800*m^5+222016397231130581376*m^4*x+3681492139011801600*m^3*x^2+2214438384166892236800*m^3+47459384277853182720*m^2*x+468022370214643200*m*x^2+42405266241539942400*m+888814886849948544*x

set_option maxHeartbeats 4500000 in
theorem expandU (h : plane x m=0) :
    Thorn.out (-2684) (-57600) (-116) x m+192*Thorn.J (-2684) (-57600) (-116) x m^2=
      37748736*U x m := by
  simp only [Thorn.out,Thorn.J,Thorn.W,Thorn.G,Rafter.N,Rafter.L,Rafter.F,Rafter.U,
    Plumb.dx,Plumb.dy,U]
  unfold plane at h
  linear_combination (-3048616596528182507706777600*m^9-
    521281811898518848098729984*m^8*x-
    37249690890692090186956800*m^7*x^2-
    5165308529992846540800*m^7-
    1443456820459806901862400*m^6*x^3-
    6140559185552734713151488*m^6*x-
    81296442574084866872180736*m^6-
    33320250836611301376000*m^5*x^4-
    763789439991800424038400*m^5*x^2-
    10112659916793075833241600*m^5*x-
    4344024473723983940812800*m^5-
    460411215255209484288*m^4*x^5-
    39432196646501473419264*m^4*x^3-
    522103229017889496367104*m^4*x^2-
    337369257020632775786496*m^4*x-
    137741560799809241088*m^4-
    1370445945805209600*m^3*x^6-
    1176270624521433907200*m^3*x^4-
    15575018265908556595200*m^3*x^3-
    3073952487016916582400*m^3*x^2-
    19824167811966566400*m^3*x+
    48240710848201183513804800*m^3+
    137910890172616704*m^2*x^7-
    25552445690592681984*m^2*x^5-
    338354447502247723008*m^2*x^4+
    610930815171566764032*m^2*x^3-
    1021205086828756992*m^2*x^2+
    695488364723855110569984*m^2*x-
    2421064399217624063410176*m^2+
    3629913539788800*m*x^8-
    421055544729600000*m*x^6-
    5575547197115596800*m*x^5+
    27135062527632998400*m*x^4-
    22158160743628800*m*x^3+
    8354256402468962304000*m*x^2-
    41682026389090546483200*m*x+
    1042151823152085624422400*m+
    30689997486336*x^9-
    3559927674046464*x^7-
    47139836139012096*x^6+
    359601707494342656*x^5-
    172084790034432*x^4+
    65599397192797028352*x^3-
    552368184546954313728*x^2+
    9395009134818332442624*x-
    164835383495582935941120)*h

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

theorem remainU (h : 1 ≤ w) (s : 0 ≤ t) (v : t ≤ 61*w) :
    |posU t w-negU t w| ≤ 2^80*w^5 := by
  have l : 0 ≤ posU t w := by unfold posU;positivity
  have u : 0 ≤ negU t w := by unfold negU;positivity
  have f : posU t w ≤ posU (61*w) w := by unfold posU;gcongr
  have g : negU t w ≤ negU (61*w) w := by unfold negU;gcongr
  have a : posU (61*w) w ≤ 2^80*w^5 ∧ negU (61*w) w ≤ 2^80*w^5 := by
    unfold posU negU
    obtain ⟨b,p,q⟩ := exists_nonneg_add_of_le h
    rw [← q]
    constructor <;> apply sub_nonneg.mp <;> ring_nf <;> positivity
  rw [abs_le]
  constructor <;> linarith only [a.1,a.2,l,u,f,g]

theorem movesU (v : Limit r) (h : 60 ≤ t) (k : t ≤ 61)
    (_s : 0 < w) (b : |t-r| * w ≤ 1) :
    |leadU t-leadU r| * w ≤ 2^80 := by
  have f : 0 ≤ r := by linarith only [v.1]
  have g : 0 ≤ t := by linarith only [h]
  have u : 0 ≤ 79493928531084591546*(t+r)+4795633565455384612800 := by positivity
  rw [show leadU t-leadU r=(79493928531084591546*(t+r)+4795633565455384612800)*(t-r)
      by unfold leadU;ring,abs_mul,abs_of_nonneg u,mul_assoc]
  exact (mul_le_of_le_one_right u b).trans (by linarith only [k,v.2.1])

def V (x m : ℤ) := 397494438406560000*m^6+
    25130415365366400*m^5*x-
    525016348085376000*m^5+
    417314593146121*m^4*x^2-
    33154924917540096*m^4*x+
    191701881261310464*m^4-
    548268190905600*m^3*x^2+
    12787244934393600*m^3*x-
    23555225979648000*m^3+
    206444273668598*m^2*x^2-
    1933562783006208*m^2*x+
    14082933204783360*m^2-
    23695644614400*m*x^2+
    563942555510400*m*x-
    4663672690406400*m+
    4379692763281*x^2-
    57565955665152*x+
    282662711755776
def leadV (r : ℝ) := 417314593146121*r^2+25130415365366400*r+397494438406560000
def posV (x m : ℝ) := 191701881261310464*m^4+12787244934393600*m^3*x+206444273668598*m^2*x^2+14082933204783360*m^2+563942555510400*m*x+4379692763281*x^2+282662711755776
def negV (x m : ℝ) := 525016348085376000*m^5+33154924917540096*m^4*x+548268190905600*m^3*x^2+23555225979648000*m^3+1933562783006208*m^2*x+23695644614400*m*x^2+4663672690406400*m+57565955665152*x

set_option maxHeartbeats 4500000 in
theorem expandV (h : plane x m=0) :
    576*Thorn.J (-2684) (-57600) (-116) x m^2=
      37748736*V x m := by
  simp only [Thorn.J,Rafter.L,
    Plumb.dx,Plumb.dy,V]
  unfold plane at h
  linear_combination (-15495925589978539622400*m^7-
    2952285967101488726016*m^6*x-
    218807576970028646400*m^5*x^2-
    7577115138831237120*m^4*x^3-
    10402357456235593728*m^4*x-
    413224682399427723264*m^4-
    96797694394368000*m^3*x^4-
    1497137673299558400*m^3*x^2-
    59472503435899699200*m^3*x+
    318391278521706086400*m^3+
    1092440449953792*m^2*x^5-
    77122259161546752*m^2*x^3-
    3063615260486270976*m^2*x^2+
    9395762340281647104*m^2*x-
    344074713881232015360*m^2+
    43277657702400*m*x^6-
    1673402764492800*m*x^4-
    66474482230886400*m*x^3+
    194114720681164800*m*x^2-
    5140693292521881600*m*x+
    114614420039427686400*m+
    336103105536*x^7-
    12995986747392*x^5-
    516254370103296*x^4+
    1507534462697472*x^3-
    39923671287988224*x^2+
    890118933408055296*x-
    6946718804109950976)*h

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

theorem remainV (h : 1 ≤ w) (s : 0 ≤ t) (v : t ≤ 61*w) :
    |posV t w-negV t w| ≤ 2^80*w^5 := by
  have l : 0 ≤ posV t w := by unfold posV;positivity
  have u : 0 ≤ negV t w := by unfold negV;positivity
  have f : posV t w ≤ posV (61*w) w := by unfold posV;gcongr
  have g : negV t w ≤ negV (61*w) w := by unfold negV;gcongr
  have a : posV (61*w) w ≤ 2^80*w^5 ∧ negV (61*w) w ≤ 2^80*w^5 := by
    unfold posV negV
    obtain ⟨b,p,q⟩ := exists_nonneg_add_of_le h
    rw [← q]
    constructor <;> apply sub_nonneg.mp <;> ring_nf <;> positivity
  rw [abs_le]
  constructor <;> linarith only [a.1,a.2,l,u,f,g]

theorem movesV (v : Limit r) (h : 60 ≤ t) (k : t ≤ 61)
    (_s : 0 < w) (b : |t-r| * w ≤ 1) :
    |leadV t-leadV r| * w ≤ 2^80 := by
  have f : 0 ≤ r := by linarith only [v.1]
  have g : 0 ≤ t := by linarith only [h]
  have u : 0 ≤ 417314593146121*(t+r)+25130415365366400 := by positivity
  rw [show leadV t-leadV r=(417314593146121*(t+r)+25130415365366400)*(t-r)
      by unfold leadV;ring,abs_mul,abs_of_nonneg u,mul_assoc]
  exact (mul_le_of_le_one_right u b).trans (by linarith only [k,v.2.1])

theorem limit_value (l : Limit r) :
    18922500*leadU r=height r*leadV r := by
  have p := l.2.2
  unfold leadU leadV height
  unfold core at p
  linear_combination (-217256076701588710734751*r-23905607918933124511632000)*p

end
end A366724.Lumen
#print axioms A366724.Lumen.expandU
#print axioms A366724.Lumen.expandV
#print axioms A366724.Lumen.remainU
#print axioms A366724.Lumen.remainV
#print axioms A366724.Lumen.movesU
#print axioms A366724.Lumen.movesV
#print axioms A366724.Lumen.limit_value
end

/- LumenLimit -/
section
namespace A366724.Lumen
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
end A366724.Lumen
#print axioms A366724.Lumen.cap
#print axioms A366724.Lumen.controls
#print axioms A366724.Lumen.ratio
end

/- LumenPlace -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

open Plumb
open Briar.MW

def imageX (x m : ℤ) : ℚ := (smallX (-2684) (-57600) (-116) x m+192)/576

theorem capture (h : plane x m=0)
    (u : dx (-2684) (-116) x m ≠ 0) (v : hess (-2684) (-57600) (-116) x m ≠ 0) :
    (V x m:ℚ)*imageX x m=U x m := by
  have k := Thorn.exact_output u v
  simp only [Int.cast_ofNat,Int.cast_neg] at k
  have l := congrArg (Int.castRingHom ℚ) (expandU h)
  have r := congrArg (Int.castRingHom ℚ) (expandV h)
  simp only [map_mul,map_ofNat,map_add,Int.coe_castRingHom] at l r
  unfold imageX
  linear_combination (576*k+576*l-(smallX (-2684) (-57600) (-116) x m+192)*r)/21743271936

theorem linked_curve {z y : ℚ}
    (p : Plumb.affine (I:=invI (-2684) (-116))
      (J:=invJ (-2684) (-57600) (-116) 1536) z y) :
    (y/13824)^2=Briar.cubic ((z+192)/576) := by
  unfold Plumb.affine invI invJ at p
  unfold Briar.cubic
  linear_combination p/191102976

theorem regular (h : Fork.Ray 3 2 m) (p : 0<a) (f : Fork.AP a 3 2 m) :
    let u := Fork.Z a 3 2 m
    0<u ∧ plane u m=0 ∧ dx (-2684) (-116) u m ≠ 0 ∧
      hess (-2684) (-57600) (-116) u m ≠ 0 := by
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
    (u : dx (-2684) (-116) x m ≠ 0) (v : hess (-2684) (-57600) (-116) x m ≠ 0) :
    ∃ R : W.Point, R≠0 ∧ coord R=imageX x m := by
  have f : poly (-2684) (-57600) (-116) 1536 x m=0 := by
    unfold poly;unfold plane at h;linear_combination h
  have k : poly (-2684:ℚ) (-57600) (-116) 1536 x m=0 := by
    unfold poly at *
    exact_mod_cast f
  have p : dx (-2684:ℚ) (-116) x m ≠ 0 := by
    unfold dx at *
    exact_mod_cast u
  have r : hess (-2684:ℚ) (-57600) (-116) x m ≠ 0 := by
    simp only [hess,dx,dy] at v ⊢
    exact_mod_cast v
  obtain ⟨s,t⟩ := mapped k p r
  exact ⟨pt (linked_curve t),WeierstrassCurve.Affine.Point.some_ne_zero _,rfl⟩

def Address (x m : ℤ) (R : W.Point) :=
  plane x m=0 ∧ 0<x ∧ R≠0 ∧ (V x m:ℚ)*coord R=U x m

theorem address (h : Fork.Ray 3 2 m) (p : 0<a) (f : Fork.AP a 3 2 m) :
    ∃ R : W.Point, Address (Fork.Z a 3 2 m) m R := by
  obtain ⟨z,l,r,s⟩ := regular h p f
  obtain ⟨T,a,b⟩ := rational l r s
  exact ⟨T,l,z,a,by rw [b];exact capture l r s⟩

end
end A366724.Lumen
#print axioms A366724.Lumen.capture
#print axioms A366724.Lumen.linked_curve
#print axioms A366724.Lumen.regular
#print axioms A366724.Lumen.rational
#print axioms A366724.Lumen.address
end

/- LumenImage -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}
open Briar.MW
variable {R : W.Point}

theorem bounded (l : Limit r) (d : Address x m R) (g : 2^100 ≤ m) :
    m^6 ≤ U x m ∧ U x m ≤ 2^82*m^6 ∧ m^6 ≤ V x m ∧ V x m ≤ 2^82*m^6 := by
  obtain ⟨p,q⟩ := controls d.1 g d.2.1 l
  exact ⟨by exact_mod_cast p.above,by exact_mod_cast p.below,
    by exact_mod_cast q.above,by exact_mod_cast q.below⟩

theorem mulnum {U V : ℤ} {a : ℚ} (p : (V:ℚ)*a=U) : a.num ∣ U := by
  apply (Briar.prim a).dvd_of_dvd_mul_right
  refine ⟨V,?_⟩
  apply Int.cast_injective (α:=ℚ)
  push_cast
  rw [← p,← Rat.den_mul_eq_num]
  ring

theorem smaller (d : Address x m R) (g : 2^100 ≤ m) :
    ht R ≤ 2^82*m^6 := by
  obtain ⟨r,l⟩ := root
  obtain ⟨u,v,_⟩ := bounded l d g
  have mp : 0<m := by omega
  rw [ht,if_neg d.2.2.1]
  exact (Int.le_of_dvd (lt_of_lt_of_le (by positivity) u) (mulnum d.2.2.2)).trans v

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
end A366724.Lumen
#print axioms A366724.Lumen.bounded
#print axioms A366724.Lumen.mulnum
#print axioms A366724.Lumen.smaller
#print axioms A366724.Lumen.near
end
