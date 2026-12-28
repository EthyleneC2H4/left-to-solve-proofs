import HazelSieve
namespace A366724.Rowan.Hazel

def stored24p2 : List Ark.Mod := [
 ⟨5,1,0x13dbcfd⟩,
 ⟨7,3,0xb37d6d72bbed⟩,
 ⟨11,7,0xb705be2f717b8bdc16e9b7d5af2b71⟩,
 ⟨13,8,0xb4881947ef58ac6de68d1045fd6cb35d7ee0ff79a8⟩,
 ⟨17,14,0x107bf160ea037b532a8bf4e74b1d9fbee7dd235cfbf3a9debf7b25deecfb9d25ef6aafcdc⟩,
 ⟨19,1,0xbdafe712895e7c56e1fbda0773d59d6fd43d92683c7df439b2d93f02cdd4f2b25f06f84cf381a7bfae13d11726⟩,
 ⟨23,6,0x6e967bbf5796a3d97fa3b09a0013c2c378ff10a418664bf65c53369fef061c09a54257fa5051ba16fd8d64dcbecf1dd54f80daf2c3788945d1739f78c8b4aa8d4f5d⟩,
 ⟨29,13,0x176c59264d9500fb9197bb5c9e0dfbbc80b8103f8fefb3d9f686219464b992a4cc5d77725e4feba35b431e872bba585d3fbb003f28befee8b982e26aff7c6773f6dad6fa5da49b3f05c061d54917bcf418974604bea80a3aff233b3ec57b05509b34cee0d867666ebc7⟩,
 ⟨31,21,0x1043c6e3d5f4d4ec98438790fb2f1994ddbe0eb471e49aa9eea59fe273fb24806f70f507d515fe3b57bde9872441ace71be60b5fdfda17f1c97c5a4b3958590c32a379e6cd19d1557f4cf1627561f050ab273e69ed72d71bfae74967d460997db4af87223c528066237374ba45bc5709385deda8f275b3eb6⟩,
 ⟨37,32,0x16f7f1ee8cc0a3abefebd7e2942f63eb1a7516007d1da2534e79498fb494550234e7dbf91ab761d7ce057a6633ef9bb4fc76f59a9c535496f9edaec7944231a3527a85228ce717a95bec47522d7889af5e8528f81c6b8269b1866435ae0d1a3d20d94db5b142dbacd02fb605b0670c7ee660cab183072476637f651ad0496a45c8bdeea985a827c95018bfe66d1980bb5f4586e1ff7330655820fbd9e5f34ee08c2893c7405fdb23f545bde⟩,
 ⟨41,3,0x117f656fd51eca721b3bfbc4680bc6ff42709a61ed6bd9fc7e60e6be0cd3ec22e970e3b22235f63b7eca9a77e8206d70c8e0d29a1bccd56baef73bb7175b6985fffeb8ff64ff91a3fb62ba8dbffd252fbe1dcffc9b4bc0a6d274fd7558a14e6cee027806471b0d8fa95f19245b90d57a7ce0540fb00df959ad160c4d00373ebad3ac253016fe10dfd7ebfaff0400ba6c2947e2b5e9fd8b7552d3c8f5b5fe789ef67f8675d7487476d2f13721c7edeeb7ca794c5b4bc0a7fe4d497bb87df422cbb87a22a498fa95f1a20b4e74f5afa95f1924c⟩,
 ⟨43,13,0x4e771dd7e70a6e14b21aa18bacd91cab3a429805177b9adf288e65be12db66a619659692183959f93fdba39113f5c94bb519a3b4411b5abc6c443a374d5a1fba6dd7d0bdfcd3bfc97cfe1293b433daeabe536b10747c67fb1c6997a43d568439ebfb1a865026271f13e5e0fe99ff4132e97399a41087352f1ced549d77f7f264d0690f7e5be522b9dfdd2d259785f40c8136fb7dac9db08709366f735ee29197d1a7c00592a7873d723177ad041cc718eeb8d48011673562a293d52018b012dfff555c557b3642e51a0e5d51c0e37bd311419912d6bfad66e6b8fd785cff1ca1dbe4f11d99fdf1⟩,
 ⟨47,24,0x86b2a51d3e5b4e874577d5b6c6900667add4c1805fdbd9772fa45a7012c922d3fd97afe4f5b6f49b392a729fb745f45519819d145b9ff1ace05fb8e4937025496d94e2aae802da84bb8685dd610d46c9d4f7eb3a7161ecf3c4ceed261bfee7cdea3f2ad5a6d0f3a0f7e8bc55ba5263a2338109d8f20c9878facf18c623ab5249bd116ca3569b842be71aeaacb68b96b6a43757f46d9e9b0670dbe5ed173eff09153bc8a67555b89554b97f5d3491de65f77fad432cf63f6314aac702573a0f249a254df84ee4ee770fbbe58ef661027a8251f9060e0276b7b5c4ec014f895b2d9ac708a685d778113c83c2ed3af0433c6fe8537f24b6f5afe523bc2fbd18abb82bc403ed2cee975178e1158fda322892adf2325a⟩,
 ⟨53,37,0x176653159d7a4a328df4d931d2b3ba8ee7e5c4eb0dfaf9cea8cce9b0ab5f2fb3ed4d5d7a67335731f96ac26f4938443b8d16854a8ab7f24652238355c6b229d6ea3fee495db20908a0a4c1368439a6901be5a01ae7f1d5ab3ce98e1f02c1952875c74e6cc5d3c8f09d0e54a7de9399a6a23ab5a789769d47597fbc94f92b0e318d3d59793fcc707ad9f3b6c9bc1a3641d68486cb1aade353d420a41eb53434353d992df47517dee464490091d6fdd9f0d3807473830c4de8721013e07e766442208eec05648e263bb58c29ba377c0e1384ab66fb2ac5d682eefd1f9d20c98463d6bd100cfe800b06ea34f4df091d2227e7fb8c9af33ae7effd91c124e5d80ad6c92d39b7c93fa537ea20548783f805b96e8c443f7eed476bdec6088b25658fd9275ee99cb78d4f50d9635d0cff09c659bfad83410baf389c73e4f4d5e58c61ba8e599fd2bf1703c6e5b51e6e0393833206d2e231fe861eb4542817bcdd50f05⟩,
 ⟨59,8,0x1846d45ba93bcfa668eeff111ff3cfc98b7f3e936d1ce6fcbf578dd958745a8070ce285f3225b7bf7592f2f301d4e429e8bc719bcb5c6ccd023d87407ec1167347c00978f088f6ee0343f5ac8398454a4c98c6636f26a7caf4c3a34f42ed2e55bae32fc5a433616467e1911a9fae6fde3087de708154afc86c9d0afc99dc8f42652834134dd9f91d50d925d0bfa35f793cd343596768143c745e6c176df15a9e6f9b56209af8c17adbf09dbe8eb5fed244c911aeb77588484d25c6edea2b78e82aa9f19bbbaeb791ae7f44e4250a340b9b9488e3766789124942e42af7e723c7459677e176af91f092d7052a60db6d011c5cf6ab16108afa4d026692b1bb7fcb3d0f3c16ee880cb5df068fb3294620cf1564627e54185433bcdf5c7318ec3f5af577933b16de9fb6983fb6410f548eac131bac3ce47f3a8594c3111a1c80279848079a72bf0e9bec67abbd49b0b5c7ef7cd485159488e5ec6a1b66e99e66eb478a678c8d682f084fd9977794d39c8efcad0bd18435b057a53f7e503f80120c2ce8a5e53bf19d9ee6778723f3cc2adf3eb6b2efb652c9cba5b5c8516ae87dbd648663fed1d0474f87f2a93f901fb54b781701f4⟩,
 ⟨61,7,0x1c6f373d7b805f88c54fac978f4b5dff54d22acd7d3ac7f2254b00be8c59170f654f8f129aac99a996c0ca10f396ed0cf2e77c3eb2bd4d6b7cdb1174a5fd14cc732cb6259f01757e5465f775a6895a7574a08ef9e16a5aa557a77fee6b5ab1c3552827b5e7c6abe1bb5c6acc73ae43e72cf99200a2f7761a2bf673fc5115460a9e8f15638fda04bc89433f86f920afe6e72c12adbcaffe6c103b696f6746385bfa14e54c490a797a0a13dd35cf90ac4140438cd9aa0f7e9df33175c3f5157e3ace39deb7b23b18ecf737325790fedb7a697a3ca95c50671bd97b7456bbaaf32dedba4f19c6fd9d0fa015a5180f31806ac6af2db6751d832d7eb4c1b8ea6f574e8075ef6bc5e0d8c958115728e4f5888630bac92b0d0e7edad7ce089123f3dfc7513850356cc682c8ff0c15a8cde40e1233c2e8a42c3caa4d69385b61de9190e110006e41f889c56cbbe587a91fee772c378d47179021c638eb0a44c3f00630f5205f18b84df7852c636669bd740513acbff16afeb19a825e7fff9e906bac9129b94ee6755d4244433a1dee7d171c5d1d31f19eeba49baf1de9395bae37cf7b9ca51b341fa10e8ca4b8901b7a07026e04d76cc4e85ba4be2ad35c9de0640dabc5bb7a2ac4ee9ce69b0425e71b17dc48c8998⟩,
 ⟨67,37,0x145dc0a714c5e6ed07fd6ed2f5a83b93d56d886a07758d4d4efe4aa920a5ced5a30011161f0e91b4b41c094fcb39696f1f5aa167870ef76866c51dfb9df2f6fb43409717c2b645332fd1d1715419c47694e780e4eb38503744fdf8ca63d2e97c5d58728fd53f95497b9f21b4d04b87f4d1f930635956afc717e5e47b961b1e3ded19b61e7f268d39233b6f7d07fe60c8b107765411b1091ce944e95f8e7aa2c49812623989661b60af6cecddd61d957f1ee15c8389ad7390c2523c632a5982fe69b0817d22c2afd436119c91acb344c5610058c79b03b57bdb873fa2718b931761da986f30eb15ab69b112f78020fadf7677ab8a216f7e9b9bec55e0ae67fee95d0aaa6e9de5f0c216a011c812bcaa4e3597162420672ea5b2646477704e3acc1593ebac5acb4735562c3ca4fb4a53a41b2e387f069e9729451417e131987ca5531ead351ba1ac2ddb2fcc59776736662ae827e8bdd87572e4ce46bed1347111a499f60c262d824da0e1e1e3e9988f7335fabeb82b75649c81b16804f07f3df0a80e2f8522a2ae329717eb40c5b18cddf427ee3f79b11a22d8cd1eb74990a92fc05de942e8b4668455e72d293df22196c553ea94f202fed6b3a482a3517dcb8f47b7ad297f045ffac7b35292cfe69cbc462b6f8bdd2e82239f8cf3b66ca8fba167b3d1bf4dc9ecd7d17afaae9a1b2a00d84529f24d780e8c6c5f84032369b0eb0d3ccceff217bfc7f72d5754367a1ac57b311d7d538f93a835f4d4dcc38be633bbac3e4c7f7b9ed0e3bb66a37d73719ba2a⟩,
 ⟨71,54,0x1720ab36b9fb8d15182203fc31a180ecb8764e1c0f42c47c2d9071d5030740bac47bbe31532f4f677ff8e5a226054f3b241d39bf27dc7bc2b5b7bed8cb9a7dabed33c0290aaa7ed9465eab1c7bedb85af99a492f14871036069efb6e16bca32f558e1f7d3fd4ef6cca1f85cc8fdaa5d07d5bebe3a9062056e20525d620e4d218356a4b547962e878bf979f61bb5ed8c292e362f47be9f6c5f1f6b042f53adef66aaff03703e2e44d688f7cef45b0cd96a44588eab2a7ae46dba58ed22443a245169f4fb2154cba9c2f67830e9c71c64c20231fac0847d0aade93119387468f1740717c89a3f255f00fdb5bd3436a147e6266067f15f9bb6a5d0a2ea987e1b985eef338863a2ecbea61279434b3de72179d9af1849bb679b9ba1bdac922326d58302dc2d3f219d868954159f6bfc4cb3e3be4690464ec436a69ba5e4cac7d87c8051fabc24e8d7f881a1fcb281b32fee6d69b71527588e6559aa9fcc3c0cd5eb87a2f78fda26be6764121773e7f8372968238080ee8a01b2c028a4d253cce97433bb502930b8ad9c66f5fd2f6cdd42c4fa6b57fb4ad16de2d980285cbf68c7c1b5d3549301befd877d618ffa563ca1b3ae22db9f6b1d230b4067c0fd00540e2108147f56277baf2b2dd60e3af375e100130ebc47cfba5a3d302eef5d16aa0bc3db450b00fe6c186c5964a0a977e38bb498bd5f55ba79196e014831e774cadaa8b922f5b8c5b582cf327d50e00bbb33cf71a811178e4cb9cab9cdb92709854da0fdf4ee4a49309c1e4f380b828fd01814771c302bd73594e0a3a8003cfc5fd78931cd8eeb1c4420f9d297794735cd18415912968ca5a86ce887036636a4aa6e3bb53b8dd8c3d9003c59fc119d3cfc733c63756f845f675f⟩,
 ⟨73,54,0x6229237be1c88f2deb88ba60b4285d6430cd6e9add48c661b5b11c8acf9a3a580ac1c20d8ad1e5e5501167dd661923b0288aef62009f5dfb51b0abe00337684e7f3fd0761670aa6c0709fdff69bb016dbb428c71d4f9ea940560ca0b64bb49d92dba963a79861cfc35d8ede6de2ada4c59547234cd8468662a246a148ff6099b00324602f037727dcf0bef3ec5b80d2505db65099e2fd016feede068464e83464154a99c7f757aac98ddac2ce285ae90c3ffa3cdf9090548beb5ad4753fc5bfd6b5a8ea7f8b7e548bfd48609563f8561fe515d2bae8c9a3329fbf23e735d45bdb6a6c9d445df227f8839bf788f7d42a819572b0ed6ec8473c9f6e778df7eb83dd7da99b48721f4feb477991fa7c8dedd0f6cc51e3e09390f9a148ea8a9f940fcb9450389df873c6d8ab63437e74309ffcf78f6abe2018ed7329a5dda8551b1a1904e5a9bea47c0e73fc8416f5cea7a40301fd029f17838606899687d9a3e4aa6daf04ac24eba63e42967075de825e75461856ffaefc1483ef2f7f6626edf80c02cc1c84bd1b05b0909885ded68a11716189ffab0aa2f90af28c9d7a3a42d910f00178973c790536a1632dc1d74a2dde71ba9609bc4cb8f9cc0f9b62df06ed9afdfee45c3a88d562520344f61d697a05bdfec94d0ee2f54da5842eb3c2ca05494f40ce19d06beaab42bff0b8bf68dc19281b95d264516b790bc0cc0eb8ae4b665603d790b9d9c425e10e7e876f7b9cc3bc799f2bd49bd7b34d0a4fd2c6e167acc9c81c45318390f27b68af4509888fc54d57cb9e9bb89bc951021544027befa60f7c43ce34a8ac292278ba8ae418b447c4e3ac1a12807139c96a71447bc49f9e377ebae33c328a1eae6ffe9337cf00207b814fe6496700f089b425c5e748f455de7df7e7985371483653567246877e55af5b16ddc75ae882af16e⟩,
 ⟨79,14,0xd27012251c481f77b3be6a405fff78f37a4e0abe75210e5865c5c22cf22e71c4ab940eb38e2bbc9b8a6599c14d7d14fb7bd466941f47e449383942d4806fc5c7778630f43f985e723e8f12003e91ee19bcf9d7957799e43024f3e16f94604e73510f73a4bbaa3350737d6327c73c816864ecf4bf618aa15eff71f6447969bcb1e75ee55919b5ad4277f899ef8ee7d08a3cb2fcf7b64aeb7fffa6642177ad9e33a355341856917890ca9c001f02db0b3d4db7c0d654719c46bb09955e8cb21bfd8cfa6ab1c16dd01cf9c5220d58521b5cbe5f7c3f623f5baa386bc1b7152b81311e583a77aee6199fdd523e6ea24938047ac8de4ccfb4e6028db2abb5cc50b9071a609f4f10d9f03fded54f976a9e3989de9e74d1f4cb3591c30f8d4ae03139b98d64885eedc597d95deb4d99bcd8bdfd2a49fed275c5ce091ab6c7eeae263335bf9053e0f0fc412bf48112e70ad2b39c5492bbc9be9d2c7c1bf17da6d17da9e8e90b6e2df162b1c8c8cad91dae9e8ff00d03843b2616c58d6d6c3611a60cfdeddfbca5a29d2eccd574497f5b6f01d2c3c4cbd5453dff33007629b837c4d7279e3f5dfbd159bf7004d573aed5cb3bf3442e9c8c374c2834a0e07c01ececfe307766330f77fd78b457b6ac5261828453c54ec8da160285f89b465002f8a7d4410de411e63a9b917b983acff834b3dcddaf4b17da074337104ee4ae6e5359ad78cca26d057429f2d80431b0cbcf54d2b656b618846e39187b2f53a7a5629e90871ad7547ed06e92092fa0d178263db80089ff7e0f2232e5a321c138af489c0ccd972a1dbcb7e713bf57108c35bd5116497b81153be99232491976281470d3933ae3af5627d2d619522f3407a4775054ca0bbc5a11ca1a30286979b9511ef6445fa66b5be28c4c7a5d4dd0d675c4832c0bc5c78155e8c6a2c6873a7bae813cf1bcce2ad5602a907f8b4a8c97d2e13de672362c62f4d7dba357ba0cdbdc1466f4085e763faeb2fd879b8d7d39a9eb5d721c4fb8e01ff47f12c42be2567edc7bcc8d9d1508a622b84c6a3f145f0e5b7d63ef273fc9bf2293f13a09ecbb2f796c57f91b26b82cbc08a0a1c31c51335d⟩,
 ⟨83,32,0xe8dbef9dbb52c7799ab50670702f900a7b51f0d446b29ec819fb0993e4e59edefc571ac545cc9a5078767f9716a685469aed9aa06ec73b8ac687ab5caa641971b275d9c18c18b2e54ef533b1c369efdb23fa485216546267609f4df78894dbfdc9e42b77514c3f4aa3deb0cfc2834b69a1126687bf921491437c77500ea97a6cd3a9255d03c7cd73b7b3611f8569c85b4838596cbc62bfa764680aed8b11f5001f778f0ade72ab48b81d971eae3ffe4c39faf1c8648f6eaf6b9b53e373bca9ecc63207ac9b000626826c5cc92db753c8968708c73da084efc3ba490227ec20c076ffcd2c14ebba139171b588e44d9082ab02e4afb8760c6b760b1f86f785aca9e182ce36990f699cb741f845f39f789e9ce7d9aed3fa11d33dcd1cd3dfd9e9da0f25bcf3ba0f319bbc71426ab54699eb1da106d9ad6f90f10a8cbf0ffb4f736b96662efd86708d1473104fa5d3839be30dd6be8be97ee201b61d7d7ecb4f79453b96705cfeef1d7d24a0bd60f06903ebf789fdb47a68c4487269921898fd50de2358253f9220e901ae6c84dbd2ed1c6a82074391ab6ad27b7292e81d1dec72203599cf49b71ad4bbbdb8a09e052c8b19d4dde57b55e5f0917fe9b7d5584b4586f4763e8b1d73593de3b0cb698045a75da524ad3ec9686d22492ab3cfc2b08d5bef05d39fb9d4f9ca98387623dac62b57a0329e467e47feb78f5a6bcb2aaf184d983150d8ee202f1c01ad1539b1fecad5bee00a349c7c32b341a46301dc5b09d7ed2d2457d9c2b8d5f43cb7f0b3f6e7207767baceb38888ec021ae21b57f8d3a98ca62a7aa92f7ec77ca517a8768826d2a37d912bd920111dbc5cc01bbf55f0552941e9bd2fc004b481e0ab3cd9f7e1a65cbce74ba86cb7015254f2968a8717f454ed35323963f57cd48c65aae6d760ed8906b34090467ec9378ea9785aa4ec912c32e8210e6429161f6aaf2dd0b8af1d7f85e2f00a3857bd0b7ee9918e6d1792553332b18f133840d201993336d2bfb4d4430f73fc9d023999e99f74469ef5c3beb14a3882395206d23a467c7d7a7f42bd4d964cdd0439ff75fab2dcb927c62a6dd86fdf89553a20139c12f812ec453e5a3b05a0018f9472e3bdf1bf5b7f38337756b7e4731d709aed56ffd89a41b73cdadf82dc9cecef82c733a6ab16714c018584e4099f3920d5d8933b859666bc8cbf02827faadb0de25b54a40a26⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion24p2i0 : (stored24p2.take 14).all (genuine 96 48)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion24p2i1 : ((stored24p2.drop 14).take 3).all (genuine 96 48)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion24p2i2 : ((stored24p2.drop 17).take 2).all (genuine 96 48)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion24p2i3 : (stored24p2.drop 19).all (genuine 96 48)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested24p2 : Valid 96 48 stored24p2 :=
  convert ((combine (n:=14) portion24p2i0 (combine (n:=3) portion24p2i1 (combine (n:=2) portion24p2i2 portion24p2i3))))

def hit24p2 : Ark.Hits := [
  (27428688,768,48)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn3453 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-3453) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn3033 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-3033) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn2613 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-2613) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn2193 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-2193) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn1773 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-1773) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn1353 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-1353) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn933 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-933) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn513 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-513) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn93 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-93) 36=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn57 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-57) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn32 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-32) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atn1 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) (-1) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp24 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 24 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp55 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 55 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp80 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 80 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp111 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 111 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp136 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 136 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp167 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 167 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp192 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 192 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp223 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 223 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp248 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 248 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp279 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 279 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp304 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 304 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp335 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 335 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp360 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 360 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp391 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 391 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp416 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 416 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp447 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 447 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp472 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 472 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp503 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 503 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp528 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 528 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp559 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 559 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp584 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 584 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp615 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 615 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp640 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 640 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp671 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 671 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp696 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 696 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp727 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 727 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp752 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 752 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp783 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 783 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp808 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 808 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp839 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 839 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp864 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 864 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp895 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 895 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp920 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 920 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp951 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 951 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp976 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 976 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp1007 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 1007 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp1032 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 1032 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp1063 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 1063 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp1483 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 1483 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp1903 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 1903 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp2323 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 2323 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp2743 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 2743 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24p2atp3163 : Ark.batch (row 41430000 24 48 hit24p2 stored24p2) 3163 291=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span24p2j0 (X : Verdict) (v : ∀ y ∈ hit24p2, X y.1 y.2.1 y.2.2) : Pane 41430000 24 2 (-3453) 6907 X :=
  (stitch (l:=(-3453)) (n:=3900) (r₀:=447) (m:=3007) (j:=6907)
      (stitch (l:=(-3453)) (n:=3508) (r₀:=55) (m:=392) (j:=3900)
      (stitch (l:=(-3453)) (n:=2520) (r₀:=(-933)) (m:=988) (j:=3508)
      (stitch (l:=(-3453)) (n:=1260) (r₀:=(-2193)) (m:=1260) (j:=2520)
      (stitch (l:=(-3453)) (n:=420) (r₀:=(-3033)) (m:=840) (j:=1260)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=(-3453)) (by decide) tested24p2 survey24p2atn3453 v)
      (stitch (l:=(-3033)) (n:=420) (r₀:=(-2613)) (m:=420) (j:=840)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=(-3033)) (by decide) tested24p2 survey24p2atn3033 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=(-2613)) (by decide) tested24p2 survey24p2atn2613 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2193)) (n:=420) (r₀:=(-1773)) (m:=840) (j:=1260)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=(-2193)) (by decide) tested24p2 survey24p2atn2193 v)
      (stitch (l:=(-1773)) (n:=420) (r₀:=(-1353)) (m:=420) (j:=840)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=(-1773)) (by decide) tested24p2 survey24p2atn1773 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=(-1353)) (by decide) tested24p2 survey24p2atn1353 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-933)) (n:=876) (r₀:=(-57)) (m:=112) (j:=988)
      (stitch (l:=(-933)) (n:=420) (r₀:=(-513)) (m:=456) (j:=876)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=(-933)) (by decide) tested24p2 survey24p2atn933 v)
      (stitch (l:=(-513)) (n:=420) (r₀:=(-93)) (m:=36) (j:=456)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=(-513)) (by decide) tested24p2 survey24p2atn513 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=36) (b:=(-93)) (by decide) tested24p2 survey24p2atn93 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-57)) (n:=56) (r₀:=(-1)) (m:=56) (j:=112)
      (stitch (l:=(-57)) (n:=25) (r₀:=(-32)) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=(-57)) (by decide) tested24p2 survey24p2atn57 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=(-32)) (by decide) tested24p2 survey24p2atn32 v) (by decide) (by decide))
      (stitch (l:=(-1)) (n:=25) (r₀:=24) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=(-1)) (by decide) tested24p2 survey24p2atn1 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=24) (by decide) tested24p2 survey24p2atp24 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=55) (n:=193) (r₀:=248) (m:=199) (j:=392)
      (stitch (l:=55) (n:=81) (r₀:=136) (m:=112) (j:=193)
      (stitch (l:=55) (n:=25) (r₀:=80) (m:=56) (j:=81)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=55) (by decide) tested24p2 survey24p2atp55 v)
      (stitch (l:=80) (n:=31) (r₀:=111) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=80) (by decide) tested24p2 survey24p2atp80 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=111) (by decide) tested24p2 survey24p2atp111 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=136) (n:=56) (r₀:=192) (m:=56) (j:=112)
      (stitch (l:=136) (n:=31) (r₀:=167) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=136) (by decide) tested24p2 survey24p2atp136 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=167) (by decide) tested24p2 survey24p2atp167 v) (by decide) (by decide))
      (stitch (l:=192) (n:=31) (r₀:=223) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=192) (by decide) tested24p2 survey24p2atp192 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=223) (by decide) tested24p2 survey24p2atp223 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=248) (n:=87) (r₀:=335) (m:=112) (j:=199)
      (stitch (l:=248) (n:=31) (r₀:=279) (m:=56) (j:=87)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=248) (by decide) tested24p2 survey24p2atp248 v)
      (stitch (l:=279) (n:=25) (r₀:=304) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=279) (by decide) tested24p2 survey24p2atp279 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=304) (by decide) tested24p2 survey24p2atp304 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=335) (n:=56) (r₀:=391) (m:=56) (j:=112)
      (stitch (l:=335) (n:=25) (r₀:=360) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=335) (by decide) tested24p2 survey24p2atp335 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=360) (by decide) tested24p2 survey24p2atp360 v) (by decide) (by decide))
      (stitch (l:=391) (n:=25) (r₀:=416) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=391) (by decide) tested24p2 survey24p2atp391 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=416) (by decide) tested24p2 survey24p2atp416 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=447) (n:=392) (r₀:=839) (m:=2615) (j:=3007)
      (stitch (l:=447) (n:=193) (r₀:=640) (m:=199) (j:=392)
      (stitch (l:=447) (n:=81) (r₀:=528) (m:=112) (j:=193)
      (stitch (l:=447) (n:=25) (r₀:=472) (m:=56) (j:=81)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=447) (by decide) tested24p2 survey24p2atp447 v)
      (stitch (l:=472) (n:=31) (r₀:=503) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=472) (by decide) tested24p2 survey24p2atp472 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=503) (by decide) tested24p2 survey24p2atp503 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=528) (n:=56) (r₀:=584) (m:=56) (j:=112)
      (stitch (l:=528) (n:=31) (r₀:=559) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=528) (by decide) tested24p2 survey24p2atp528 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=559) (by decide) tested24p2 survey24p2atp559 v) (by decide) (by decide))
      (stitch (l:=584) (n:=31) (r₀:=615) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=584) (by decide) tested24p2 survey24p2atp584 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=615) (by decide) tested24p2 survey24p2atp615 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=640) (n:=87) (r₀:=727) (m:=112) (j:=199)
      (stitch (l:=640) (n:=31) (r₀:=671) (m:=56) (j:=87)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=640) (by decide) tested24p2 survey24p2atp640 v)
      (stitch (l:=671) (n:=25) (r₀:=696) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=671) (by decide) tested24p2 survey24p2atp671 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=696) (by decide) tested24p2 survey24p2atp696 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=727) (n:=56) (r₀:=783) (m:=56) (j:=112)
      (stitch (l:=727) (n:=25) (r₀:=752) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=727) (by decide) tested24p2 survey24p2atp727 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=752) (by decide) tested24p2 survey24p2atp752 v) (by decide) (by decide))
      (stitch (l:=783) (n:=25) (r₀:=808) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=783) (by decide) tested24p2 survey24p2atp783 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=808) (by decide) tested24p2 survey24p2atp808 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=839) (n:=193) (r₀:=1032) (m:=2422) (j:=2615)
      (stitch (l:=839) (n:=81) (r₀:=920) (m:=112) (j:=193)
      (stitch (l:=839) (n:=25) (r₀:=864) (m:=56) (j:=81)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=839) (by decide) tested24p2 survey24p2atp839 v)
      (stitch (l:=864) (n:=31) (r₀:=895) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=864) (by decide) tested24p2 survey24p2atp864 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=895) (by decide) tested24p2 survey24p2atp895 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=920) (n:=56) (r₀:=976) (m:=56) (j:=112)
      (stitch (l:=920) (n:=31) (r₀:=951) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=920) (by decide) tested24p2 survey24p2atp920 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=951) (by decide) tested24p2 survey24p2atp951 v) (by decide) (by decide))
      (stitch (l:=976) (n:=31) (r₀:=1007) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=976) (by decide) tested24p2 survey24p2atp976 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=25) (b:=1007) (by decide) tested24p2 survey24p2atp1007 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1032) (n:=871) (r₀:=1903) (m:=1551) (j:=2422)
      (stitch (l:=1032) (n:=31) (r₀:=1063) (m:=840) (j:=871)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=31) (b:=1032) (by decide) tested24p2 survey24p2atp1032 v)
      (stitch (l:=1063) (n:=420) (r₀:=1483) (m:=420) (j:=840)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=1063) (by decide) tested24p2 survey24p2atp1063 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=1483) (by decide) tested24p2 survey24p2atp1483 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1903) (n:=840) (r₀:=2743) (m:=711) (j:=1551)
      (stitch (l:=1903) (n:=420) (r₀:=2323) (m:=420) (j:=840)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=1903) (by decide) tested24p2 survey24p2atp1903 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=2323) (by decide) tested24p2 survey24p2atp2323 v) (by decide) (by decide))
      (stitch (l:=2743) (n:=420) (r₀:=3163) (m:=291) (j:=711)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=420) (b:=2743) (by decide) tested24p2 survey24p2atp2743 v)
      (apply_pane (h:=41430000) (g:=24) (k:=2) (n:=291) (b:=3163) (by decide) tested24p2 survey24p2atp3163 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset24p2 (X : Verdict) (v : ∀ y ∈ hit24p2, X y.1 y.2.1 y.2.2) : Strip 41430000 24 2 1 X :=
  of_pane (span24p2j0 X v)

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset24p2
