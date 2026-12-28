import PeakPage2p7
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p7i0 : (stored2p7.take 14).all (genuine 2 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p7i1 : ((stored2p7.drop 14).take 3).all (genuine 2 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p7i2 : ((stored2p7.drop 17).take 2).all (genuine 2 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p7i3 : ((stored2p7.drop 19).take 2).all (genuine 2 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p7i4 : ((stored2p7.drop 21).take 1).all (genuine 2 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p7i5 : ((stored2p7.drop 22).take 1).all (genuine 2 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p7i6 : ((stored2p7.drop 23).take 1).all (genuine 2 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p7i7 : ((stored2p7.drop 24).take 1).all (genuine 2 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p7i8 : ((stored2p7.drop 25).take 1).all (genuine 2 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p7i9 : (stored2p7.drop 26).all (genuine 2 7)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested2p7 : Valid 2 7 stored2p7 :=
  convert (combine (n:=14) portion2p7i0 (combine (n:=3) portion2p7i1 (combine (n:=2) portion2p7i2 (combine (n:=2) portion2p7i3 (combine (n:=1) portion2p7i4 (combine (n:=1) portion2p7i5 (combine (n:=1) portion2p7i6 (combine (n:=1) portion2p7i7 (combine (n:=1) portion2p7i8 portion2p7i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested2p7
