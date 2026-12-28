import ValePage1p33
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p33i0 : (stored1p33.take 14).all (genuine 1 33)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p33i1 : ((stored1p33.drop 14).take 3).all (genuine 1 33)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p33i2 : ((stored1p33.drop 17).take 2).all (genuine 1 33)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p33i3 : ((stored1p33.drop 19).take 2).all (genuine 1 33)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p33i4 : ((stored1p33.drop 21).take 1).all (genuine 1 33)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p33i5 : (stored1p33.drop 22).all (genuine 1 33)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1p33 : Valid 1 33 stored1p33 :=
  convert (combine (n:=14) portion1p33i0 (combine (n:=3) portion1p33i1 (combine (n:=2) portion1p33i2 (combine (n:=2) portion1p33i3 (combine (n:=1) portion1p33i4 portion1p33i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested1p33
