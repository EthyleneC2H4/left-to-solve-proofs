import ThornBatch1
namespace A366724.Thorn
def book1p3 : List (ℕ × ℕ) := [(41,2),(41,10),(41,14),(41,16),(41,22),(41,24)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p3 : Book false book1p3 := by unfold Book;decide +kernel

def book1p4 : List (ℕ × ℕ) := [(41,28),(41,29),(43,14),(43,19),(43,20),(43,27)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p4 : Book false book1p4 := by unfold Book;decide +kernel

def book1p5 : List (ℕ × ℕ) := [(43,33),(43,40),(47,8),(47,10),(47,11)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p5 : Book false book1p5 := by unfold Book;decide +kernel

def book1p6 : List (ℕ × ℕ) := [(47,15),(47,29),(47,33),(47,34)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p6 : Book false book1p6 := by unfold Book;decide +kernel

end A366724.Thorn
#print axioms A366724.Thorn.ok1p3
#print axioms A366724.Thorn.ok1p4
#print axioms A366724.Thorn.ok1p5
#print axioms A366724.Thorn.ok1p6

