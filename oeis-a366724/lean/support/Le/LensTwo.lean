import LensOne
namespace A366724.Vale.Lens

def F : ℕ := 0xecd45beab9c9d2536aee0f9d75bb0f5444b46985c47b0f15c36948be34113dd2820984535e56fbf430c9e758c3be9576ea9d33cb31e7c7647d53bcd265a7e22174a16c89e529837902a661893a9eec776454c864b6687332b5c20d40d1899c350bb556ed1e1058a454fa6baae250530a8fd34e4910067665b17abcd014c8848b6a49cac541506758d5feec0a3b75712aa0b1a978b3b4f8ca9e2515641c19bd758dc29be481182d33cc6cd030d21b1cfe7015d7ca13429aed192c18df9444728d41b37d6eb42d66c69a043becbabd2557a5ebb490338ee0c7ee0da3d178957e0b5be1b3dcf9084a8c437a4a7e90255cf0162043893c19d2819b57a07fa3afef3a50a415e2cd716e6c1a08f34e4131f3548958f19f266f0b7da29455683ff1dce813449d512b017024fb4fe6187c579d95ac8927e3db0d128b2139699bc6456c2d2910304ab08d9f550d8612aa7bb5ae5aabcc8e418c6f553e599e5f2220088f34542df2b6609a490722b8748fa399bc49b27b473af4e311d93610131c1bd0e8f0fe6b310327fbd2e4158b9f7029a1797b96f0f50e3688e749e5b236be2ee9b915a2c4e6ced0c1ecc61768e94860e1dc5bf492953ced2882583cab85ca6682bb7019463de4e708bf16982dd1f8217b554ba0bede9b8dfa4981022bfdd8f07ffc2e5d81fbb6f68f5d560c002ed4cb3d338e3866a0947b5e3d7f43127225db57068093a5f93226c09c00ab556baa7fcda609b4642514d3bbe624471e0d3b29d7a5af0bc00712e61171957b824524ba5de6a3dcdac6adfcee69bcba8ee94a59dc1b7eece7c946c81b78927aa6d9d900e91c5b05a77c0d091a01a4b116422cbaf1ec53f5554a59a7c70d03902c027c38f2c845b56bdf5ccd5f1ee7a5feb8b8c7e0d26a0ebc90a140949fb19066719fb4d92c2c881f588f120f5d16214f8772638c919ba7117a1b5e8bb4d2f4b096bafdd09fa328fedeb181f5cf130845607a9c5368d3a9842b3dd07cbfeb3f9507aac675d70aaa5503a6fa7e4472dfaac571aa027a399a0a9e1969b76c7cebdb76b2f7537f663c8345232f2a1d07aaf848fc7cd7ee115
def midT : ℕ := S*S/F
def loT := midT-6
def hiT := midT+6

def xp {R : Type} [CommSemiring R] (s x : R) :=
  155206348000*x^3*s+27425917200*x^2*s^2+569055520*x*s^3+92290352*s^4
def xn {R : Type} [CommSemiring R] (_s x : R) := 439441090000*x^4
def dp {R : Type} [CommSemiring R] (s x : R) := 160650*x*s^3+10891*s^4
def dn {R : Type} [CommSemiring R] (s x : R) := 96103125*x^4+13590250*x^3*s+2606475*x^2*s^2

def lowerN := 8000*(dp S loT-dn S hiT)
def upperN := 8000*(dp S hiT-dn S loT)
def lowerD := xp S loT-xn S hiT
def upperD := xp S hiT-xn S loT
def aim : Bin := ⟨lowerN*S/upperD,rise (upperN*S) lowerD⟩

set_option maxRecDepth 55000 in
set_option maxHeartbeats 35000000 in
theorem third_ok : near third=true := by decide +kernel

set_option maxRecDepth 55000 in
set_option maxHeartbeats 30000000 in
theorem two : near second=true := by decide +kernel

set_option maxRecDepth 55000 in
set_option maxHeartbeats 30000000 in
theorem three : far aim=true := by decide +kernel

theorem adequate : times < 2^2092 := by decide +kernel
theorem scale_pos : 0 < S := by decide +kernel

end A366724.Vale.Lens
#print axioms A366724.Vale.Lens.two
#print axioms A366724.Vale.Lens.three
#print axioms A366724.Vale.Lens.adequate

#print axioms A366724.Vale.Lens.third_ok
