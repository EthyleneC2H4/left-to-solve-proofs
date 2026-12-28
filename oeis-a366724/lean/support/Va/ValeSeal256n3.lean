import ValePage256n3
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n3i0 : (stored256n3.take 14).all (genuine 256 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n3i1 : ((stored256n3.drop 14).take 3).all (genuine 256 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n3i2 : ((stored256n3.drop 17).take 2).all (genuine 256 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n3i3 : ((stored256n3.drop 19).take 2).all (genuine 256 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n3i4 : ((stored256n3.drop 21).take 1).all (genuine 256 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n3i5 : (stored256n3.drop 22).all (genuine 256 (-3))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested256n3 : Valid 256 (-3) stored256n3 :=
  convert (combine (n:=14) portion256n3i0 (combine (n:=3) portion256n3i1 (combine (n:=2) portion256n3i2 (combine (n:=2) portion256n3i3 (combine (n:=1) portion256n3i4 portion256n3i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested256n3
