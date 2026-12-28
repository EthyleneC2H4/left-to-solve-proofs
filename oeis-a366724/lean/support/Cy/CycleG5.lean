import CycleWalk
namespace A366724.Bay.Cycle

local instance fp5 : Fact (Nat.Prime 5) := ⟨by norm_num⟩
def g5 : Grid := ⟨⟨6,1,3⟩,0x500030004000300050000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok5 : g5.Ready 5 := by decide +kernel

local instance fp7 : Fact (Nat.Prime 7) := ⟨by norm_num⟩
def g7 : Grid := ⟨⟨11,1,0⟩,0x50006000300010007000700010003000600050000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok7 : g7.Ready 7 := by decide +kernel

local instance fp13 : Fact (Nat.Prime 13) := ⟨by norm_num⟩
def g13 : Grid := ⟨⟨12,1,0⟩,0xa0003000c00050006000400060005000c0003000a0000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok13 : g13.Ready 13 := by decide +kernel

local instance fp19 : Fact (Nat.Prime 19) := ⟨by norm_num⟩
def g19 : Grid := ⟨⟨5,1,2⟩,0xb00020002000b0000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok19 : g19.Ready 19 := by decide +kernel

local instance fp23 : Fact (Nat.Prime 23) := ⟨by norm_num⟩
def g23 : Grid := ⟨⟨6,1,3⟩,0xe000200070002000e0000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok23 : g23.Ready 23 := by decide +kernel

local instance fp29 : Fact (Nat.Prime 29) := ⟨by norm_num⟩
def g29 : Grid := ⟨⟨5,2,3⟩,0x120012001100140011000f001b001b000f0000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok29 : g29.Ready 29 := by decide +kernel

local instance fp31 : Fact (Nat.Prime 31) := ⟨by norm_num⟩
def g31 : Grid := ⟨⟨36,1,35⟩,0x1000c0003001e001700190004001f00110013001c0012000e000800160010001a000b001a001000160008000e0012001c00130011001f000400190017001e0003000c00010000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok31 : g31.Ready 31 := by decide +kernel

local instance fp47 : Fact (Nat.Prime 47) := ⟨by norm_num⟩
def g47 : Grid := ⟨⟨6,1,2⟩,0xe002a0028002a000e0000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok47 : g47.Ready 47 := by decide +kernel

local instance fp61 : Fact (Nat.Prime 61) := ⟨by norm_num⟩
def g61 : Grid := ⟨⟨22,3,12⟩,0x13001a0004000600380002003b0025000f0007002f0029000d0009002c002e003400240031003000320039002f0007000f0025003b0002003800060004001a0013003900320030003100240034002e002c0009000d0029000a00180027001e001700010003000c001c000800150008001c000c000300010017001e00270018000a0000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok61 : g61.Ready 61 := by decide +kernel

local instance fp79 : Fact (Nat.Prime 79) := ⟨by norm_num⟩
def g79 : Grid := ⟨⟨10,7,6⟩,0x150025001b002f0046002c0049004a004d000a0019000600470042000700350032000e001200300005004f002a0040001e00020026004100390045001e0040002a004f0005004500390041002600020007004200470006001900300012000e003200350046002f001b00250015000a004d004a0049002c0037001f003a001c002b001c003a001f00370000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok79 : g79.Ready 79 := by decide +kernel

local instance fp97 : Fact (Nat.Prime 97) := ⟨by norm_num⟩
def g97 : Grid := ⟨⟨4,21,0⟩,0x4e00120004001f00280025003c00530006001e0005003e0046000700350014003b002e0009005e0024005b00180023003d00450058000b00260054003100500020002900210059004b0032005f001c005f0032004b001c0021002900200059003100540026005000580045003d000b0018005b002400230009002e003b005e00350007004600140005001e0006003e003c00250028005300040012004e001f0047001300470000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok97 : g97.Ready 97 := by decide +kernel

local instance fp103 : Fact (Nat.Prime 103) := ⟨by norm_num⟩
def g103 : Grid := ⟨⟨14,1,1⟩,0x3c005400490009001a0026005f0026001a000900490054003c0000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok103 : g103.Ready 103 := by decide +kernel

local instance fp139 : Fact (Nat.Prime 139) := ⟨by norm_num⟩
def g139 : Grid := ⟨⟨132,1,88⟩,0x5a0089001f00520084000e00460002004b0009006d0015001b00670019004700270085004d0061003200560010006c007f0044007d00740069001c004c0054004f00400065008b0043002e0020006a003900120041007100680048002c0007004e002f000b0034002800050059001700880030007900210013004a005d0064002b0011002b0064005d004a0013002100790030008800170059000500280034000b002f004e0007002c004800680071004100120039006a0020002e0043008b00650040004f0054004c001c00690074007d0044007f006c0010005600320061004d00850027004700190067001b0015006d0009004b00020046000e00840052001f0089005a0000⟩
set_option maxRecDepth 22000 in
set_option maxHeartbeats 30000000 in
theorem ok139 : g139.Ready 139 := by decide +kernel

end A366724.Bay.Cycle
#print axioms A366724.Bay.Cycle.ok5
#print axioms A366724.Bay.Cycle.ok7
#print axioms A366724.Bay.Cycle.ok13
#print axioms A366724.Bay.Cycle.ok19
#print axioms A366724.Bay.Cycle.ok23
#print axioms A366724.Bay.Cycle.ok29
#print axioms A366724.Bay.Cycle.ok31
#print axioms A366724.Bay.Cycle.ok47
#print axioms A366724.Bay.Cycle.ok61
#print axioms A366724.Bay.Cycle.ok79
#print axioms A366724.Bay.Cycle.ok97
#print axioms A366724.Bay.Cycle.ok103
#print axioms A366724.Bay.Cycle.ok139
