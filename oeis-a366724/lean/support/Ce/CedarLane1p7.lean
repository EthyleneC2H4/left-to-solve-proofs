import CedarSieve
namespace A366724.Cedar

def stored1p7 : List Ark.Mod := [
 ⟨5,3,0xbdadeb⟩,
 ⟨7,2,0x149357387db97⟩,
 ⟨11,10,0x126a78b409e95a32d6efc0d67147f5⟩,
 ⟨13,11,0x1de3a57c3624dc63cdb34a4be420b855f577a318093⟩,
 ⟨17,8,0x16ed303eef9d6b9f5f61bfe7ad7462efe31d5f7db2a17d9b9a59b1ff4c3327bce4aa5dfab⟩,
 ⟨19,3,0x3b3d6a1b3fc3f662be1d54e890f5c44af11de925adf93f0e980a9d03d97bfe8ac5ed6f9de8236ef69636796d2a⟩,
 ⟨23,18,0x1d46b527387251e7bf6c677f87181812af9cd7c29a13c1329626374ef244e73dc8c5601b9683706e06bb4dba35863594f5c4b4624762ea3b3c901ffc4d9b242af6a92⟩,
 ⟨29,10,0x105e888dde27f1d2d36bad9ad9dfa7cfcece9d0d6176899c3957e6f3a635a19094c2f24fca772f6e480e923fc60e9682b010e8886cab57c4c2518d43f1db60be395cf0c177b00c72821c79251486e739a6f563a7e05ccb5ebe693094e8cfb52b62d3993682522a4423d⟩,
 ⟨31,1,0x78162da6983de643e3b59fdab463c9a60fe275872c8ba8a63e235721ce86a9123eea279154c214d690311c14bc41674bc3d79e114061ac0139626ef83abbc7aa3be1d222658dd45d963b90aa8a8c14ac8a6fdef1c43eef71845b49e058a813a06b2ff40704cafb68ecb39cc9641d362c83bcabbf091c91e4⟩,
 ⟨37,22,0x155b61986d8064d1b2fecebcdb26d5343bdc2c4decebcdba365f8064b6c330db556799becb7791f6f71f0f1138ea6ae458c3bb4eaf958ed37ba595343f6c5a0999816563a689575889cfe3b1eda7b4c157c9f21fe0767e7a9ebfe52bb6cf8efbdad86a07721f7a1a81dc85ed6b3e3bff295db7aff03b3f3d5a1e0abe4f9a7b41d8f75889cfeab016563a68b33f6c5a0b2a6877ba55f2b1da4ed5c8b18773a9a1e2273dbdc7ef239e66fb2da⟩,
 ⟨41,9,0xbc2c1cc0a5caba799d7a8f555c42b16d1e4b6ef897889ed10fa665f5b8b873a1f6bb429dfd8d7c371d0737d9c15ad41cdf67051b35b1fad01c653b719039eef143da76fda2ff84e5fdc6d5b9ebce3097f958f5bda47cd3e6fb382b504ce8c24862d7bc4d4dfd88c3ade2d286a6ac1f84532cc6bee2f16bad3b7edd7a1693054d8ec4dd05185b9d8d2f72f2a858f72370f43d855c19abfcf598b73e9c767fc4d6319bf4da612ff2b3ce359566f68a2c077c4dafd04332fb1adeb26bdcfce9e030a91ef7bfd93c9da58e98effd7b8dfce3b0fa⟩,
 ⟨43,39,0x7b776cbb30a16e88e854fea5dfa4754a122fe4ac53fee04097af1dde3207ec189c7de4c6193a6385544906bb8da1c23edfa3fa8bad7d658da57cfbc9eefa8796323cc8bcfc4d5db61d134e4e004d75301c5148605dae6cf5731f74c03d6dc0f7d3acfde555b93b70f702d634181bcc0791778e985bd3c3539670c77c72c3d4110c0ccf7f6b5528bd4bcde4b1ed27f0526c602a2a34d83b010ff7ab19e978985b67e69843e292afb8fe9c7e131fd87baa3741f1e1004c5dc27e91ab620a9b7d9fe00ccaffa8c5fea799c1d1a3522581a493a1ae420769cb53e406270e1bae437a431a9b7d9fe001⟩,
 ⟨47,25,0x41f3498b298d9073f4e7e58ff3645e2ed666dc3b551248fc86d5b3a86c5bc2d7b52be67e3bd613afa91310989cdb86d2477997faeb11f398a72d9ceb5efc9481bae66df76847e53026c87639ac5b9da1d74e34dc2116ca355369ffd254ef7965d489890d1eef3b0fdf4cd6554538c1505e36c274e9b9c9203fe35ef6f6d7cf4b94e293e9f166e4374c25326b244fcd23cd1eda8d93a9ef84322ba3d1a49523070b82b6230da055295e4599a6501366feaf04e3c832fb6b9d9eab31c64dbab06e4f6a52b711f95bfc5cd2d3d0c9079951a76d4a44c0778053532d9744d0e25140eecebafe9eb6ac826a6966afb8ee8bdc708e872b75b7b9bf5238decfff208f76758cba33b2106b67de4cd74c4358eb204a09e3f2⟩,
 ⟨53,5,0xebe33afb9d930b1f0036a14e1107a97deaa45d9c8787db523f1f301f7fac92a8df3482a1cd47805c99b096047ec4e7b77f768007e86cf6df4fff38832ebd09fceca4075d48ef9ad7db4c0d4756aa7687522fd6ab44f049e63bd0adb7b4bd68c8d775d486f85913ffd619f3e6b7fc37452647407ca79d08d6848c4330dcb673cf2f64a66e83edd009679303c30e3b93f93b8859cb12991ee8108417077b57de4f47187f32ac408f6acac34904ef3194acb08bebb42709cd82f499308f98086a922e91e96fecee86518a3a59cbb6c69a21f8359810194e7e0b6747dc6005987e8e9778ce2b519233897a319ed99d5bf615194b7b83217b26026802f5fcd429186393f2b3f144b5a453f901d5819e3c2222a0e2ab523ab707a30051ce90ae864dda8ae7a443505f4d2d93561bdfc3e0bd9102acaf29c93ad14775a8a1ac3c1c0d45df105004b625d2e4319ca03db142efabb9f7cff6de4564d2aaf83c39e0c2ee⟩,
 ⟨59,24,0xea8711c8dd4e85d2aafff3c79c43fa520e5b53591fbba1b32206bb856f680f71870e502aae4e19ebc7ef7b99e59b762b1fa384060f138d0fbf1747e9abe8f775a6d69247e10cd87f4acc36723977fce90e56375997b671030c589eeba4b0ffab80179db1cb17747ac2fc90d5f734c19d93f7d2fe78bd5bffa2531de46ffc091629b3514d449e844d2db87d7fcccda4a6cb381b46d91c0bb174b0f694173a4d85ac98d9ca9863f60652b5cfb7e82ed6ce9f38cdba433a4456e49cb0a33796297e6b2ae8e7d243f9d32f07e0c92c600331441a94e097e91c74e805b7d7343712b831d2b5fdd5af27ed7956f5d247e2c657bb32b1bd08a0bb71e542df7ced4d412fdbc5ff2fa0bc5449dc17de9e9fd6e91a20fbaebf0950a481d16ea4ef3e0c2368e07507a743eabfef709755f759d5a5c0747ab5d4a4b13a2788ccdc54c31efc4d57efe74c7f92cfeb0a4f5eefe2f0f9f9df8de432ae27a4943894433ff073686e0fd5eef1b3c9b114fc114f7aeb8dc43bb0308da8b752779f97e95ff2ab7f5257e6f9a97ea30da7c33c179ae734c2f53aa5444f673636488f721ddb23af6b12cc1028327fd746c1e271a1f7e1f1611b516ea4ef⟩,
 ⟨61,21,0x1985a5fbc60d050872971903e648476c99e691e3de5c38eff2dd83674a99b8d0e2640a291d9ebb7033b758570247d9d1db39217c4fc8f9940f3aff41704e1e04efec2a766a4efad6e271ba3013fc90428c7aadd7c7eb1426565910885029893b68301d500ce3043abd36128dbb1bf5c3e4e8219791a2b163313753db937bf4ce8eb99f9207590039c3156a52ee1dae925ddc4f2a090b0919151ad4f3b2d41cec9084b6aa23c28f6093743935b43abbdbcefac4852286d87f04b601082ac1da3d41de33bd5087fe10abdcc7b82bcfc0420ab076be096cb957c402e95044127d5e8b3c61756b293602a5f03f41c68a662572fa85356786b3c0cda4ae72a9d0a5485984353d8c625a7a23952c4da0bd216f334f8bd74588ace0afe519fdc427660ca9a52a16992d4c510dd7984b1cca8be9a54a4986d5b58119b84763dab4ee6720b9d0a580ff7a512d17da11aa3856cda265e638ca8c73651a972c2b936f167b0da890e40795629109fd1e8622652cb72238912a968da9af3d2a1ddad693ef407b301547a4a2de6470e053faebfbca1b4f7294372a5f88ec0e9a05568a966651759df09ed87ffd02fb1ac3cfc2e1bf4f31bfde6cfd3101de99629ae31d2d46b5677cd66d452558e9642245efaaf09dd379ed4⟩,
 ⟨67,44,0x1cc5df3a72bd3233c36bc80550e273057fa1d46bf15bb390392fc46b9920dccea9ee70732de48ad30a4b406c9ffd757f02a3863d4dff433d747435fa8d1dc8959553adfb6dbf2a23bab82491907ae5aae8db44328abde4d89584a28702b9ead54f5f7fc0ba58c32687c7240bcf67de39af0b3b01bd8fa3414fa2cd3dcb6e050e6b6539ebf22edf0fed6a156c0ef8fa5c1674eedc3640da1ec424dac574062d474af742b1b1e12f7b65d2c6e769495beaa30235cfefdf6e6bcd02d7aa8b404e4966e234c31170ac7e3ec2f5aaf93824fbfcfd2df193c2b939b93f154805769b3e34014ce9e798b0917fd6fffd3f36cbcc6af83652eabf1611a87124fd897fbbb5d41c54f017b62109db3b94b54161fa62deabbb3200c7afc8bb028735b28486b9373389a17037ca7e0c94eed8ff3fdabbd2945ceedb0f2fc8bb028735b298f7dd46ffc7d834fd4273f49f48a379bd513d6fb16f8bdbe5a841265b42b59f842034dadef7242f74b588cdb1dd85a4ed87b97d52aa373f300801bbd35dabe67acc54bb82e174a1b86c7e7ad7eae33f98f9a3faedcef79ecdc6d39b70b735b4a5500afe0f49a77c090655e4ad230e2c5e0e537072697286e7dc054e57025fac6e769495beaacba5981ee17b59fee77af84a9cf3241fab484dff4dc68dd3c9a009c401ddba7a8a1ae5ddea1be3050870bc406d6b03b27c4b94e18fb1efaff0e4b3f092be52aa73469a43d27b1ae4bbbdf1db5c25460541d15f70e59bbd4d7df412e69b0e33aed9531b75b2c3fdb879cadac264bf5⟩,
 ⟨71,20,0x155a6c69fc24b5fd81630201479599623ef1f36b0c88e8703448bc16ba377cfb99aed4e924fe4d8b0e8b8e56a6ec08a4167cfb649da3c124d0e46296646b96ad33d258328d187ccb13e01d11fdfc77d2e9f122d5cabebc9acd13d8fa27371ce91b8e6cf89909a0bc24ed1046c5c743be9040f34042f92ee6407764fab9998cb99a7b789622b28356ea0a662ba2b23ced4e64068172ce58e977b1dd6388841f3a227c2a2a63419564d355b4d2e1b1f85b1b63933a7213c25c258f594601a78990381a31ba7397c1bacf698999aef04708e4c22a995a239d768b69a10b982cccb9e31195a6ccd944be2bb54a78efaa83e3d890d3c5b9edfac3c0b2e8108b4936e6bdbfc22dd4872a9f5f11d098e4ccee1fbe94fdfc32e23171e5c94c163f8bd7a1f0fac95e55c57bf4c703a6c17b2bdde35930838df17cbebbd2411932ba9b7be6eb1ccec7d75c5f31ee72c89fc9e2e23cc2c5d72062e170e2eb898a0ba5dd41c5be4c4066289de27f2bc20b8ea9d0293ec1eba5532d43204db3a58844a85d61be493780e0ce935ae253032d125d23a340a5a10335e7b75943843ca048625c34f6e4f521c326c7a8a04078c61fde253544f23213803c59fc119d3cfc3265027b29a05324a9cca3e660cf471b2e215d14ab8927ded7c47ee82a7f469547d621e7d25047810c33a0d655e859e42d05497b13098e226d1205310d3f2082c2ed7a9f84e76545a916e8c5d7d8b0fb4e409a44dca502accd0b0ed215c6f9430dad45554435ab0486c09b7789e2d264f0aa7be65a5c8a488dc89a6d51dbddbfc9738da3b2d23447f7f1df4b589f00f1b9a07422536a5e55845f675fe678c6eaded8776c94cf39bf576d8aa8d56d11780280cc9e7c980ff2f5d24cb⟩,
 ⟨73,16,0x1cd64784732c0686415258893ea701a11ce15099ca75ce4e30fcd675b37398c001139b80512a1f4bd0c291aade27fa829c405238c8af6a334778e1a406f02e1d1fdd86a9821145f1153df0fe29e81e3f62d535f9fc3ce7a8c0c05c84eaf762eade2d0e7b8c7251d4116557334ed1893f3c6efd75c1447ba90c60775e0b7d788926853c4b425cf72b123308c0b360255fefbb6a4304ab1fc2b0ff29f2454661cc837f8942b44da0d45bcfb3e98da41aad5e4d8c9d44dc6bf192df8956ebf4eb06ee08c2a783568605815512e7fc480ee2d5d6f5df4261b6336706961765eb1348e300c36e05f9ffbf088075477cd3c37e3b2c47722ec2fdf7a9a98c3034bbccb86cade2136a45829a5cb4d3c6bb5fe1ad2b1bbdf13ed1975da262bafa62e496038e17c414ebf126f53428cd159865f061d3d14003de4a8fdf9ab554b8ff32a684163bb8e0cac48d2c07288236d2e1b46fd201ae361e0fcffcee6924b98adea5a6df730eb4a272b618e6470047ac1a292dbaf805e9b2fe351488be2eb5f813d92bbe84c36c66ce0d2c369525a4a61870054bbc23460ba3857d64f30d412ce237469ca5870c673f0613f6308cc548f7d87e8e7e1bb3931af0b51f31c7748bb02caa67686cadd927bb32245bbce3752c1378994a7b0313e2e8057be70d93dc0ae931c8883df3da02c8fe144c2cd9125ef86e8bc9dc15d675461e8c88688dcc4bcd9d11eb9a649508a554ff4673e035fa42ad99f58732a5504c582e4c439ae44bdcf9864575ee08e5057cadea263894d9a2bb442ba1432e7659ed819459d9fa1739c383501a5c59f350d823f1f9ee209f8b2b2d9114e6696ad3d491c34250713a179ba0292f1fe7e713c4f50339dfb1de84d0204054546de3d348ff262aaca349933aee2b6e1746a3b72655361b4ee651f4d3011e64d2847ae04c6f46b⟩,
 ⟨79,42,0x11e30524052ec50b786451fb2396f8e152c27ba05fa8e60c7d177da9b3da0f44e09ae5a760fe8b0e7c354a5626b809df0af9d66116b36d7266ef6da8c6000ae5e27fb6f05fcc2a0f6ae270f3634f3b69c3a330b1843910abbe3822a183398186f2a94e59dd541720d5e15aab7f4604a9a7937805e9a248136f2cdb962cdb73c3eb70370cef66a1553ae403716821208ea1c0ba543ce17b3873c3a52c9c636b8cfcc1c597eefd43a3dfbd3636d98bcf69511a8be9008f5bd6758f85410292acb11164702386df67648e50acf7dbb2737ceff74231f920ae466c0b11b278fe238a530fd7e52d21cef08a0385389d67d3d2c41bb693572fb1299737c5035cd9d5362467b81e71dc6add647a8591f5780173166048c5aa6be466952837a3724b04ebf2927fee3529c1ef7f4f2fa28a644b814ca1e69c016f333f3c11fa0c88b3b11f66b5bec19f973ea66e8face58cb52975f75e364a08dd956a2adaf46a59f8516887486e9bb3d32c3a4089bbe24e9124116ec0ba70ab94e3f5a5c4d9f3c6ce3e1b6fdc58e5ae3e4c4e821b69ff816179ad87e437e96a55200d9c4d6146c1fcf01b9926fca4d46ca0b5b8a2d10e90dd37d1a967e0c0d09e3b8b3bf36f981cb610f626c8fe27a0eaddadbbef787650683e7005f15e761f7ed23a2e7c08835d0928844aade5bb85de672c7c18edb7bdcb19f077fab251db2aab2712e88101cb8bfb46947fea4b137f7964477ee5d69117a8edf248954580a05bfa9edde4b10d357e3e1b828a9c0b474a8b3cea54e708b1eeb897826033ab219cb691c9eabce5adcde5f7d96d143c9fcac356c6f9f1c23808aa0d13a1180dd3cdc15357371e7aac54c648ae96b1445d35baa1ba8febcccfb2958ad45cf863334a6fc2fc7a8efb7be97127ab4a99640eb8efdf713408a306f2fa731b89b502a868fab4236cfbe4999fc60b8f6cf92079afb871433affce48fed003e0de5f4280b161d6bed6da52cb64681ce2b13eb1f51dc727ed4666c88cde3aabca0743b3c79ec7828374dcc4ce1886d9bb7b6811205e2619ba1a99f4d7e32ae04be874144a35ac25d1a23aebf3e9520c521b55a551d2e0e012562d0⟩,
 ⟨83,13,0xc548c2c0ed3acffbada520112754aa454ec6973bd4d87493170190cf6916d64db007eb6a0860cab124f71009da4c6e1a7531056b3b9ff20307802a4b15a254bfc412824c52690697a81d207a1a4449f6b64a187cb98bf2e212cfe1926f1603a163bb76d9be6c8d19ffa6f13bb1ae0e7266f5a3e9729e0874a7b11a6d77b8c8b33810da9c0f58137f9334f2ea91496b7cbe67c42723f972f2cf901bf3fd8367a37861550b46a045ddc9393beeeb4d4c77df1e64ea8499bbf62e5e8c117388cd2e84f543448fb8c32a94e55fe30d8df0cbe5c516bc0cf95fd55d248fb7477f5528c469f3176f97e75db1c3916bf543c6976a626e83d9d45d3821e29b6202ce83a1d6522ee49f6db0fa1249af1ff531ebd44bfd8ac2de2789c19d75d8d4541eb013c440dae7dee69c2bff7911191e3025a31de4433b9e215baf12ea748fcc75382c07fff2bd7290165b693137840a3ed1eb069278ecd4881c8cd591ade7e979d5b158676d0588bd447f512113f170f1354226694b9ed34e039147a31202f20f63e6361beb33547b2bd22403b0b75ad5c4ffb080dbefb60cc79c1c2381a10fa482f82d1f96c68e92f4115712309a57dd7b6b9fb28ad0016146eabe3578d805145300787bcfa1a58e9180cb81b5feccbf1c6dd0724871074c7831d6b969722bf612766914c3297a47aea98df4aac06a7c91deef66e986af6c58b1f05aece2ef9c3bb57a60ab455e99aebb4a7e53efd4a13cb40e76f70a4278cae4e60a743996581832992758b30766c0e97c1c55df42da3a7226fcc9e0bf092b41d5d923d32d3fd69e32fb05781ff56fd73ebd21847f079e803ed36ab269c425780333df7be719908f36fe76a2dc4081c3eaebb55a0a596997d9fd5b60ccb12f9d945b8d6cb12d4f3fcc7db47beb05f7d161883ecfa862404f00973b0e5e41ff2e1ef2715cce6818f9a73fad7128e2556d82b4d8c99f5d76351507ac04f110341d3dce6ab68facebf61ca6cf1f31c4aeedd197b486d523b8883f813b3bff48057a77bd94bd66e4bbd33cb0fc7214f5eb3669aca2ad27818e336a1c083327f9778fdf9719a70400d775b88a9b141f230a509223e00c7f7eb2de3eb4c8d3038bf303328b43b1dd9a5991b0b1e9cf322b2fad558895c190cc585e842d6b250dc22868a932d3a42bfa29286775ede7c23f6b2dd30ac3be14dc93f0f85682e0499d610fe090ff06c8⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p7i0 : (stored1p7.take 14).all (genuine 32 7)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p7i1 : ((stored1p7.drop 14).take 3).all (genuine 32 7)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p7i2 : ((stored1p7.drop 17).take 2).all (genuine 32 7)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p7i3 : (stored1p7.drop 19).all (genuine 32 7)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p7 : Valid 32 7 stored1p7 :=
  convert ((combine (n:=14) portion1p7i0 (combine (n:=3) portion1p7i1 (combine (n:=2) portion1p7i2 portion1p7i3))))

def hit1p7 : Ark.Hits := [
  (1703601,-378,7),
  (3278587,-275,7)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn652 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-652) 141=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn511 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-511) 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn470 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-470) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn431 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-431) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn391 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-391) 36=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn355 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-355) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn316 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-316) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn276 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-276) 26=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn250 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-250) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn230 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-230) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn211 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-211) 17=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn194 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-194) 22=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn172 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-172) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn154 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-154) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn134 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-134) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn115 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-115) 17=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn98 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-98) 22=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn76 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-76) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn58 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-58) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn38 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-38) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atn19 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) (-19) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atp6 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) 6 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atp45 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) 45 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atp84 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) 84 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atp122 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) 122 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atp160 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) 160 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atp201 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) 201 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p7atp240 : Ark.batch (row 15630000 1 7 hit1p7 stored1p7) 240 413=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p7j0 (X : Verdict) (v : ∀ y ∈ hit1p7, X y.1 y.2.1 y.2.2) : Pane 15630000 1 7 (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=518) (r₀:=(-134)) (m:=787) (j:=1305)
      (stitch (l:=(-652)) (n:=376) (r₀:=(-276)) (m:=142) (j:=518)
      (stitch (l:=(-652)) (n:=221) (r₀:=(-431)) (m:=155) (j:=376)
      (stitch (l:=(-652)) (n:=141) (r₀:=(-511)) (m:=80) (j:=221)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=141) (b:=(-652)) (by decide) tested1p7 survey1p7atn652 v)
      (stitch (l:=(-511)) (n:=41) (r₀:=(-470)) (m:=39) (j:=80)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=41) (b:=(-511)) (by decide) tested1p7 survey1p7atn511 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=39) (b:=(-470)) (by decide) tested1p7 survey1p7atn470 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-431)) (n:=76) (r₀:=(-355)) (m:=79) (j:=155)
      (stitch (l:=(-431)) (n:=40) (r₀:=(-391)) (m:=36) (j:=76)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=40) (b:=(-431)) (by decide) tested1p7 survey1p7atn431 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=36) (b:=(-391)) (by decide) tested1p7 survey1p7atn391 v) (by decide) (by decide))
      (stitch (l:=(-355)) (n:=39) (r₀:=(-316)) (m:=40) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=39) (b:=(-355)) (by decide) tested1p7 survey1p7atn355 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=40) (b:=(-316)) (by decide) tested1p7 survey1p7atn316 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-276)) (n:=65) (r₀:=(-211)) (m:=77) (j:=142)
      (stitch (l:=(-276)) (n:=26) (r₀:=(-250)) (m:=39) (j:=65)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=26) (b:=(-276)) (by decide) tested1p7 survey1p7atn276 v)
      (stitch (l:=(-250)) (n:=20) (r₀:=(-230)) (m:=19) (j:=39)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=20) (b:=(-250)) (by decide) tested1p7 survey1p7atn250 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=19) (b:=(-230)) (by decide) tested1p7 survey1p7atn230 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-211)) (n:=39) (r₀:=(-172)) (m:=38) (j:=77)
      (stitch (l:=(-211)) (n:=17) (r₀:=(-194)) (m:=22) (j:=39)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=17) (b:=(-211)) (by decide) tested1p7 survey1p7atn211 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=22) (b:=(-194)) (by decide) tested1p7 survey1p7atn194 v) (by decide) (by decide))
      (stitch (l:=(-172)) (n:=18) (r₀:=(-154)) (m:=20) (j:=38)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=18) (b:=(-172)) (by decide) tested1p7 survey1p7atn172 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=20) (b:=(-154)) (by decide) tested1p7 survey1p7atn154 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-134)) (n:=140) (r₀:=6) (m:=647) (j:=787)
      (stitch (l:=(-134)) (n:=58) (r₀:=(-76)) (m:=82) (j:=140)
      (stitch (l:=(-134)) (n:=19) (r₀:=(-115)) (m:=39) (j:=58)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=19) (b:=(-134)) (by decide) tested1p7 survey1p7atn134 v)
      (stitch (l:=(-115)) (n:=17) (r₀:=(-98)) (m:=22) (j:=39)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=17) (b:=(-115)) (by decide) tested1p7 survey1p7atn115 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=22) (b:=(-98)) (by decide) tested1p7 survey1p7atn98 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-76)) (n:=38) (r₀:=(-38)) (m:=44) (j:=82)
      (stitch (l:=(-76)) (n:=18) (r₀:=(-58)) (m:=20) (j:=38)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=18) (b:=(-76)) (by decide) tested1p7 survey1p7atn76 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=20) (b:=(-58)) (by decide) tested1p7 survey1p7atn58 v) (by decide) (by decide))
      (stitch (l:=(-38)) (n:=19) (r₀:=(-19)) (m:=25) (j:=44)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=19) (b:=(-38)) (by decide) tested1p7 survey1p7atn38 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=25) (b:=(-19)) (by decide) tested1p7 survey1p7atn19 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=6) (n:=116) (r₀:=122) (m:=531) (j:=647)
      (stitch (l:=6) (n:=39) (r₀:=45) (m:=77) (j:=116)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=39) (b:=6) (by decide) tested1p7 survey1p7atp6 v)
      (stitch (l:=45) (n:=39) (r₀:=84) (m:=38) (j:=77)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=39) (b:=45) (by decide) tested1p7 survey1p7atp45 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=38) (b:=84) (by decide) tested1p7 survey1p7atp84 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=122) (n:=79) (r₀:=201) (m:=452) (j:=531)
      (stitch (l:=122) (n:=38) (r₀:=160) (m:=41) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=38) (b:=122) (by decide) tested1p7 survey1p7atp122 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=41) (b:=160) (by decide) tested1p7 survey1p7atp160 v) (by decide) (by decide))
      (stitch (l:=201) (n:=39) (r₀:=240) (m:=413) (j:=452)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=39) (b:=201) (by decide) tested1p7 survey1p7atp201 v)
      (apply_pane (h:=15630000) (g:=1) (k:=7) (n:=413) (b:=240) (by decide) tested1p7 survey1p7atp240 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p7 (X : Verdict) (v : ∀ y ∈ hit1p7, X y.1 y.2.1 y.2.2) : Strip 15630000 1 7 1 X :=
  of_pane (span1p7j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p7
