import PeakPage2n6
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n6i0 : (stored2n6.take 14).all (genuine 2 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n6i1 : ((stored2n6.drop 14).take 3).all (genuine 2 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n6i2 : ((stored2n6.drop 17).take 2).all (genuine 2 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n6i3 : ((stored2n6.drop 19).take 2).all (genuine 2 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n6i4 : ((stored2n6.drop 21).take 1).all (genuine 2 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n6i5 : ((stored2n6.drop 22).take 1).all (genuine 2 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n6i6 : ((stored2n6.drop 23).take 1).all (genuine 2 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n6i7 : ((stored2n6.drop 24).take 1).all (genuine 2 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n6i8 : ((stored2n6.drop 25).take 1).all (genuine 2 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n6i9 : (stored2n6.drop 26).all (genuine 2 (-6))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested2n6 : Valid 2 (-6) stored2n6 :=
  convert (combine (n:=14) portion2n6i0 (combine (n:=3) portion2n6i1 (combine (n:=2) portion2n6i2 (combine (n:=2) portion2n6i3 (combine (n:=1) portion2n6i4 (combine (n:=1) portion2n6i5 (combine (n:=1) portion2n6i6 (combine (n:=1) portion2n6i7 (combine (n:=1) portion2n6i8 portion2n6i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested2n6
