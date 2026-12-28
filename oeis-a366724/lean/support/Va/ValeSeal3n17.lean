import ValePage3n17
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n17i0 : (stored3n17.take 14).all (genuine 3 (-17))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n17i1 : ((stored3n17.drop 14).take 3).all (genuine 3 (-17))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n17i2 : ((stored3n17.drop 17).take 2).all (genuine 3 (-17))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n17i3 : ((stored3n17.drop 19).take 2).all (genuine 3 (-17))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n17i4 : ((stored3n17.drop 21).take 1).all (genuine 3 (-17))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n17i5 : (stored3n17.drop 22).all (genuine 3 (-17))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3n17 : Valid 3 (-17) stored3n17 :=
  convert (combine (n:=14) portion3n17i0 (combine (n:=3) portion3n17i1 (combine (n:=2) portion3n17i2 (combine (n:=2) portion3n17i3 (combine (n:=1) portion3n17i4 portion3n17i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3n17
