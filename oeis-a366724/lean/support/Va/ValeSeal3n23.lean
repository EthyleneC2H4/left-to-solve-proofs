import ValePage3n23
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n23i0 : (stored3n23.take 14).all (genuine 3 (-23))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n23i1 : ((stored3n23.drop 14).take 3).all (genuine 3 (-23))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n23i2 : ((stored3n23.drop 17).take 2).all (genuine 3 (-23))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n23i3 : ((stored3n23.drop 19).take 2).all (genuine 3 (-23))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n23i4 : ((stored3n23.drop 21).take 1).all (genuine 3 (-23))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n23i5 : (stored3n23.drop 22).all (genuine 3 (-23))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3n23 : Valid 3 (-23) stored3n23 :=
  convert (combine (n:=14) portion3n23i0 (combine (n:=3) portion3n23i1 (combine (n:=2) portion3n23i2 (combine (n:=2) portion3n23i3 (combine (n:=1) portion3n23i4 portion3n23i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3n23
