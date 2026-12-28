import PeakPage4p6
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p6i0 : (stored4p6.take 14).all (genuine 4 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p6i1 : ((stored4p6.drop 14).take 3).all (genuine 4 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p6i2 : ((stored4p6.drop 17).take 2).all (genuine 4 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p6i3 : ((stored4p6.drop 19).take 2).all (genuine 4 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p6i4 : ((stored4p6.drop 21).take 1).all (genuine 4 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p6i5 : ((stored4p6.drop 22).take 1).all (genuine 4 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p6i6 : ((stored4p6.drop 23).take 1).all (genuine 4 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p6i7 : ((stored4p6.drop 24).take 1).all (genuine 4 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p6i8 : ((stored4p6.drop 25).take 1).all (genuine 4 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p6i9 : (stored4p6.drop 26).all (genuine 4 6)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested4p6 : Valid 4 6 stored4p6 :=
  convert (combine (n:=14) portion4p6i0 (combine (n:=3) portion4p6i1 (combine (n:=2) portion4p6i2 (combine (n:=2) portion4p6i3 (combine (n:=1) portion4p6i4 (combine (n:=1) portion4p6i5 (combine (n:=1) portion4p6i6 (combine (n:=1) portion4p6i7 (combine (n:=1) portion4p6i8 portion4p6i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested4p6
