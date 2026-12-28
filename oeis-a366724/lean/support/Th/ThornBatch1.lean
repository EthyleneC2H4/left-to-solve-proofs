import ThornCore
namespace A366724.Thorn
def book0p0 : List (ℕ × ℕ) := [(5,3),(7,1),(7,3),(13,2),(13,5),(13,8),(13,10),(13,11),(17,2),(17,3),(17,4),(17,5),(17,6),(17,7),(17,9),(17,10),(17,11),(17,12),(17,13),(17,14),(19,6),(19,10),(23,3),(23,4),(23,5),(23,6),(23,9),(23,10),(23,12),(23,13),(23,15),(23,20),(31,2),(31,5),(31,13),(31,19),(31,20),(31,21)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok0p0 : Book true book0p0 := by unfold Book;decide +kernel

def book0p1 : List (ℕ × ℕ) := [(31,23),(31,25),(31,29),(37,2),(37,6),(37,7),(37,10),(37,13),(37,15),(37,17),(37,23),(37,26),(41,3)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok0p1 : Book true book0p1 := by unfold Book;decide +kernel

def book0p2 : List (ℕ × ℕ) := [(41,7),(41,18),(41,19),(41,20),(41,23),(41,30),(41,33),(43,5),(43,13)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok0p2 : Book true book0p2 := by unfold Book;decide +kernel

def book0p3 : List (ℕ × ℕ) := [(53,13),(53,14),(59,26),(59,38)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok0p3 : Book true book0p3 := by unfold Book;decide +kernel

def book1p0 : List (ℕ × ℕ) := [(7,2),(7,4),(11,1),(11,5),(13,1),(13,3),(13,6),(13,9),(19,2),(19,7),(19,11),(19,12),(19,13),(19,14),(23,1),(23,8),(23,11),(23,14),(23,16),(23,17),(23,18),(23,19),(29,17),(29,20),(29,22),(29,23)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p0 : Book false book1p0 := by unfold Book;decide +kernel

def book1p1 : List (ℕ × ℕ) := [(31,3),(31,6),(31,7),(31,8),(31,11),(31,12),(31,17),(31,18),(37,4),(37,5)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p1 : Book false book1p1 := by unfold Book;decide +kernel

def book1p2 : List (ℕ × ℕ) := [(37,12),(37,14),(37,19),(37,22),(37,28),(37,29),(37,30)]
set_option maxHeartbeats 15600000 in
set_option maxRecDepth 65000 in
theorem ok1p2 : Book false book1p2 := by unfold Book;decide +kernel

end A366724.Thorn
#print axioms A366724.Thorn.ok0p0
#print axioms A366724.Thorn.ok0p1
#print axioms A366724.Thorn.ok0p2
#print axioms A366724.Thorn.ok0p3
#print axioms A366724.Thorn.ok1p0
#print axioms A366724.Thorn.ok1p1
#print axioms A366724.Thorn.ok1p2

