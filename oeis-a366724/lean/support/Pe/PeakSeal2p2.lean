import PeakPage2p2
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p2i0 : (stored2p2.take 14).all (genuine 2 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p2i1 : ((stored2p2.drop 14).take 3).all (genuine 2 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p2i2 : ((stored2p2.drop 17).take 2).all (genuine 2 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p2i3 : ((stored2p2.drop 19).take 2).all (genuine 2 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p2i4 : ((stored2p2.drop 21).take 1).all (genuine 2 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p2i5 : ((stored2p2.drop 22).take 1).all (genuine 2 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p2i6 : ((stored2p2.drop 23).take 1).all (genuine 2 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p2i7 : ((stored2p2.drop 24).take 1).all (genuine 2 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p2i8 : ((stored2p2.drop 25).take 1).all (genuine 2 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion2p2i9 : (stored2p2.drop 26).all (genuine 2 2)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested2p2 : Valid 2 2 stored2p2 :=
  convert (combine (n:=14) portion2p2i0 (combine (n:=3) portion2p2i1 (combine (n:=2) portion2p2i2 (combine (n:=2) portion2p2i3 (combine (n:=1) portion2p2i4 (combine (n:=1) portion2p2i5 (combine (n:=1) portion2p2i6 (combine (n:=1) portion2p2i7 (combine (n:=1) portion2p2i8 portion2p2i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested2p2
