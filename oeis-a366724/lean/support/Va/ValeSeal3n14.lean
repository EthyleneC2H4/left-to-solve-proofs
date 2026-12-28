import ValePage3n14
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n14i0 : (stored3n14.take 14).all (genuine 3 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n14i1 : ((stored3n14.drop 14).take 3).all (genuine 3 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n14i2 : ((stored3n14.drop 17).take 2).all (genuine 3 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n14i3 : ((stored3n14.drop 19).take 2).all (genuine 3 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n14i4 : ((stored3n14.drop 21).take 1).all (genuine 3 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n14i5 : (stored3n14.drop 22).all (genuine 3 (-14))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3n14 : Valid 3 (-14) stored3n14 :=
  convert (combine (n:=14) portion3n14i0 (combine (n:=3) portion3n14i1 (combine (n:=2) portion3n14i2 (combine (n:=2) portion3n14i3 (combine (n:=1) portion3n14i4 portion3n14i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3n14
