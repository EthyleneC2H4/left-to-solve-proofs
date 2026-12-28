import ValePage64n8
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n8i0 : (stored64n8.take 14).all (genuine 64 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n8i1 : ((stored64n8.drop 14).take 3).all (genuine 64 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n8i2 : ((stored64n8.drop 17).take 2).all (genuine 64 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n8i3 : ((stored64n8.drop 19).take 2).all (genuine 64 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n8i4 : ((stored64n8.drop 21).take 1).all (genuine 64 (-8))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n8i5 : (stored64n8.drop 22).all (genuine 64 (-8))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested64n8 : Valid 64 (-8) stored64n8 :=
  convert (combine (n:=14) portion64n8i0 (combine (n:=3) portion64n8i1 (combine (n:=2) portion64n8i2 (combine (n:=2) portion64n8i3 (combine (n:=1) portion64n8i4 portion64n8i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested64n8
