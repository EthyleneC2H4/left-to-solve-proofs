import PeakPage2n7
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n7i0 : (stored2n7.take 14).all (genuine 2 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n7i1 : ((stored2n7.drop 14).take 3).all (genuine 2 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n7i2 : ((stored2n7.drop 17).take 2).all (genuine 2 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n7i3 : ((stored2n7.drop 19).take 2).all (genuine 2 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n7i4 : ((stored2n7.drop 21).take 1).all (genuine 2 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n7i5 : ((stored2n7.drop 22).take 1).all (genuine 2 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n7i6 : ((stored2n7.drop 23).take 1).all (genuine 2 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n7i7 : ((stored2n7.drop 24).take 1).all (genuine 2 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n7i8 : ((stored2n7.drop 25).take 1).all (genuine 2 (-7))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n7i9 : (stored2n7.drop 26).all (genuine 2 (-7))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested2n7 : Valid 2 (-7) stored2n7 :=
  convert (combine (n:=14) portion2n7i0 (combine (n:=3) portion2n7i1 (combine (n:=2) portion2n7i2 (combine (n:=2) portion2n7i3 (combine (n:=1) portion2n7i4 (combine (n:=1) portion2n7i5 (combine (n:=1) portion2n7i6 (combine (n:=1) portion2n7i7 (combine (n:=1) portion2n7i8 portion2n7i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested2n7
