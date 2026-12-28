import Mathlib.Algebra.Squarefree.Basic
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
namespace A366724.Rowan.Glyph

structure Bin where
  lo : ℕ
  hi : ℕ

def S : ℕ := 2^9216
def times : ℕ := 0x5b09bb314978c787a34dba988dd7d0b2c1f258da67b27a4495e298bf1b9a9e9d0a8e341abaeecf78f34a166da3444810292cc6057ec88fe3bba8c13cca4686f2607ac7aadd5fbbf88be4920700256677b63b3019dee9d72436ea35110dad257d6d4f5b332a93e273bca50fb5ae25a11ffb984dac1467eb221398b5d13ff02d554bdaf10f2559a522f54736f99ce15ec50dda182777b63ea1b9b30abf5990dbe52502331e860015e1a01f5d2249ea269e242eb55aaedef80b4f39be186deb36f25b6a04f6b8126b77d1329aee41ea218fa10d98c2fa2fdad5569ab6c11343382ef4e92908cb0ae5b6c31e0ee6556bac7dedd2198cb690d7235c26e539e9017411e9507e0ea2ecef77d849ebd95072fc13fb9b8ab53a2edc8c03a1044bda82f461c193f0bd82db957b1dcef23ae404eeccba35188d24bcf5d40538c0aca7d70458911154

def plus {R : Type} [CommSemiring R] (s u : R) :=
  6710886400000000*u*s^3

def minus {R : Type} [CommSemiring R] (s u : R) :=
  8531968000000000*u^3*s+1048576000000*u^2*s^2+2610253514854400*u^4

def same {R : Type} [CommSemiring R] (s u v : R) :=
  1677721600000000*s^4+4265984000000000*s^2*u*v+2711397772888304*u^2*v^2+2610253514854400*s*u*v*(u+v)

def rise (p q : ℕ) := p/q+1

def dub (a : Bin) : Bin :=
  ⟨S*(plus S a.lo-minus S a.hi)/same S a.hi a.hi,
   rise (S*(plus S a.hi-minus S a.lo)) (same S a.lo a.lo)⟩

def link (p a b : Bin) : Bin :=
  ⟨6400^4*S^4*(a.lo-b.hi+(b.lo-a.hi))^2/(p.hi*same S a.hi b.hi),
   rise (6400^4*S^4*(max (a.hi-b.lo) (b.hi-a.lo))^2) (p.lo*same S a.lo b.lo)⟩

abbrev Pair := Bin × Bin
def hop (p : Bin) (a : Pair) (b : Bool) : Pair :=
  if b then (link p a.1 a.2, dub a.2) else (dub a.1,link p a.1 a.2)

def run (p : Bin) : ℕ → ℕ → Pair
  | 0, _ => (⟨0,0⟩,p)
  | d+1, n => hop p (run p d (n/2)) (decide (n%2=1))

def result (p : Bin) := (run p 2583 times).1

def near (p : Bin) := decide (p.lo > 0 ∧ 100*4^1280*(result p).hi < S)
def far (p : Bin) := decide (p.lo > 0 ∧ S < 4*(result p).lo)

def exactBin (n d : ℕ) : Bin := ⟨n*S/d,rise (n*S) d⟩
def first := exactBin 6400 10438
def second := exactBin (6400*2369439930973992958746801605569) 20209470483198081637288732934605134
def F : ℕ := 0x1817909a9133b47e44f94950b0a7079e415aae9b7f4ed40f37985860c357aebab6aad0d5a212fdbbfcaaca43b46de2f9275e0e8ffe2b9689775cedb6c2c35dc608e857601d500bc15c29085ac99fbd8d67569a32118e60a68b1b54c50ca5841392e7b353a72d8022194f5425d9cb6dadc88720addb0391033d17b24a6947520820f39d4e60d1f68e5db9256f4a9293b507e7c0632a3f4edd4fbfc4dd1405888ed6b90847a6b7d040d801915cfc65103c22c905aab57e0e145c1a5e5bc23433f620235a96cb42b4fb5cd449d67b3808bb1afdbef2b0e384cad226d18d742b09dff54fb3f527bf891e3176a11e77784cfc4bf45263fc903fad2a33a35bd5eeb7c65ba5714cf848ad2f4b97d071b68f240903a25cd1d2c8ed7cd48b3168e40c97f616dd61048f9b461dc84648424c1df191f164ad9ecd4cdd42aca7cec3ed060cb8f1d5367b1baec4555ef5367c27db5dbb4767c79e4b7a9a4238deaeba556f482cd07683a3ad5fd210ff1dfa32e426c5035a9885a2a57ad1cdf1a89e9a26378a6d055b4802a430b969acb42fed7bda675a55f44ba115613f8252f8607b7dd5b9f7ee443d600753f26846c4c064c6b941046a41addcdc4268fa9edb4b2bb8703399db5ced343416417a843a7c9a581f157c6305d05587f694fe196a318f8f4b37ba9f18f38bb8868f663c103b09cb97793cb331e3e89cf4c3f798dd42e11e1a326bc09c0e4b067b3c9f8468edf4494a24b0e22b71df0291da1902f252cd20261855f56c4b04eee662309af5a5b2ed1cdc09f3a79611fa3260fcf6c4bcdae09097d3931210aba0a054ea2a2f0f9ec3aa8e8048fc6adcb605a89470f5f70a3722aea7c3e9d56be179aa1ac3c5f3b48959f5ac1ef9076b545623becf48209e82d6c7d5910b8a32399230210d273c2a9970bbfcab3b0b72c79417c41ef80c310365e735a2c1fff18a46e24cc7f1786fda04dd25b7f07ecb3f7317de613e8de1d61e1aae5959ac112f06fb1a95c003d5711a41ee95c272b2622e63a5e8fba0ac53e17314ca8b225819cab406d3471e295967462bd7f0b69457cba4d470255612fc8783822ef09016a99bdd96968b9ba1f436fbaea5cf778055fe8ffd40f5042574986fede40a385de4776ae965a1798c9712c748eeb3e7cb5625638caa5801b2a289082d27c786c0b3d16ea325813e69c40dcf652b54761570aeebcd8997d1d9e4f7faa0a200b1b12207d8ee7adf9585d70086d728c322d53236269b1a80955b3f22501b3f4e2ae9e23ca39d5138eb0c36b122672e443eaef167f40f63b47b7fb249c1c209dbcd13e446a2a913db047e473e4788bc629e41c5f5d738fdde81ad6cdfdff0deff7950a44eb11a84242802e28334f625d38a0f39ec7657db76b873848e3eb63545382b8524697c63e1c2bd781ea7f60422b66f1b2c01d27e54e6cc43f35bb18737a69981416075f4efeaffceaf6b741f0132e53e67f0d256f76ece5e9407a388004e7a5a5c7608ef4ee10991ae4e8d9ae5cf2fb84da0984e4485e434d523385a90cd9d5aabb451db8089ed950ec2d80541dbeb0b7ced9d5a307ecdef7396f29fad60477df667925517373f876d5dbca4f655b5595718b83f175e11694b14ab7f
def value (t : ℕ) := 448044019*t^2+10699833600*t*S+55301724061*S^2
def num := 6400*4730625*S^3
def wiggle : ℕ := 2^2216
def aim : Bin := ⟨num/value (F+1)-wiggle,rise num (value F)+wiggle⟩
end A366724.Rowan.Glyph

