import ThornBatch4
namespace A366724.Thorn
def book1p15 : List (ℕ × ℕ) := [(83,17)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p15 : Book false book1p15 := by unfold Book;decide +kernel

def book1p16 : List (ℕ × ℕ) := [(89,41)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p16 : Book false book1p16 := by unfold Book;decide +kernel

def book1p17 : List (ℕ × ℕ) := [(97,45)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p17 : Book false book1p17 := by unfold Book;decide +kernel

def book1p18 : List (ℕ × ℕ) := [(103,100)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p18 : Book false book1p18 := by unfold Book;decide +kernel

end A366724.Thorn
#print axioms A366724.Thorn.ok1p15
#print axioms A366724.Thorn.ok1p16
#print axioms A366724.Thorn.ok1p17
#print axioms A366724.Thorn.ok1p18

