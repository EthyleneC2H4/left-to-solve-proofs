import ArkForm

namespace A366724.Ark
variable {p i j m g u t r n h : ℕ} {x b k a c : ℤ} {w : Hits} {ps : Mods}

theorem survives (ok : valid g ps = true) (lj : j < n)
    (sq : norm (54*b+g*(x+j)) b (g*k)=(r:ℤ)*r) :
    (select b x n (parameters g k ps)).testBit j=true := by
  induction ps with
  | nil =>
    simp only [select,parameters,List.map_nil,bits,Nat.shiftLeft_eq,one_mul,
      Nat.testBit_two_pow_sub_one,decide_eq_true lj]
  | cons v ps ih =>
    obtain ⟨p,u⟩ := v
    simp only [valid,List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨l,z⟩,s⟩ := ok
    have hp : 0 < p := by omega
    simp only [parameters,List.map_cons,select,Nat.testBit_and,Bool.and_eq_true]
    refine ⟨?_,ih s⟩
    apply periodic_bit hp (mod_lt _ hp) lj
    apply page_bit (Nat.mod_lt _ hp) (Nat.mod_lt _ hp) (r:=r*u)
    apply rel_mod hp z sq
    rw [ZMod.natCast_mod,Nat.cast_add,read_mod _ hp,Int.cast_add,Int.cast_natCast]

theorem walk_bit {f : ℕ → Bool} (eq : walk f n i m=true)
    (hi : j < 1 <<< n) (b : m.testBit j=true) : f (i+j)=true := by
  induction n generalizing m i j with
  | zero =>
    have e : j=0 := by norm_num at hi;omega
    by_cases z : m=0
    · simp [z] at b
    simpa [walk,z,e] using eq
  | succ n ih =>
    have z : m ≠ 0 := by intro r;simp [r] at b
    simp only [walk,if_neg z,Bool.and_eq_true] at eq
    simp only [Nat.shiftLeft_eq,one_mul,pow_succ] at hi
    by_cases l : j < 2^n
    · exact ih eq.1 (by simpa [Nat.shiftLeft_eq]) (mask b (by simpa [Nat.shiftLeft_eq]))
    let k := 1 <<< n
    have t : k=2^n := by simp [k,Nat.shiftLeft_eq]
    have e := ih (i:=i+k) (m:=m >>> k) (j:=j-k) eq.2 (by unfold k;rw [Nat.shiftLeft_eq,one_mul];omega)
      (by rw [Nat.testBit_shiftRight,show k+(j-k)=j by omega];exact b)
    rwa [show i+k+(j-k)=i+j by omega] at e

theorem actual_square (h : norm a b c=(r:ℤ)*r) (e : 0 < r) : maybe a b c=true := by
  simp only [maybe,h,Int.natAbs_mul,Int.natAbs_natCast,Bool.and_eq_true,decide_eq_true_eq]
  have q : Nat.sqrt (r*r)=r := Nat.sqrt_eq r
  rw [q]
  exact ⟨rfl,by positivity⟩

theorem batch_ok {f : ℤ → Bool} {l : ℤ} (q : batch f l n=true) (h : l ≤ b) (r : b < l+n) :
    f b=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [batch,Bool.and_eq_true] at q
    by_cases e : b=l+n
    · rw [e];exact q.1
    exact ih q.2 (by omega)

end A366724.Ark
#print axioms A366724.Ark.survives
#print axioms A366724.Ark.walk_bit
