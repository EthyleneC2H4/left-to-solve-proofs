import ValePage64n6
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n6i0 : (stored64n6.take 14).all (genuine 64 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n6i1 : ((stored64n6.drop 14).take 3).all (genuine 64 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n6i2 : ((stored64n6.drop 17).take 2).all (genuine 64 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n6i3 : ((stored64n6.drop 19).take 2).all (genuine 64 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n6i4 : ((stored64n6.drop 21).take 1).all (genuine 64 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n6i5 : (stored64n6.drop 22).all (genuine 64 (-6))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested64n6 : Valid 64 (-6) stored64n6 :=
  convert (combine (n:=14) portion64n6i0 (combine (n:=3) portion64n6i1 (combine (n:=2) portion64n6i2 (combine (n:=2) portion64n6i3 (combine (n:=1) portion64n6i4 portion64n6i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested64n6
