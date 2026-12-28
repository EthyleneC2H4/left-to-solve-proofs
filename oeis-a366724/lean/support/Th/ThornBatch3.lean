import ThornBatch2
namespace A366724.Thorn
def book1p7 : List (ℕ × ℕ) := [(53,8),(53,12),(53,31)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p7 : Book false book1p7 := by unfold Book;decide +kernel

def book1p8 : List (ℕ × ℕ) := [(53,33),(53,42),(53,43)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p8 : Book false book1p8 := by unfold Book;decide +kernel

def book1p9 : List (ℕ × ℕ) := [(53,48),(59,1),(59,9)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p9 : Book false book1p9 := by unfold Book;decide +kernel

def book1p10 : List (ℕ × ℕ) := [(59,11),(59,27),(59,32)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p10 : Book false book1p10 := by unfold Book;decide +kernel

end A366724.Thorn
#print axioms A366724.Thorn.ok1p7
#print axioms A366724.Thorn.ok1p8
#print axioms A366724.Thorn.ok1p9
#print axioms A366724.Thorn.ok1p10

