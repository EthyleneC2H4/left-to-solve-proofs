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
namespace A366724.Briar.Mica

structure Bin where
  lo : ℕ
  hi : ℕ

def S : ℕ := 2^6144
def times : ℕ := 0x5da7d5c1405006751561a439f3b2e95726c418b98c774572c0224b96ac228e425df69acc65b4b5132ab28d570731c53f507d542999cfcf6e84dd37b00eeba2d6dc5449f7889b86bbbb0defa99281618b6b2ed13a775eafacb54a40adbc1d25704738d11a10f6387574b85f30ddf927a2da5ab98a1f4a59257545e9a95847caf03035c948beaf511555e92a0f5e279fd4b2edc776d461e20e3c1cbd871ce8ee9a0d3

def plus {R : Type} [CommSemiring R] (s u : R) :=
  40000000000000000*u*s^3

def minus {R : Type} [CommSemiring R] (s u : R) :=
  50487024000000000*u^3*s+4000000000000*u^2*s^2+41753188496160000*u^4

def same {R : Type} [CommSemiring R] (s u v : R) :=
  10000000000000000*s^4+25243512000000000*s^2*u*v+15926697133503984*u^2*v^2+41753188496160000*s*u*v*(u+v)

def rise (p q : ℕ) := p/q+1

def dub (a : Bin) : Bin :=
  ⟨S*(plus S a.lo-minus S a.hi)/same S a.hi a.hi,
   rise (S*(plus S a.hi-minus S a.lo)) (same S a.lo a.lo)⟩

def link (p a b : Bin) : Bin :=
  ⟨10000^4*S^4*(a.lo-b.hi+(b.lo-a.hi))^2/(p.hi*same S a.hi b.hi),
   rise (10000^4*S^4*(max (a.hi-b.lo) (b.hi-a.lo))^2) (p.lo*same S a.lo b.lo)⟩

abbrev Pair := Bin × Bin
def hop (p : Bin) (a : Pair) (b : Bool) : Pair :=
  if b then (link p a.1 a.2, dub a.2) else (dub a.1,link p a.1 a.2)

def run (p : Bin) : ℕ → ℕ → Pair
  | 0, _ => (⟨0,0⟩,p)
  | d+1, n => hop p (run p d (n/2)) (decide (n%2=1))

def result (p : Bin) := (run p 1291 times).1

def near (p : Bin) := decide (p.lo > 0 ∧ 100*4^1280*(result p).hi < S)
def far (p : Bin) := decide (p.lo > 0 ∧ S < 4*(result p).lo)

def exactBin (n d : ℕ) : Bin := ⟨n*S/d,rise (n*S) d⟩
def first := exactBin (10000*13244930793544129) 188174522099591088810
def F : ℕ := 0x3c52ade448a2968ca069a6484c1a7bcb821782193e60da908195bb40522e3fe2d2ef24b169974dc55b1be79cf15b664451210e2504716ba07ed1f27eed39541fb5fa37fef1dfa4b66105a2e08ca7e1a72eb44965e1748b6dd113bfe92a9f5b22dfad1e8ca4ed5ff311cce931096ebd1d7c3d3e6b45371610be5c13f82ca3f53e2797e8a0e3cb7d2b22f57e148798eae477a2ba21f269df38a9ecfe75e1ff3caa04829b240a07ca51bb113427ba59fed1378eea7eb40a6611a7acd83552bf05bdc7297fcb6f0858e5291760290e7e4159e4c23e1b11d6b158dd9b7303ad8ab84cd4069bf502ee730e07c93dda9adf11773f8723f626c846262ecea230beee8aee43248868a439a6aa3652b8b2f326e654dfedc41f180899f41b5f1b18c362c9194abe69a5e90dd191d6a07a8a705c867c87ce5be5df69b7c77ab20135a7b8e15fa895fc1f6ebd832077bd2a729698a23f63d6b0f17cee04356e34dc59d7d96d343c284fb068fe447dc9421157dc1f51c90f691e7f5ed6ceef36acc955c2143200dbb1526fad8020ea9b1037b21ff4d87f599b3a8b4d867c673064b6806321ca3b478c664b491459b87bc73e6940808780723324cf863aed25ae58655ef1a0e57b04bba3b4f7b4be1f7d5e00892e39f38ad9d393010e8639f81e418a81c8d36c255aea2bafec1fe849a789f398574d07476c8c6a13d64da3e57aa86659ac692119fcbaa413817f4eed609130eade2601ab07889d61d8b6086dd1c82f580b213739b7e369f5101eab9ef28d3c0a15a2f06c9306325a52153a475cb96ae542afcaec1d7a324e36f2da73879655dbd853567560b5d2f207c1481043cb19eb5a696a7c0c7cdce0446a47d91168382014a6131103a2a2731fe430ed601ba838a52334832d9d3de7bfabe17ae64ba94ff49462be36fe8370cbaac67e8228f9f5e976d4edd8a1637ea9e942b9ae08026c7bcbc23b9e8a1d2189c216f98c3b067bbad5a3e04b4a998efc2d2d0d31d408f90669a5ab151f377d89f0a0e8bec59f378116945a988c2ce4e762e140d7d1fa09639d43eaabab4c7282b32b1aaeb428b632ed297437
def value (t : ℕ) := 520605031*t^2+25933881600*t*S+149627481796*S^2
def num := 10000*18922500*S^3
def wiggle : ℕ := 2^2304
def aim : Bin := ⟨num/value (F+1)-wiggle,rise num (value F)+wiggle⟩
end A366724.Briar.Mica
