import NetTree
namespace A366724.Inner

set_option maxRecDepth 16000 in
set_option maxHeartbeats 12000000 in
def cert100 : Cover := (.horiz (.horiz (.horiz (.horiz (.loop 8 [7,6,5]) (.loop 9 [8,7,6,4])) (.horiz (.vert (.loop 7 [0,4,9,8]) (.loop 3 [11,10,9,8,0])) (.vert (.horiz (.loop 3 [10,9,0]) (.loop 1 [3,0])) (.loop 1 [3,0])))) (.horiz (.loop 1 [2,0]) (.loop 3 [4,5,2]))) (.horiz (.horiz (.horiz (.loop 6 [7,8,4,2,5]) (.loop 2 [1,0])) (.horiz (.loop 2 [1,3]) (.loop 3 [2,4,0]))) (.horiz (.horiz (.loop 3 [2,0,4]) (.vert (.horiz (.loop 4 [3,1]) (.vert (.horiz (.loop 0 [4,6,2]) (.loop 5 [4,6,2])) (.loop 5 [4,6,0]))) (.loop 0 [5,4,3]))) (.horiz (.vert (.horiz (.loop 0 [5,4,3]) (.vert (.horiz (.loop 0 [5,4]) (.vert (.loop 10 [3,1,5,7]) (.horiz (.loop 1 [5,7,3]) (.vert (.loop 5 [7,10,1]) (.loop 8 [5,7,0]))))) (.horiz (.loop 7 [3,6,8,5]) (.loop 8 [5,7,0,6])))) (.vert (.loop 0 [6,5,4]) (.loop 5 [4,7,9,6]))) (.vert (.horiz (.vert (.horiz (.vert (.horiz (.loop 5 [7,10,0,8,12,13]) (.vert (.loop 0 [6,12,5,7]) (.horiz (.horiz (.loop 13 [14,4,0,8,12]) (.loop 7 [0,8,5])) (.loop 7 [0,8,5])))) (.loop 7 [0,8,5])) (.vert (.horiz (.vert (.loop 0 [8,12,5,7]) (.loop 7 [0,8,5])) (.loop 7 [1,8,5])) (.loop 8 [5,7,0,6]))) (.loop 4 [1,6,5])) (.vert (.horiz (.loop 8 [5,0,1,6]) (.vert (.loop 8 [5,0,1,6]) (.loop 0 [2,6,5]))) (.horiz (.vert (.loop 0 [1,6,5]) (.loop 8 [0,9,6])) (.vert (.horiz (.vert (.loop 2 [6,8,0]) (.loop 0 [1,12,6,8])) (.vert (.horiz (.loop 2 [6,8,0]) (.loop 12 [6,8,1])) (.loop 8 [1,9,6]))) (.loop 9 [6,8,0,2]))))) (.vert (.loop 5 [0,1,7,9,6]) (.horiz (.loop 1 [7,6,5]) (.loop 10 [7,6,0,8]))))))))
def region100 : Cell := ⟨100,149,2*S,101*S/32⟩

set_option maxRecDepth 16000 in
set_option maxHeartbeats 50000000 in
theorem good100 : check cert100 region100 = true := by decide +kernel

theorem cap100 {K v x m : ℕ} (f : Run K v x m) (hm : 1 ≤ m)
    (lo : 100 ≤ K) (hi : K < 150) (v0 : K+4 ≤ 2*v) : 606*m < 32*K^3 := by
  by_contra! bad
  have s : 12*m ≤ K^3 := by
    have a := Nat.mul_le_mul_right (K^2) (show 2*(K-v+2) ≤ K by have := f.vk;omega)
    linarith only [a,f.cap]
  refine sound good100 ?_ f
  refine ⟨by decide,lo,?_,?_,?_,?_,hm⟩
  · exact Nat.le_of_lt_succ hi
  · exact le_rfl
  · change 6*m*(2*262144) ≤ 262144*K^3
    omega
  · change 262144*K^3 ≤ 6*m*827392
    omega

set_option maxRecDepth 16000 in
set_option maxHeartbeats 12000000 in
def cert150 : Cover := (.horiz (.horiz (.horiz (.horiz (.loop 12 [11,10,9,8]) (.horiz (.loop 8 [14,13,12,11,10]) (.loop 1 [3,0]))) (.loop 4 [1,2,3])) (.horiz (.loop 2 [1,0]) (.horiz (.loop 3 [2,5,4]) (.horiz (.loop 6 [5,4,2]) (.vert (.loop 6 [5,3,7]) (.loop 7 [6,9,8])))))) (.horiz (.horiz (.horiz (.horiz (.vert (.loop 8 [7,6,5,1]) (.loop 9 [8,7,5,10])) (.vert (.horiz (.vert (.loop 0 [2,8,7]) (.loop 7 [1,9,8])) (.loop 7 [0,4,9,8])) (.horiz (.loop 8 [0,3,10,9]) (.loop 9 [0,3,11,10])))) (.horiz (.vert (.horiz (.vert (.loop 8 [0,1,4,9]) (.loop 3 [10,9,0])) (.vert (.horiz (.vert (.loop 1 [4,9,0]) (.loop 2 [10,9,0])) (.loop 4 [0,1])) (.loop 1 [4,0]))) (.horiz (.vert (.loop 3 [11,10,0]) (.loop 12 [11,0,3])) (.loop 1 [3,0]))) (.loop 1 [2,3,0]))) (.horiz (.loop 2 [3,4,5,1]) (.horiz (.loop 4 [5,6,0,3]) (.vert (.loop 1 [4,5,6,7]) (.loop 5 [6,7,8,9,0]))))) (.horiz (.horiz (.horiz (.vert (.horiz (.loop 5 [6,7,8,9,2]) (.vert (.loop 6 [7,2,5]) (.loop 1 [6,7,8,9]))) (.loop 6 [7,8,9,10,3])) (.loop 0 [2,1])) (.horiz (.vert (.horiz (.loop 2 [1,0]) (.loop 1 [3,2])) (.loop 2 [1,3])) (.loop 0 [3,2,1]))) (.horiz (.vert (.horiz (.vert (.horiz (.horiz (.loop 0 [3,5,1]) (.loop 4 [3,5,1])) (.loop 4 [3,5,0])) (.loop 3 [2,0,4])) (.vert (.horiz (.loop 0 [4,3,2]) (.loop 6 [2,5,7,4])) (.loop 1 [5,7,4,3]))) (.horiz (.loop 0 [4,3,2]) (.loop 0 [5,4,3,1]))) (.vert (.horiz (.vert (.horiz (.loop 0 [5,4,3]) (.vert (.horiz (.loop 0 [5,4,3]) (.horiz (.vert (.loop 1 [5,7,3]) (.loop 8 [5,7,3])) (.loop 7 [3,6,8,5]))) (.loop 7 [3,6,8,5]))) (.horiz (.horiz (.loop 0 [5,4,3]) (.loop 7 [3,6,8,5])) (.loop 5 [4,0,6,8]))) (.vert (.horiz (.loop 5 [4,1,6,8]) (.vert (.horiz (.loop 5 [4,1,6,8]) (.horiz (.loop 0 [2,6,5]) (.vert (.loop 0 [2,6,5]) (.horiz (.vert (.loop 2 [6,8,4]) (.loop 6 [8,0,1,12])) (.loop 12 [6,8,0,1]))))) (.horiz (.horiz (.loop 0 [1,6,5]) (.loop 6 [5,0,9,12])) (.vert (.loop 8 [14,15,0,9,12,6]) (.loop 1 [9,6,5]))))) (.horiz (.vert (.loop 1 [6,5,4]) (.loop 5 [4,7,9,6])) (.loop 0 [1,7,9,6,5])))) (.horiz (.vert (.loop 2 [6,5,4]) (.horiz (.loop 9 [6,5,4,7]) (.loop 3 [7,6,5]))) (.vert (.horiz (.loop 6 [5,3,7,9]) (.vert (.loop 1 [7,6,5]) (.loop 7 [6,5,8,10]))) (.horiz (.loop 5 [8,10,7,6]) (.vert (.loop 7 [6,0,8,10]) (.loop 7 [6,9,11,8]))))))))))
def region150 : Cell := ⟨150,229,2*S,33*S/8⟩

set_option maxRecDepth 16000 in
set_option maxHeartbeats 50000000 in
theorem good150 : check cert150 region150 = true := by decide +kernel

theorem cap150 {K v x m : ℕ} (f : Run K v x m) (hm : 1 ≤ m)
    (lo : 150 ≤ K) (hi : K < 230) (v0 : K+4 ≤ 2*v) : 198*m < 8*K^3 := by
  by_contra! bad
  have s : 12*m ≤ K^3 := by
    have a := Nat.mul_le_mul_right (K^2) (show 2*(K-v+2) ≤ K by have := f.vk;omega)
    linarith only [a,f.cap]
  refine sound good150 ?_ f
  refine ⟨by decide,lo,?_,?_,?_,?_,hm⟩
  · exact Nat.le_of_lt_succ hi
  · exact le_rfl
  · change 6*m*(2*262144) ≤ 262144*K^3
    omega
  · change 262144*K^3 ≤ 6*m*1081344
    omega

set_option maxRecDepth 16000 in
set_option maxHeartbeats 12000000 in
def cert230 : Cover := (.horiz (.horiz (.horiz (.horiz (.horiz (.loop 18 [17,16,15,14]) (.loop 15 [14,21,20,19,18,17,16])) (.loop 1 [2,3,4])) (.horiz (.loop 11 [7,8,9,10]) (.loop 4 [3,2]))) (.horiz (.horiz (.loop 5 [8,7,6]) (.horiz (.loop 11 [10,9,8,7,5]) (.vert (.loop 12 [11,10,9,8,6]) (.loop 15 [14,13,12,16])))) (.horiz (.horiz (.vert (.horiz (.loop 12 [11,0,2,7,13]) (.loop 1 [3,0])) (.loop 1 [3,5,0])) (.loop 1 [2,3,4])) (.loop 5 [6,7,3,4])))) (.horiz (.horiz (.horiz (.horiz (.vert (.loop 11 [7,8,9,10]) (.loop 0 [2,1])) (.loop 2 [1,3])) (.horiz (.loop 1 [4,3,2]) (.loop 3 [2,0,5,4]))) (.horiz (.horiz (.vert (.loop 4 [2,7,6,5]) (.loop 6 [5,9,8,7])) (.vert (.horiz (.loop 7 [6,5,2,8]) (.vert (.horiz (.loop 9 [8,7,6]) (.loop 8 [7,0,1,9])) (.loop 7 [0,1,10,9,8]))) (.horiz (.loop 8 [7,5,10,9]) (.vert (.loop 10 [9,8,6,11]) (.loop 12 [11,10,9,13]))))) (.horiz (.vert (.horiz (.vert (.horiz (.loop 9 [8,7,10,3]) (.vert (.horiz (.loop 0 [3,9,8]) (.loop 8 [1,10,9])) (.loop 10 [9,8,11,2]))) (.horiz (.loop 10 [9,8,0,3]) (.loop 11 [10,9,0,2]))) (.vert (.horiz (.loop 9 [0,1,4,10]) (.vert (.horiz (.loop 4 [10,9,1]) (.vert (.loop 1 [4,10,0]) (.horiz (.loop 1 [4,10,0]) (.loop 2 [11,10,0])))) (.loop 10 [0,1,3,11]))) (.horiz (.loop 10 [0,1,4,11]) (.vert (.loop 10 [0,2,5,11]) (.loop 11 [14,16,1,4,12]))))) (.horiz (.vert (.loop 9 [0,3,12,11,10]) (.loop 13 [12,11,10,14])) (.vert (.horiz (.loop 12 [11,0,1,3,13]) (.loop 2 [4,0])) (.loop 5 [15,14,13,12,0,2])))) (.vert (.horiz (.vert (.horiz (.loop 1 [2,4,0]) (.loop 1 [3,0])) (.loop 1 [2,4,0])) (.loop 2 [3,0,1])) (.loop 3 [0,1,2]))))) (.horiz (.horiz (.horiz (.loop 3 [4,1,2]) (.vert (.loop 4 [5,6,7,3,1]) (.loop 5 [6,7,8,4]))) (.horiz (.vert (.horiz (.loop 4 [0,5,6,7]) (.vert (.loop 6 [7,8,9,5,1]) (.loop 4 [7,8,9,10,6]))) (.horiz (.loop 7 [8,9,10,6,4]) (.vert (.loop 11 [7,8,9,10]) (.loop 7 [5,8,9,10])))) (.vert (.horiz (.vert (.loop 2 [7,8,9,1,0]) (.horiz (.loop 7 [8,9,10,11,2]) (.loop 8 [9,10,11,7,1]))) (.loop 0 [2,4,1])) (.horiz (.vert (.loop 0 [2,9,10,7,1]) (.loop 2 [1,0])) (.loop 2 [1,0]))))) (.horiz (.horiz (.vert (.horiz (.vert (.horiz (.vert (.horiz (.loop 1 [3,8,9,10]) (.loop 2 [1,3,8])) (.loop 8 [2,9,10,11,3])) (.loop 5 [2,1,3])) (.loop 2 [1,3,5])) (.loop 0 [3,2,1])) (.loop 0 [3,2,1])) (.vert (.horiz (.loop 2 [1,4,6,3]) (.loop 0 [4,3,2])) (.horiz (.loop 7 [4,3,2,5]) (.loop 2 [0,5,4,3])))) (.horiz (.vert (.horiz (.vert (.loop 5 [7,4,3,2,0]) (.loop 8 [5,4,3,6])) (.vert (.loop 3 [6,8,5,4]) (.horiz (.vert (.loop 6 [8,5,4,9,2]) (.loop 9 [6,5,4,7])) (.loop 9 [6,5,4,7])))) (.horiz (.vert (.loop 0 [5,4,7,9,6]) (.loop 6 [5,8,10,7,2])) (.vert (.loop 4 [2,0,6,5]) (.loop 4 [2,7,6,5])))) (.vert (.horiz (.vert (.horiz (.vert (.loop 7 [0,6,8,5,4]) (.loop 5 [4,7,9,6])) (.loop 5 [4,7,9,6])) (.horiz (.vert (.loop 5 [4,7,9,6]) (.horiz (.loop 9 [6,5,8,10,7]) (.loop 10 [7,6,5,8]))) (.vert (.horiz (.loop 6 [5,8,10,0,7,9]) (.vert (.loop 9 [6,5,8,10,7]) (.loop 6 [5,8,10,7]))) (.loop 6 [5,8,10,7])))) (.vert (.horiz (.vert (.loop 0 [7,9,6,5,4]) (.horiz (.loop 8 [0,7,9,6,5]) (.vert (.loop 8 [10,7,9,6,5]) (.loop 6 [5,8,10,7])))) (.vert (.horiz (.vert (.loop 6 [5,0,7,9]) (.loop 6 [5,0,7,9])) (.vert (.horiz (.loop 6 [5,0,7,9]) (.vert (.loop 6 [5,1,7,9]) (.loop 8 [10,7,9,6,5]))) (.horiz (.vert (.loop 8 [10,7,9,6,5]) (.loop 9 [5,8,10,7,13])) (.vert (.horiz (.horiz (.loop 9 [5,8,10,7]) (.loop 9 [5,8,10,17,13])) (.loop 6 [5,8,10,7])) (.loop 6 [5,8,10,7]))))) (.horiz (.vert (.loop 9 [5,8,10,7,13]) (.loop 6 [5,8,10,7])) (.loop 6 [5,8,10,7])))) (.horiz (.vert (.loop 6 [5,8,10,7]) (.horiz (.loop 7 [6,9,11,4,8,10]) (.vert (.loop 9 [11,0,1,7,6]) (.horiz (.loop 7 [6,9,11,1]) (.loop 11 [8,7,6,9]))))) (.vert (.horiz (.loop 8 [10,7,6,11,4]) (.vert (.loop 0 [8,10,7,6]) (.loop 8 [14,10,7,6,9,11]))) (.horiz (.vert (.loop 7 [6,9,11,8,14]) (.loop 7 [6,9,11,8])) (.vert (.horiz (.vert (.loop 7 [6,9,11,8,14]) (.loop 7 [6,9,11,8])) (.loop 7 [6,9,11,8])) (.loop 7 [6,9,11,8]))))))) (.horiz (.vert (.horiz (.loop 8 [2,7,6,5]) (.vert (.loop 1 [7,6,9,11,4]) (.loop 11 [8,7,6,9]))) (.loop 6 [5,3,8,7])) (.vert (.horiz (.loop 6 [5,1,8,7]) (.vert (.loop 7 [6,9,2,8]) (.horiz (.loop 10 [5,2,8,7]) (.loop 8 [7,10,0,9])))) (.horiz (.loop 7 [6,0,9,8]) (.vert (.loop 8 [7,5,1,9]) (.loop 9 [8,11,6,10])))))))))))
def region230 : Cell := ⟨230,399,2*S,327*S/64⟩

set_option maxRecDepth 16000 in
set_option maxHeartbeats 50000000 in
theorem good230 : check cert230 region230 = true := by decide +kernel

theorem cap230 {K v x m : ℕ} (f : Run K v x m) (hm : 1 ≤ m)
    (lo : 230 ≤ K) (hi : K < 400) (v0 : K+4 ≤ 2*v) : 1962*m < 64*K^3 := by
  by_contra! bad
  have s : 12*m ≤ K^3 := by
    have a := Nat.mul_le_mul_right (K^2) (show 2*(K-v+2) ≤ K by have := f.vk;omega)
    linarith only [a,f.cap]
  refine sound good230 ?_ f
  refine ⟨by decide,lo,?_,?_,?_,?_,hm⟩
  · exact Nat.le_of_lt_succ hi
  · exact le_rfl
  · change 6*m*(2*262144) ≤ 262144*K^3
    omega
  · change 262144*K^3 ≤ 6*m*1339392
    omega

set_option maxRecDepth 16000 in
set_option maxHeartbeats 12000000 in
def cert400 : Cover := (.horiz (.horiz (.horiz (.horiz (.loop 31 [30,34,33,32]) (.loop 11 [7,8,9,10])) (.horiz (.loop 6 [5,4]) (.loop 11 [10,9,8,7]))) (.horiz (.horiz (.horiz (.loop 13 [18,17,16,15,14]) (.loop 0 [2,4])) (.loop 6 [7,8,9,5])) (.horiz (.loop 1 [0,3,2]) (.horiz (.loop 7 [6,9,8]) (.loop 9 [8,7,6,11,10]))))) (.horiz (.horiz (.horiz (.horiz (.horiz (.loop 11 [15,14,13,12]) (.loop 15 [14,13,12,11,0,2,5,16])) (.loop 1 [2,3,4,0])) (.horiz (.loop 6 [7,8,9,4,5]) (.horiz (.loop 11 [7,8,9,10]) (.loop 7 [5,8,9,10])))) (.horiz (.horiz (.horiz (.loop 7 [1,0,4,9]) (.loop 5 [2,1,3])) (.loop 1 [4,3,2])) (.horiz (.loop 2 [0,6,5,4,3]) (.horiz (.loop 6 [5,9,8,7]) (.horiz (.loop 8 [7,5,10,9]) (.loop 11 [10,9,8,7,5])))))) (.horiz (.horiz (.horiz (.horiz (.horiz (.vert (.loop 8 [0,1,11,10,9]) (.loop 12 [11,10,9,13])) (.vert (.loop 9 [0,2,12,11,10]) (.loop 3 [13,12,11,10,0]))) (.horiz (.vert (.horiz (.loop 1 [4,12,11,10]) (.loop 12 [11,0,1,3,13])) (.loop 11 [1,4,14,13,12])) (.vert (.horiz (.loop 2 [5,13,12,0]) (.loop 2 [5,0])) (.loop 14 [13,0,2,5,15])))) (.loop 2 [3,4,0,1])) (.horiz (.horiz (.loop 4 [5,6,7,3]) (.loop 5 [6,7,8,4])) (.horiz (.horiz (.loop 6 [7,8,9,10]) (.loop 7 [2,5,8,9,10,11,12])) (.horiz (.vert (.horiz (.loop 2 [5,9,10,11,0]) (.loop 8 [9,10,11,12,13])) (.loop 7 [5,8,9,10])) (.vert (.horiz (.loop 7 [5,8,9,10]) (.loop 7 [1,3,0,2])) (.loop 4 [7,10,11,12,13,14,15,16])))))) (.horiz (.horiz (.horiz (.horiz (.vert (.horiz (.loop 0 [4,7,3]) (.vert (.loop 4 [7,1,0]) (.loop 7 [11,12,13,14,16]))) (.loop 15 [7,5,8,11,12,13,14])) (.loop 0 [2,4,1])) (.horiz (.loop 0 [2,4,1]) (.loop 5 [2,1,0]))) (.horiz (.horiz (.loop 2 [1,6,3,5]) (.loop 1 [4,6,3,2])) (.loop 2 [1,0,4,3]))) (.horiz (.horiz (.loop 3 [2,0,5,4]) (.horiz (.loop 3 [1,6,5,4]) (.vert (.horiz (.loop 2 [0,6,5,4]) (.loop 7 [6,9,11,8,3])) (.loop 4 [2,7,6,5])))) (.horiz (.horiz (.vert (.loop 5 [4,0,7,6]) (.loop 5 [3,8,7,6])) (.vert (.horiz (.vert (.horiz (.loop 9 [4,0,7,6]) (.loop 9 [3,8,7,6])) (.loop 9 [0,8,7,6])) (.loop 6 [5,0,8,7])) (.vert (.loop 10 [5,2,8,7]) (.loop 7 [6,4,9,8])))) (.horiz (.vert (.horiz (.vert (.loop 6 [4,1,8,7]) (.horiz (.loop 10 [5,1,8,7]) (.loop 10 [0,9,8,7]))) (.vert (.horiz (.vert (.loop 8 [7,10,0,2]) (.horiz (.loop 8 [7,10,0,2]) (.loop 10 [0,9,8,7]))) (.vert (.horiz (.vert (.loop 8 [7,10,0,2]) (.horiz (.loop 8 [7,10,0,2]) (.vert (.loop 8 [7,10,0,2]) (.loop 8 [7,10,0,9])))) (.vert (.horiz (.loop 8 [7,10,0,2]) (.vert (.loop 8 [13,18,23,24,2,20]) (.horiz (.vert (.loop 10 [2,8,7]) (.loop 8 [7,10,0,9])) (.loop 8 [7,10,0,9])))) (.loop 8 [7,10,0,9]))) (.loop 8 [7,10,0,9]))) (.loop 7 [6,1,9,8]))) (.vert (.loop 0 [2,9,8,7,6]) (.loop 8 [7,5,10,9]))) (.vert (.horiz (.vert (.horiz (.vert (.horiz (.vert (.horiz (.vert (.horiz (.loop 8 [13,18,23,24,9,20]) (.horiz (.vert (.loop 18 [23,2,20,8,13]) (.loop 8 [7,10,0,9])) (.loop 8 [7,10,0,9]))) (.loop 8 [7,10,0,9])) (.loop 8 [7,10,0,9])) (.loop 8 [7,10,0,9])) (.loop 0 [9,8,7])) (.loop 8 [7,10,1,9])) (.loop 8 [7,0,1,9])) (.loop 11 [6,3,9,8])) (.vert (.horiz (.loop 8 [7,0,2,9]) (.vert (.loop 9 [8,11,0,2]) (.horiz (.loop 9 [8,11,0,3]) (.vert (.loop 0 [3,9,8]) (.loop 9 [12,14,7,0,3,25,26]))))) (.horiz (.vert (.loop 9 [8,11,0,3]) (.loop 9 [8,11,0,10])) (.loop 9 [8,0,1,10,15])))) (.vert (.loop 7 [0,2,10,9,8]) (.horiz (.loop 9 [8,7,2,10]) (.loop 14 [16,10,9,8,0,2])))))))))))
def region400 : Cell := ⟨400,509,2*S,49*S/8⟩

set_option maxRecDepth 16000 in
set_option maxHeartbeats 50000000 in
theorem good400 : check cert400 region400 = true := by decide +kernel

theorem cap400 {K v x m : ℕ} (f : Run K v x m) (hm : 1 ≤ m)
    (lo : 400 ≤ K) (hi : K < 510) (v0 : K+4 ≤ 2*v) : 294*m < 8*K^3 := by
  by_contra! bad
  have s : 12*m ≤ K^3 := by
    have a := Nat.mul_le_mul_right (K^2) (show 2*(K-v+2) ≤ K by have := f.vk;omega)
    linarith only [a,f.cap]
  refine sound good400 ?_ f
  refine ⟨by decide,lo,?_,?_,?_,?_,hm⟩
  · exact Nat.le_of_lt_succ hi
  · exact le_rfl
  · change 6*m*(2*262144) ≤ 262144*K^3
    omega
  · change 262144*K^3 ≤ 6*m*1605632
    omega

set_option maxRecDepth 16000 in
set_option maxHeartbeats 12000000 in
def cert510 : Cover := (.horiz (.horiz (.horiz (.horiz (.loop 41 [40,39,38,43,42]) (.loop 10 [8,9])) (.horiz (.loop 8 [11,10,9]) (.horiz (.loop 17 [16,15,14,12,18]) (.loop 4 [6,0,2])))) (.horiz (.horiz (.loop 10 [6,7,8,9]) (.loop 1 [5,4,3,2])) (.horiz (.horiz (.loop 11 [15,14,13,12]) (.horiz (.loop 15 [14,18,17,16]) (.loop 1 [3,5,0]))) (.horiz (.loop 5 [6,7,8,3,4]) (.loop 11 [7,8,9,10]))))) (.horiz (.horiz (.horiz (.horiz (.horiz (.loop 9 [7,10,8,11]) (.loop 2 [4,6,3])) (.loop 3 [2,5,4])) (.horiz (.horiz (.loop 6 [9,8,7]) (.loop 11 [10,9,8,7])) (.horiz (.loop 7 [13,12,11,10,9]) (.horiz (.loop 6 [14,13,12,11,0,2]) (.loop 15 [14,13,0,1,3,6,16]))))) (.horiz (.horiz (.loop 3 [4,0,1,2]) (.horiz (.loop 6 [7,8,9,10,5]) (.loop 11 [7,8,9,10]))) (.horiz (.horiz (.loop 8 [11,12,13,14,15,16,10,7,5]) (.horiz (.loop 0 [2,6,9,7,3]) (.loop 0 [2,4,1]))) (.horiz (.loop 2 [1,0,3,5]) (.loop 4 [3,2,1]))))) (.horiz (.horiz (.horiz (.horiz (.loop 3 [2,6,5,4]) (.horiz (.loop 4 [2,7,6,5]) (.loop 5 [3,8,7,6]))) (.horiz (.horiz (.loop 6 [4,9,8,7]) (.loop 10 [9,8,7,5,2])) (.horiz (.horiz (.loop 9 [8,6,11,10]) (.vert (.loop 8 [0,2,11,10,9]) (.loop 9 [0,1,12,11,10]))) (.horiz (.loop 4 [12,11,10,9,0,1]) (.vert (.loop 11 [10,0,1,4,12]) (.loop 11 [0,1,4,13,12])))))) (.horiz (.horiz (.horiz (.horiz (.vert (.horiz (.vert (.loop 1 [4,12,11,0]) (.loop 0 [1,3,13,12,15])) (.loop 1 [4,13,12,11])) (.vert (.loop 2 [5,13,12,0]) (.loop 13 [12,0,1,3,14]))) (.vert (.horiz (.loop 2 [5,13,12,0]) (.vert (.loop 0 [1,2,5,13,16]) (.loop 1 [3,14,13,16]))) (.loop 13 [0,1,3,6,14]))) (.horiz (.vert (.horiz (.vert (.horiz (.loop 2 [5,13,0,1]) (.loop 1 [2,5,0])) (.loop 1 [3,6,0])) (.loop 1 [3,5,0])) (.loop 1 [3,5,0])) (.loop 1 [2,4,0]))) (.loop 1 [2,3,4,0])) (.horiz (.loop 6 [7,8,9,3,4,5]) (.horiz (.loop 8 [9,10,11,5,6,7]) (.loop 9 [10,11,12,6,7,8]))))) (.horiz (.horiz (.horiz (.horiz (.loop 4 [0,5,9,10,11,12,13,7]) (.loop 5 [1,6,10,11,12,13,14,8])) (.horiz (.vert (.loop 9 [6,2,7,11,12,13,14,15]) (.horiz (.loop 15 [0,2,7,11,12,13,14]) (.loop 15 [16,7,1,8,12,13,14]))) (.vert (.horiz (.horiz (.loop 4 [7,3,0]) (.loop 14 [15,10,1,3,8,12,13])) (.loop 15 [17,1,5,8,12,13,14])) (.loop 2 [4,9,13,14,15,16,1,3,0])))) (.horiz (.horiz (.loop 4 [1,3,0,2]) (.vert (.horiz (.loop 3 [5,10,2,4,1]) (.loop 4 [1,0,5,2])) (.loop 4 [1,0,5,2]))) (.horiz (.loop 2 [1,0,3,5]) (.vert (.horiz (.vert (.loop 4 [6,3,5,7,1]) (.loop 7 [4,6,3,5])) (.loop 7 [4,6,3,2])) (.loop 6 [3,2,5,7,4]))))) (.horiz (.horiz (.horiz (.vert (.horiz (.vert (.horiz (.loop 3 [2,7,0]) (.horiz (.loop 6 [8,2,5,7,4]) (.loop 21 [15,3,8,13,17,18,19,20]))) (.loop 12 [3,2,5,7,18,19,20,21])) (.loop 7 [4,3,8,5])) (.horiz (.vert (.horiz (.loop 8 [5,7,0,3]) (.loop 7 [4,3,8,5])) (.loop 7 [4,3,8,5])) (.loop 8 [1,4,3,6]))) (.loop 2 [1,0,4,3])) (.horiz (.loop 3 [2,0,5,4]) (.vert (.horiz (.vert (.horiz (.loop 0 [5,8,10,3,1]) (.loop 6 [5,8,10,3,1])) (.loop 6 [5,8,10,3,1])) (.loop 3 [0,6,5,4])) (.loop 3 [1,6,5,4])))) (.horiz (.horiz (.vert (.horiz (.vert (.loop 0 [6,9,11,4,2]) (.loop 6 [5,8,3,7,12])) (.loop 7 [6,5,4,8,1])) (.loop 5 [4,2,0,7,6])) (.vert (.horiz (.vert (.horiz (.loop 4 [0,7,6,9]) (.vert (.loop 9 [4,1,7,6]) (.loop 5 [3,8,13,7,10,12]))) (.loop 3 [8,13,7,6,5])) (.loop 11 [13,7,6,5,3,8])) (.horiz (.loop 5 [3,8,7,6]) (.loop 12 [14,8,7,6,5,9])))) (.horiz (.vert (.horiz (.vert (.horiz (.loop 10 [5,1,8,7]) (.vert (.loop 10 [5,2,8,7]) (.loop 6 [4,9,14,8,11,13]))) (.loop 4 [9,14,8,7,6])) (.vert (.loop 14 [8,7,6,0,2,12]) (.horiz (.loop 6 [1,12,14,8,7]) (.loop 11 [6,1,9,8])))) (.horiz (.vert (.loop 12 [14,8,7,6,4,9]) (.loop 11 [6,0,9,8])) (.vert (.loop 7 [6,2,9,8]) (.horiz (.loop 7 [6,2,9,8]) (.loop 7 [0,1,13,9,8]))))) (.vert (.horiz (.vert (.horiz (.loop 11 [6,2,9,8]) (.vert (.loop 9 [8,11,0,3]) (.loop 9 [8,11,0,1,15]))) (.loop 15 [9,8,7,0,1,13])) (.vert (.loop 13 [15,9,8,7,0,3]) (.horiz (.loop 13 [15,9,8,7,11,3]) (.loop 9 [12,7,3,10,13])))) (.horiz (.vert (.horiz (.loop 13 [15,9,8,7,0,1]) (.loop 7 [11,3,13,9,8])) (.loop 11 [2,10,9,8,7])) (.vert (.horiz (.loop 9 [8,0,2,10]) (.loop 16 [10,9,8,0,1,14])) (.horiz (.vert (.loop 9 [8,0,3,10]) (.loop 8 [12,1,14,10,9])) (.loop 8 [0,3,14,10,9]))))))))))))
def region510 : Cell := ⟨510,599,2*S,57*S/8⟩

set_option maxRecDepth 16000 in
set_option maxHeartbeats 50000000 in
theorem good510 : check cert510 region510 = true := by decide +kernel

theorem cap510 {K v x m : ℕ} (f : Run K v x m) (hm : 1 ≤ m)
    (lo : 510 ≤ K) (hi : K < 600) (v0 : K+4 ≤ 2*v) : 342*m < 8*K^3 := by
  by_contra! bad
  have s : 12*m ≤ K^3 := by
    have a := Nat.mul_le_mul_right (K^2) (show 2*(K-v+2) ≤ K by have := f.vk;omega)
    linarith only [a,f.cap]
  refine sound good510 ?_ f
  refine ⟨by decide,lo,?_,?_,?_,?_,hm⟩
  · exact Nat.le_of_lt_succ hi
  · exact le_rfl
  · change 6*m*(2*262144) ≤ 262144*K^3
    omega
  · change 262144*K^3 ≤ 6*m*1867776
    omega

end A366724.Inner
#print axioms A366724.Inner.cap100
#print axioms A366724.Inner.cap150
#print axioms A366724.Inner.cap230
#print axioms A366724.Inner.cap400
#print axioms A366724.Inner.cap510
