import ValePage3n13
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n13i0 : (stored3n13.take 14).all (genuine 3 (-13))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n13i1 : ((stored3n13.drop 14).take 3).all (genuine 3 (-13))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n13i2 : ((stored3n13.drop 17).take 2).all (genuine 3 (-13))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n13i3 : ((stored3n13.drop 19).take 2).all (genuine 3 (-13))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n13i4 : ((stored3n13.drop 21).take 1).all (genuine 3 (-13))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n13i5 : (stored3n13.drop 22).all (genuine 3 (-13))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3n13 : Valid 3 (-13) stored3n13 :=
  convert (combine (n:=14) portion3n13i0 (combine (n:=3) portion3n13i1 (combine (n:=2) portion3n13i2 (combine (n:=2) portion3n13i3 (combine (n:=1) portion3n13i4 portion3n13i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3n13
