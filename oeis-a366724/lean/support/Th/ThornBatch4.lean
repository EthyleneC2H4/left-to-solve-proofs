import ThornBatch3
namespace A366724.Thorn
def book1p11 : List (ℕ × ℕ) := [(67,56),(71,41)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p11 : Book false book1p11 := by unfold Book;decide +kernel

def book1p12 : List (ℕ × ℕ) := [(71,62)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p12 : Book false book1p12 := by unfold Book;decide +kernel

def book1p13 : List (ℕ × ℕ) := [(79,26)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p13 : Book false book1p13 := by unfold Book;decide +kernel

def book1p14 : List (ℕ × ℕ) := [(83,7)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p14 : Book false book1p14 := by unfold Book;decide +kernel

end A366724.Thorn
#print axioms A366724.Thorn.ok1p11
#print axioms A366724.Thorn.ok1p12
#print axioms A366724.Thorn.ok1p13
#print axioms A366724.Thorn.ok1p14

