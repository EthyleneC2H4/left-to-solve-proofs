import PeakPage2n2
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n2i0 : (stored2n2.take 14).all (genuine 2 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n2i1 : ((stored2n2.drop 14).take 3).all (genuine 2 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n2i2 : ((stored2n2.drop 17).take 2).all (genuine 2 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n2i3 : ((stored2n2.drop 19).take 2).all (genuine 2 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n2i4 : ((stored2n2.drop 21).take 1).all (genuine 2 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n2i5 : ((stored2n2.drop 22).take 1).all (genuine 2 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n2i6 : ((stored2n2.drop 23).take 1).all (genuine 2 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n2i7 : ((stored2n2.drop 24).take 1).all (genuine 2 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n2i8 : ((stored2n2.drop 25).take 1).all (genuine 2 (-2))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2n2i9 : (stored2n2.drop 26).all (genuine 2 (-2))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested2n2 : Valid 2 (-2) stored2n2 :=
  convert (combine (n:=14) portion2n2i0 (combine (n:=3) portion2n2i1 (combine (n:=2) portion2n2i2 (combine (n:=2) portion2n2i3 (combine (n:=1) portion2n2i4 (combine (n:=1) portion2n2i5 (combine (n:=1) portion2n2i6 (combine (n:=1) portion2n2i7 (combine (n:=1) portion2n2i8 portion2n2i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested2n2
