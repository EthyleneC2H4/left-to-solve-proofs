import FoldOne
namespace A366724.Bay.Fold

def F : ℕ := 0x80dff46f28948b915fad54e6ce85716abcb6bb5f718f1a9f8e922a12d18c5c7b8490767dca5138923010414d7797d48482c78eb70638b7711a5c210c5ceaff1b978c91be0ca38e73a85ff49b98ed1fc80cf5714ddcdc907d606337d303d685d26dd65bb864ac8cb18275ae60963510146541bb84d1c4ccb84db8d8fb499e1c6c784e1e7f54ef1e0ff7e2bab6d5db85603429fe774ae3a8afc01905c969a4e78325b8efaf9e9731d2b9958216e0ee9c8d7d6dc1ecbbf30818823c5cdff4f8b706689faaa7bf8e766b1dc819a1cfb84e1846a05703dfd802d7de3f0bcf0be183f3976816245c1cf93c76de68c9b9cc395713eebc92a7ea646a67b0c71503fcd615e990c3e41301258f0024527bb51acb2eecbe13f80b61c10f749c45122ef382864e76de2d3bc70c091df91b94a3b0054e0881a669dbd98fb5f1e377a5088dccb8fbc0c76eb8cf47a63674d8ee4386388c22fef9a44b126051f2a5c268ce9984d66415ad5b76e91a39ce94f5d81123bb5ad648bf9da68806f875083f91b69ffa1e80ac4a84506c68f53bdf379cdb5ae5594528da3f932a40e36c3704c2dff8ec57214b46ab7aaac7b82f5d6ac637d53e5786300f18cb74862dcecb93f81b027353bc83d7405fe077849c64dfbdab60ab2e36fd5713e9fcbfa03f60b897b54319d9848a0f9b78efb2423d1cb0a2dbe0a8d2d3e2e26c0298bf1e0100411f60611febc57a640dcc71f789f351a7e32b0693a0d6633d29476465641345c93e6b5a65d2e4a9e3d5efc7692ea13354bfce51b726e17a4331ea93a31adb1165f788424e91a
def lowerN := 1000*(5*(F-2)+126*S-318)
def upperN := 1000*(5*(F+2)+126*S)
def lowerD := 51144*(F-2)-207432*S-412680
def upperD := 51144*(F+2)-207432*S
def aim : Bin := ⟨lowerN*S/upperD,rise (upperN*S) lowerD⟩

set_option maxRecDepth 36000 in
set_option maxHeartbeats 30000000 in
theorem two : near second=true := by decide +kernel

set_option maxRecDepth 36000 in
set_option maxHeartbeats 30000000 in
theorem three : far aim=true := by decide +kernel

theorem adequate : times < 2^1364 := by decide +kernel
theorem scale_pos : 0 < S := by decide +kernel

end A366724.Bay.Fold
#print axioms A366724.Bay.Fold.two
#print axioms A366724.Bay.Fold.three
#print axioms A366724.Bay.Fold.adequate
