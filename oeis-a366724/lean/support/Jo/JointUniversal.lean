import JointBook0
import JointBook1
import JointBook2
import JointBook3
import JointBook4
import JointBook5
import JointBook6
namespace A366724.Joint

set_option maxHeartbeats 2400000 in
theorem rare1 {p n : ℕ} (hp : p.Prime) (a : 13 ≤ p) (e : p-1 ∣ n*2) : ¬ Model n 1 := by
  intro m
  let _ : Fact p.Prime := ⟨hp⟩
  have h := block m e [2,3,5,17,19,29,79,491,757,1693,1789,9521,903037] (by decide +kernel)
  have t : ∀ q ∈ [2,3,5,17,19,29,79,491,757,1693,1789,9521,903037], Nat.Prime q := by
    intro q hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact prime2
    · exact prime3
    · exact prime5
    · exact prime17
    · exact prime19
    · exact prime29
    · exact prime79
    · exact prime491
    · exact prime757
    · exact prime1693
    · exact prime1789
    · exact prime9521
    · exact prime903037
  have v := member_prime hp t h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at v
  rcases v with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · omega
  · omega
  · omega
  · exact kill2q5n1r1 e (by decide) m
  · exact kill2q7n2r1 e (by decide) m
  · exact kill2q43n3r1 e (by decide) m
  · exact kill2q7n2r1 e (by decide) m
  · exact kill2q11n2r1 e (by decide) m
  · exact kill2q7n1r1 e (by decide) m
  · exact kill2q7n1r1 e (by decide) m
  · exact kill2q7n1r1 e (by decide) m
  · exact kill2q5n1r1 e (by decide) m
  · exact kill2q7n1r1 e (by decide) m

set_option maxHeartbeats 2400000 in
theorem rare2 {p n : ℕ} (hp : p.Prime) (a : 13 ≤ p) (e : p-1 ∣ n*2) : ¬ Model n 2 := by
  intro m
  let _ : Fact p.Prime := ⟨hp⟩
  have h := block m e [2,3,5,7,17,67,331,619,1789,2017,9521,59921,2377379,16696949] (by decide +kernel)
  have t : ∀ q ∈ [2,3,5,7,17,67,331,619,1789,2017,9521,59921,2377379,16696949], Nat.Prime q := by
    intro q hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact prime2
    · exact prime3
    · exact prime5
    · exact prime7
    · exact prime17
    · exact prime67
    · exact prime331
    · exact prime619
    · exact prime1789
    · exact prime2017
    · exact prime9521
    · exact prime59921
    · exact prime2377379
    · exact prime16696949
  have v := member_prime hp t h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at v
  rcases v with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · omega
  · omega
  · omega
  · omega
  · exact kill2q13n3r2 e (by decide) m
  · exact kill2q23n2r2 e (by decide) m
  · exact kill2q11n2r2 e (by decide) m
  · exact kill2q1237n4r2 e (by decide) m
  · exact kill2q13n2r2 e (by decide) m
  · exact kill2q13n1r2 e (by decide) m
  · exact kill2q11n1r2 e (by decide) m
  · exact kill2q11n1r2 e (by decide) m
  · exact kill2q23773781n20r2 e (by decide) m
  · exact kill2q141924059n17r2 e (by decide) m

set_option maxHeartbeats 2400000 in
theorem rare3 {p n : ℕ} (hp : p.Prime) (a : 13 ≤ p) (e : p-1 ∣ n*2) : ¬ Model n 3 := by
  intro m
  let _ : Fact p.Prime := ⟨hp⟩
  have h := block m e [2,3,5,7,11,19,43,79,269,1123,1789,2441,4969,5501,9521,30187,208189] (by decide +kernel)
  have t : ∀ q ∈ [2,3,5,7,11,19,43,79,269,1123,1789,2441,4969,5501,9521,30187,208189], Nat.Prime q := by
    intro q hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact prime2
    · exact prime3
    · exact prime5
    · exact prime7
    · exact prime11
    · exact prime19
    · exact prime43
    · exact prime79
    · exact prime269
    · exact prime1123
    · exact prime1789
    · exact prime2441
    · exact prime4969
    · exact prime5501
    · exact prime9521
    · exact prime30187
    · exact prime208189
  have v := member_prime hp t h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at v
  rcases v with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact kill2q37n4r3 e (by decide) m
  · exact kill2q127n6r3 e (by decide) m
  · exact kill2q53n4r3 e (by decide) m
  · exact kill2q7n3r3 e (by decide) m
  · exact kill2q23n2r3 e (by decide) m
  · exact kill2q7n1r3 e (by decide) m
  · exact kill2q11n1r3 e (by decide) m
  · exact kill2q7n1r3 e (by decide) m
  · exact kill2q11n1r3 e (by decide) m
  · exact kill2q11n1r3 e (by decide) m
  · exact kill2q37n4r3 e (by decide) m
  · exact kill2q7n1r3 e (by decide) m

set_option maxHeartbeats 2400000 in
theorem rare4 {p n : ℕ} (hp : p.Prime) (a : 13 ≤ p) (e : p-1 ∣ n*2) : ¬ Model n 4 := by
  intro m
  let _ : Fact p.Prime := ⟨hp⟩
  have h := block m e [2,3,5,7,17,19,23,53,127,223,521,1051,1439,1789,2267,9521,11533549] (by decide +kernel)
  have t : ∀ q ∈ [2,3,5,7,17,19,23,53,127,223,521,1051,1439,1789,2267,9521,11533549], Nat.Prime q := by
    intro q hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact prime2
    · exact prime3
    · exact prime5
    · exact prime7
    · exact prime17
    · exact prime19
    · exact prime23
    · exact prime53
    · exact prime127
    · exact prime223
    · exact prime521
    · exact prime1051
    · exact prime1439
    · exact prime1789
    · exact prime2267
    · exact prime9521
    · exact prime11533549
  have v := member_prime hp t h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at v
  rcases v with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · omega
  · omega
  · omega
  · omega
  · exact kill2q97n12r4 e (by decide) m
  · exact kill2q37n4r4 e (by decide) m
  · exact kill2q67n6r4 e (by decide) m
  · exact kill2q131n5r4 e (by decide) m
  · exact kill2q43n2r4 e (by decide) m
  · exact kill2q1777n16r4 e (by decide) m
  · exact kill2q11n1r4 e (by decide) m
  · exact kill2q11n2r4 e (by decide) m
  · exact kill2q8629n12r4 e (by decide) m
  · exact kill2q13n2r4 e (by decide) m
  · exact kill2q67n6r4 e (by decide) m
  · exact kill2q11n1r4 e (by decide) m
  · exact kill2q13n2r4 e (by decide) m

set_option maxHeartbeats 2400000 in
theorem rare6 {p n : ℕ} (hp : p.Prime) (a : 13 ≤ p) (e : p-1 ∣ n*2) : ¬ Model n 6 := by
  intro m
  let _ : Fact p.Prime := ⟨hp⟩
  have h := block m e [2,3,5,11,13,17,29,31,67,113,823,1789,9521,11549,41203,253607,371281,1307209] (by decide +kernel)
  have t : ∀ q ∈ [2,3,5,11,13,17,29,31,67,113,823,1789,9521,11549,41203,253607,371281,1307209], Nat.Prime q := by
    intro q hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact prime2
    · exact prime3
    · exact prime5
    · exact prime11
    · exact prime13
    · exact prime17
    · exact prime29
    · exact prime31
    · exact prime67
    · exact prime113
    · exact prime823
    · exact prime1789
    · exact prime9521
    · exact prime11549
    · exact prime41203
    · exact prime253607
    · exact prime371281
    · exact prime1307209
  have v := member_prime hp t h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at v
  rcases v with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · omega
  · omega
  · omega
  · omega
  · exact kill2q7n1r6 e (by decide) m
  · exact kill2q5n1r6 e (by decide) m
  · exact kill2q7n3r6 e (by decide) m
  · exact kill2q7n2r6 e (by decide) m
  · exact kill2q7n2r6 e (by decide) m
  · exact kill2q5n1r6 e (by decide) m
  · exact kill2q7n2r6 e (by decide) m
  · exact kill2q7n1r6 e (by decide) m
  · exact kill2q5n1r6 e (by decide) m
  · exact kill2q7n3r6 e (by decide) m
  · exact kill2q7n2r6 e (by decide) m
  · exact kill2q103n6r6 e (by decide) m
  · exact kill2q5n1r6 e (by decide) m
  · exact kill2q5n1r6 e (by decide) m

set_option maxHeartbeats 2400000 in
theorem rare12 {p n : ℕ} (hp : p.Prime) (a : 13 ≤ p) (e : p-1 ∣ n*2) : ¬ Model n 12 := by
  intro m
  let _ : Fact p.Prime := ⟨hp⟩
  have h := block m e [2,3,5,7,17,197,331,433,883,1789,2111,7823,9521,10711,128951,307397,763093,74852200939] (by decide +kernel)
  have t : ∀ q ∈ [2,3,5,7,17,197,331,433,883,1789,2111,7823,9521,10711,128951,307397,763093,74852200939], Nat.Prime q := by
    intro q hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact prime2
    · exact prime3
    · exact prime5
    · exact prime7
    · exact prime17
    · exact prime197
    · exact prime331
    · exact prime433
    · exact prime883
    · exact prime1789
    · exact prime2111
    · exact prime7823
    · exact prime9521
    · exact prime10711
    · exact prime128951
    · exact prime307397
    · exact prime763093
    · exact prime74852200939
  have v := member_prime hp t h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at v
  rcases v with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · omega
  · omega
  · omega
  · omega
  · exact kill2q7n3r12 e (by decide) m
  · exact kill2q29n2r12 e (by decide) m
  · exact kill2q11n2r12 e (by decide) m
  · exact kill2q7n1r12 e (by decide) m
  · exact kill2q19n2r12 e (by decide) m
  · exact kill2q7n1r12 e (by decide) m
  · exact kill2q11n2r12 e (by decide) m
  · exact kill2q46933n12r12 e (by decide) m
  · exact kill2q11n1r12 e (by decide) m
  · exact kill2q11n2r12 e (by decide) m
  · exact kill2q11n2r12 e (by decide) m
  · exact kill2q7n3r12 e (by decide) m
  · exact kill2q7n1r12 e (by decide) m
  · exact kill2q13n4r12 e (by decide) m

theorem excludes {n p : ℕ} (hp : p.Prime) (a : 13 ≤ p) (e : p-1 ∣ n*2) :
    ¬Possible n := by
  rintro ⟨r,v,w⟩
  unfold units at v
  simp only [List.mem_cons,List.not_mem_nil,or_false] at v
  rcases v with rfl|rfl|rfl|rfl|rfl|rfl
  · exact rare1 hp a e w
  · exact rare2 hp a e w
  · exact rare3 hp a e w
  · exact rare4 hp a e w
  · exact rare6 hp a e w
  · exact rare12 hp a e w

end A366724.Joint
#print axioms A366724.Joint.excludes
