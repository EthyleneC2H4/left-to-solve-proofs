import ValePage64n4
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n4i0 : (stored64n4.take 14).all (genuine 64 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n4i1 : ((stored64n4.drop 14).take 3).all (genuine 64 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n4i2 : ((stored64n4.drop 17).take 2).all (genuine 64 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n4i3 : ((stored64n4.drop 19).take 2).all (genuine 64 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n4i4 : ((stored64n4.drop 21).take 1).all (genuine 64 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n4i5 : (stored64n4.drop 22).all (genuine 64 (-4))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested64n4 : Valid 64 (-4) stored64n4 :=
  convert (combine (n:=14) portion64n4i0 (combine (n:=3) portion64n4i1 (combine (n:=2) portion64n4i2 (combine (n:=2) portion64n4i3 (combine (n:=1) portion64n4i4 portion64n4i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested64n4
