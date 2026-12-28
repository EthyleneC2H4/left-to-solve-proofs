import ValePage1p20
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p20i0 : (stored1p20.take 14).all (genuine 1 20)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p20i1 : ((stored1p20.drop 14).take 3).all (genuine 1 20)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p20i2 : ((stored1p20.drop 17).take 2).all (genuine 1 20)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p20i3 : ((stored1p20.drop 19).take 2).all (genuine 1 20)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p20i4 : ((stored1p20.drop 21).take 1).all (genuine 1 20)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1p20i5 : (stored1p20.drop 22).all (genuine 1 20)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1p20 : Valid 1 20 stored1p20 :=
  convert (combine (n:=14) portion1p20i0 (combine (n:=3) portion1p20i1 (combine (n:=2) portion1p20i2 (combine (n:=2) portion1p20i3 (combine (n:=1) portion1p20i4 portion1p20i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested1p20
