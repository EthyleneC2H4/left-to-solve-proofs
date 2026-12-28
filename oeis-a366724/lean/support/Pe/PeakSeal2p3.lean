import PeakPage2p3
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p3i0 : (stored2p3.take 14).all (genuine 2 3)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p3i1 : ((stored2p3.drop 14).take 3).all (genuine 2 3)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p3i2 : ((stored2p3.drop 17).take 2).all (genuine 2 3)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p3i3 : ((stored2p3.drop 19).take 2).all (genuine 2 3)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p3i4 : ((stored2p3.drop 21).take 1).all (genuine 2 3)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p3i5 : ((stored2p3.drop 22).take 1).all (genuine 2 3)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p3i6 : ((stored2p3.drop 23).take 1).all (genuine 2 3)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p3i7 : ((stored2p3.drop 24).take 1).all (genuine 2 3)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p3i8 : ((stored2p3.drop 25).take 1).all (genuine 2 3)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p3i9 : (stored2p3.drop 26).all (genuine 2 3)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested2p3 : Valid 2 3 stored2p3 :=
  convert (combine (n:=14) portion2p3i0 (combine (n:=3) portion2p3i1 (combine (n:=2) portion2p3i2 (combine (n:=2) portion2p3i3 (combine (n:=1) portion2p3i4 (combine (n:=1) portion2p3i5 (combine (n:=1) portion2p3i6 (combine (n:=1) portion2p3i7 (combine (n:=1) portion2p3i8 portion2p3i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested2p3
