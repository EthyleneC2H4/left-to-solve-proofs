import ValePage64n2
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n2i0 : (stored64n2.take 14).all (genuine 64 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n2i1 : ((stored64n2.drop 14).take 3).all (genuine 64 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n2i2 : ((stored64n2.drop 17).take 2).all (genuine 64 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n2i3 : ((stored64n2.drop 19).take 2).all (genuine 64 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n2i4 : ((stored64n2.drop 21).take 1).all (genuine 64 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64n2i5 : (stored64n2.drop 22).all (genuine 64 (-2))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested64n2 : Valid 64 (-2) stored64n2 :=
  convert (combine (n:=14) portion64n2i0 (combine (n:=3) portion64n2i1 (combine (n:=2) portion64n2i2 (combine (n:=2) portion64n2i3 (combine (n:=1) portion64n2i4 portion64n2i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested64n2
