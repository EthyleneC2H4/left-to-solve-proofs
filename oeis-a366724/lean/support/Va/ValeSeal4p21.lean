import ValePage4p21
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p21i0 : (stored4p21.take 14).all (genuine 4 21)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p21i1 : ((stored4p21.drop 14).take 3).all (genuine 4 21)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p21i2 : ((stored4p21.drop 17).take 2).all (genuine 4 21)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p21i3 : ((stored4p21.drop 19).take 2).all (genuine 4 21)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p21i4 : ((stored4p21.drop 21).take 1).all (genuine 4 21)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p21i5 : (stored4p21.drop 22).all (genuine 4 21)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested4p21 : Valid 4 21 stored4p21 :=
  convert (combine (n:=14) portion4p21i0 (combine (n:=3) portion4p21i1 (combine (n:=2) portion4p21i2 (combine (n:=2) portion4p21i3 (combine (n:=1) portion4p21i4 portion4p21i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested4p21
