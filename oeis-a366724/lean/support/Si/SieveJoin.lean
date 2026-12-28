import SieveCert
import SecantResult
import Rows4999
import Rows9999
import Rows14999
import Rows19999
import Rows24999
import Rows29999
import Rows34999
import Rows39999
import Rows44999
import Rows50000
namespace A366724.Filters
variable {l r i : ℕ}

def Clear (l r : ℕ) : Prop := ∀ h : ℕ, l ≤ h → h < r → run h 50000 list ≤ 1

theorem merge (a : Clear l i) (b : Clear i r) : Clear l r := by
  intro h j k
  rcases lt_or_ge h i with g|g
  · exact a h j g
  exact b h g k

theorem range_ok {n : ℕ} (e : check 50000 list i n=true) : Clear i (i+n) :=
  fun _ l t ↦ bound e l t

theorem complete : Clear 0 50001 :=
  (merge (merge (merge (merge (merge (range_ok pass0) (merge (range_ok pass1000) (range_ok pass2000))) (merge (range_ok pass3000) (merge (range_ok pass4000) (range_ok pass5000)))) (merge (merge (range_ok pass6000) (merge (range_ok pass7000) (range_ok pass8000))) (merge (range_ok pass9000) (merge (range_ok pass10000) (range_ok pass11000))))) (merge (merge (merge (range_ok pass12000) (merge (range_ok pass13000) (range_ok pass14000))) (merge (range_ok pass15000) (merge (range_ok pass16000) (range_ok pass17000)))) (merge (merge (range_ok pass18000) (merge (range_ok pass19000) (range_ok pass20000))) (merge (merge (range_ok pass21000) (range_ok pass22000)) (merge (range_ok pass23000) (range_ok pass24000)))))) (merge (merge (merge (merge (range_ok pass25000) (merge (range_ok pass26000) (range_ok pass27000))) (merge (range_ok pass28000) (merge (range_ok pass29000) (range_ok pass30000)))) (merge (merge (range_ok pass31000) (merge (range_ok pass32000) (range_ok pass33000))) (merge (merge (range_ok pass34000) (range_ok pass35000)) (merge (range_ok pass36000) (range_ok pass37000))))) (merge (merge (merge (range_ok pass38000) (merge (range_ok pass39000) (range_ok pass40000))) (merge (range_ok pass41000) (merge (range_ok pass42000) (range_ok pass43000)))) (merge (merge (range_ok pass44000) (merge (range_ok pass45000) (range_ok pass46000))) (merge (merge (range_ok pass47000) (range_ok pass48000)) (merge (range_ok pass49000) (range_ok pass50000)))))))

theorem beyond {a m d : ℕ} (h : Contact.Hit a m d) : 50000 < m+d := by
  by_contra! low
  have e := pass live h (by omega : m ≤ 50000) (by have := Secant.floor7 h;omega)
  have v := complete (m+d) (by omega) (by omega)
  have r := Nat.testBit_eq_false_of_lt
    (v.trans_lt (Nat.one_lt_two_pow (by have := h.hl;omega : m≠0)))
  rw [r] at e
  contradiction

end A366724.Filters
#check @A366724.Filters.beyond
#print axioms A366724.Filters.complete
#print axioms A366724.Filters.beyond
