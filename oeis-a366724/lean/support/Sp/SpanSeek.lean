import SpanFlags
namespace A366724.Beam

variable {i b u n d r z w : ℕ} {f : ℕ → ℕ}

theorem active (h : w.testBit (lane*i+153)=true) (a : ℕ) (g : i < a+2^n) :
    i ≤ seek w n a := by
  induction n generalizing a with
  | zero => rw [seek];rw [pow_zero] at g;omega
  | succ n ih =>
    let m := a+(1 <<< n)
    rw [seek]
    split
    next v =>
      have k : i < m := by
        by_contra! e
        have y : lane*m ≤ lane*i+153 := (Nat.mul_le_mul_left _ e).trans (by omega)
        obtain ⟨j,t⟩ := Nat.exists_eq_add_of_le y
        have r : (w >>> (lane*m)).testBit j=true := by rw [Nat.testBit_shiftRight,← t,h]
        rw [v] at r
        simp at r
      apply ih
      simpa [m,Nat.shiftLeft_eq] using k
    apply ih
    rw [pow_succ] at g
    rw [Nat.shiftLeft_eq,one_mul];omega

theorem checked (h : check z u r d n w=true) (y : i < 32768)
    (f : w.testBit (lane*i+153)=true) :
    verify (r+i) d (proposed z i u)=true := by
  induction n generalizing w with
  | zero =>
    rw [check,decide_eq_true_eq] at h
    simp [h] at f
  | succ n ih =>
    have p : w ≠ 0 := fun a ↦ by simp [a] at f
    rw [check,if_neg p,Bool.and_eq_true] at h
    have x := active (n:=15) f 0 y
    rcases x.eq_or_lt with a|a
    · rw [a];exact h.1
    apply ih h.2
    rw [Nat.testBit_and,Bool.and_eq_true,f,bits,Nat.shiftLeft_eq,one_mul,
      Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
    exact ⟨rfl,by unfold lane;omega⟩

theorem select (q : n ≤ 32768) (a : 2*u < S) (c : ∀ j < n, f j+S+u < B)
    (w : i < n) (l : (2*b+1)*S ≤ f i+u) (v : f i ≤ (2*b+1)*S+u)
    (k : check (stack n f) u r d 600 (flags n u (stack n f))=true) :
    verify (r+i) d b=true := by
  have s := show 0 < S by decide +kernel
  let t := f i+u-(2*b+1)*S
  have g : f i+S+u=t+2*S*(b+1) := by
    unfold t
    rw [show 2*S*(b+1)=(2*b+1)*S+S by ring];omega
  have y : (f i+S+u)%(2*S) ≤ 2*u := by
    rw [g,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by unfold t;omega)]
    unfold t;omega
  have hit := checked k (w.trans_le q) (flag_bit q a c w y)
  have b0 : proposed (stack n f) i u=b := by
    rw [proposed,obtain_digit (f:=f) (n:=n) (fun j z ↦ by have := c j z;omega) w]
    apply Nat.div_eq_of_lt_le
    · rw [show (2*b+1)*S=b*(2*S)+S by ring] at l;omega
    rw [show (2*b+1)*S=b*(2*S)+S by ring] at v
    rw [show (b+1)*(2*S)=b*(2*S)+2*S by ring];omega
  rwa [b0] at hit

end A366724.Beam
#print axioms A366724.Beam.select
