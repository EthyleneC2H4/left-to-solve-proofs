import CedarSieve
namespace A366724.Cedar

def stored1p5 : List Ark.Mod := [
 ⟨5,3,0x1d6b5ed⟩,
 ⟨7,2,0x168aeef7e9fb4⟩,
 ⟨11,10,0x13a63b9e47d6dc6bb1ff17d79bcdc90⟩,
 ⟨13,11,0x1d98d2682f027542a3df3ae7b99cf27b6ea49064423⟩,
 ⟨17,8,0xd97bf5f3df563fec62fa3d3f2bde59ae7af304a4a54db2bb42cbe9c7bcd4dfefe1623ffb⟩,
 ⟨19,3,0x1b2c9f52d9d8ba26f3dda98962e8aa32e98df6f9b9733036c4af8fdd6ea3ff9de82286cf6c22967e86097ff3648⟩,
 ⟨23,18,0x14c18dccd2342405e25b525cf85336923345c347ab00bdca9e0175415526788e3efee3a452927e87be7665da376fbeb0eb9fa420c68d611dca206ddd264979fe5a4f8⟩,
 ⟨29,10,0xb19dc06b3ba9783c4d7787c4778e33c691891192c819e2bfabf650df4ed1e11611807053fa7b4851a56f1f6ad82f8e83dfce6cea88645e3738ff88b4f4d4fd9f4d5b10478f8029aab8065785229eeeb40f282d2d167d12edd0d61daa31dc573ceaa91ed12488c78491⟩,
 ⟨31,1,0x4b4cd3424d31c5ae310e532c4220ef26bb3087ccd3fc7a76ddaa1ba6f981e52c0139600f86034d2fcafeb71796df0240b72760ec05eaa930290f82edc410db37be1b2ed32e8b27894941b8eb83f9dde64b11669163a5e6913a9190c39153cee214ec05eac56fdc8d49ae65560367a7bd93474062954c2172⟩,
 ⟨37,22,0x16e517be9189c8c5a8315d64b4614ef70b2a687f845ff4421fe117fd15343bdc2f25a30a5744e462d41a91b728bdf2fc03268dbeccf35b4c6d3a4e939bce7511d3ca0488df1b97f9f730f166604b2cfe2058ca504a7ae377df21c4f45da3f6aeaad7c86cc5dc0b2cfd9fe77b85d5343fc8b2cfd998bb87c86fed5d55ba33e4389e8addf094f5c163295fc4599812cb207e5fe7dcc6f8d281223a88e9ef3b69d2749cb4df6679ad268d97e01⟩,
 ⟨41,9,0x1cb727937fb70e665f5b8b4662d12a45d11e3f75ba58f7237954789d383663fb382b54736dfb1c87fd14ef97cd38e4666c4dc0e8b15a4f6823e7bbc50f69fb382b50735d4d917dedf0dc73fb1afc05166d8fbd85cc4fa32de17860ea84ab6a80d724473f3b4dd5662117c71ca2e254721290e4e1239c51737d9c15bba12075ee6a3f24884f1ee035fad91d89a0f98a30cc7789d3836fb8dfdeaa193e7391059b6b673bf07a799d7ae554c6ae0fe0dd0ba2ccb945e2bbab9257d7af5de49eaa656962e3848e90eb5d653229820ee2e858a74cd⟩,
 ⟨43,39,0x7d875d8f6ff32d5b0c51bdce8cb3a83fabc59c030c7494c4f4dae7b69c0eb79daaebf609d14fd63aaf57a27da9462baa6f3d30141f72437602e9689c40429e342cb08ac7f7f9dc3434ffd9e3855449074342c4dfc289205abc54859a0b080d0bdeaba841faa62316124107fc6b9ed0e140ae634f7298a34d82c0545ef66939970dcfb07d1827048f30cbd96f227b7a5a2fa495ded734e79f6cf9636c2c9835faecebe037a736156c34bf3f76c7756abb0b240a02a33ee0770aca57592558c07c64f54df207ead9a0ccdeee453ac691fbd8aa2fd639e486169d163ef0fe5bb546db4f77229a0ccd⟩,
 ⟨47,25,0x1f059047968074578b5e526946c3fbd43091dcea5aa356dc58aa33033a2bb5d5a28d7e049cb78f9db8376c29af246b48ce042763c82309b5314ec6a22213bf21d93ba690fdd9106e8b2fafcbecaf2d795357a9969077d45a29b6f5752ee93dc33d583b21a59db56413534c5ea15a63793ff9b005fdde588b7f1a5db202349a88d5b74a7bbab466083428ce326890fe0857cfcf57a770a3c1fed3726e4fdc2e8b5c04ff3160a508bbc1069fc387b981a241c074654363a93a9ef84751a0ab936d0a1216c4bea24547ff986108aac65406b45c16ca6139446f5d2c821fda8ac2ee4eebce2323ea9713640d193f0fdb78d41aa4e4bf083f2f4d9c2999e4483317ec15bfab22d989d013c1cbc707f796e38aff27cc28f⟩,
 ⟨53,5,0x14fbc1eca029dd67646323b1f8d5891d1212ec43966cae94db59caef1c61f20affcecf557d464ed60b2be814ccfd2b129bcf7cadddc199773f3dd6f9ae08e03f05666add0febbbed983985eebef30390b23aad7575e7d11e414463910eeac79eaf54bb826ac3505f4d2d9e792745f265a1ebc2cca306d2a78e10ab1d4e0afb17d3933b2b0b8a25ad228fccf523b84fc00e0b0265b08b2db705877d91aba779bd8577450c575f3b2b070bf98b95de1f9ebbd2ec0747fd16c73c726190be0775781e2b5e2367a0f697a406e9c148cd0be63a9d4a61fabf38b2750553cdc82cecb8fdb59f8fc07dfbdc8866c3e31578865fb2081a32ce996c6bcfb7f913a47f2934931df48b75aa1c859696950123d0bbb9a35d811dd9745c9598d18feeeae111e96dd21045ebe41b4464ab1803c663c017ff523a3da499f6f41eaa59b8b4dca3781a341ae4d61c5980b506174fdacf9f4a2ec3f372fe790e57e74287374ed38d3⟩,
 ⟨59,24,0x8ac92b3bbb2d678dba3a6bb8d9e81bdfeed374fe84cdb27e8d3ee2cfbc11f7b9dc35a0e43366e74946f6fde91c2172942df535ac49e4f3a31b80ef2d1722fe7749b1c7a4b3b18618f9752779f0611b51670a2918891a67c6fb879d0c5a6622be5cfa556015bc88f56ba94969701d51fabcf40bfd7dd59dd250aae32e6321e2d7b4be77ba34db20dc75a30fbe941407358a8d94d8a555f6bf3dc4e3abe276fa56aa2ae7decd2e77d21f34d59a9e1ba0997f5a55dbc98e93b7cabd86aa516065c59461aed88f7136a2dd49de7c18466ce9c6bfaaee9f6a89009bfb974b978517bdac401baf7f80ef03ca14eedef6b1006ebfc28b8c4f3656fee74fec0774bda235ff276636cdf4d499b854aa35e16eab56f759d5bdee12eabb76a165a97a8ef917046e19ccf13ff4b8c61bc1d8506c1f0baed912904c2ee49edc74eb8b4a9922538d6b8e1ee35bd9a73604c1600f472cee4e8125964b0faad545e5a07c4f498fa09dc82ed6ce9eb9f6fc6fa50f477ed2ab746c1e271a1f7e2afbe4e2cd3b773ac0fcb3ae8b0fecfa69d4f9f3ba73e4065b02a858daf21c607d0bec45a62e9c9fffb0f9a75256b4a9a67471618da8b752779f261⟩,
 ⟨61,21,0x1852f4c46937d2e5318ff4818b0b6b2fc8157f6ab62a051da43be31d43060721b7d3c005f960521d9d9a6079e39f1dae89a6eed77e3172cff49f09e59cf4bb68eb40ba92e2bf3a9d59ea1b1b72dbf695928600450efdc4dd4e7d0f784de191c3cef6c94f1c397623d02dea5da2c22e96d721490c77a9e20d1274402acbae3e2987da49aa673ef56c7ef5e0dd93ce8bbfa23e9e06fe1a9bdeaa95fee93b256cb98632ec53076795a7b71ecd02dbfaff4f3d198aca1d8b14edf5337e489fe0c4f72621d33dea3f9f380135c093f28c15a313071f10f87042cc21a9ea742952674c96a3d05d980e781aad70152399cc02230721e1763f89caf7ac5734d21650c6b2c7523b92ef5a94bb876ba49f1c1918b50e1f09c45e5a4631b1a54412fbc44de277eed871f1cbe76f13d49a0a0a1860bae4ed82ba22c6db1fa9b0d3112f29a19f6c89d5fc7dc0336f37aafd3c0dfc35366779f826ecec50e90f3ca0bf075c36b3c0c0097716912378184da38a24e9a8cda543fc4bb41eeccbce2106920f6b9b779cae755e45ed87e66944f509ad934a04f35fcfcaddf0629f4aa76dd66512bf641853df4e7eaa5d0b9514df5e35776e41c6c9ea46037753a32be869f75218558463957d90a65209278f93c601b2288265683⟩,
 ⟨67,44,0xdc35df36e5f7f96434f2e31965c5937dd5a6a0ef1bb1de26bc400f140fdc5b61cc9bb7653d15c763be143cbea5c577342aa1687d0c9953cd19275bb028735b298f5f913fd9237ab83e6f10b74605bbe7864d9f18754ca5939c459a6f1b2b11fb9593dec8448ad30a4b4e0e65bcad71e31c96c2627e3ecacf7c93a2b962c1fe23e2537f0135b80db9c60901a9fe07277c6a62c293d485ca477f27610db335b73e63e319ffecb1aafad94c7afe8bb02872dde8d053e8b34f729d6083213ddb33866a368353af569b5de367a057a60966505445a204a45dd833e4b03051e54eeadc1096139d1a7e86a69fde3cb163ecacf7c93a291586821d21ce23e9add9c81c921d46bf12d4e7e80a27b15379ab3e60ce91f339839ead54f5f7fc0ba575ffce271d2d9aaf8b77f2898d979e53bad9dabdef35af07b4549252afa207a9ad62beff3812f7b4602bca1aa15906fe5f69a15ff5b82a2f7c13f8971779ce2c34a209f5a3cf790ca75fa9298ff7ee104fa0556bbd255f74793fd7f92238b5839a50a88ba9445bbbfcbf99ae5cc4b8b00c608cf51a94a945ee65fe0af7871a6948fd430fcd05e78da43adb819a232dd67672e0d8daae3acec0a1cd6ca63d7e459473cb1fdfbc52eebb7320c07ad1e898f30b745fbced5b26eafa5d57e2c2350e24827a865b85e7debef25f3e6656377ec4f7d6f6fcfd170ee308ccb117cd85a429a34cf505c21385becbc16f1bfdf83d1277f5cd1f98e3db94af9fe39cd0a5f28498b3ab96f1fc6399273776f8f921b71b5bc39eef⟩,
 ⟨71,20,0x1f85b1b62ab69a5c363d76844735e8ed5b1873a40b17aff9a293e01d1228b4fa7dad22443d6a5df72e7df4602a983b97dcba1959f8ff1d73a57cf176ad80e4c8e417041670863e4190bd036cf9766399d76c2a3117142c8bfe1275bf06c53513f3080430ce83595792823cc2a514eb82d0e206a79cdbe9dfe48cfda84f6ce690b9e82c5c31fb6a030db2e00416746d8cd06d919d0aa7fa49bac605b259413e478b6f2ee99dc34dd3bdb952d14b15905a531f8397a8e8389896a3caf71aae3f7a7f0e027cecf324a30fea89465e8e0fe96c53709dfea2526a76827da6c2857d7f3eb5402962b44ab15588d239b61fec53afc72bdd276c2c87041cdc36b9100c580a6a59398a3d293c76738d261854db0efc7aa2c30023c667a3782c75eeb1e4732a717fe472b5acc5fa1031da92e95e595eaaac26c9f225cde55827f78d3fb6f11302a058db368c96b9da548d7aa971dae618c2edd3f1e8eecf2936a3a6584dcd9756efeb420342e696e65f5db37299fea0d4a578ef77ad4c858badab44e3cb5a0dffe9bc39a22cbf20296de034e4d2a9555b047041c25ef2b6d192d744c0a81636c82ab406a01f7829e8e440235b9d5f2dff15993bcafe1bc35fe91f12667bfbad7f3a8da4dbbd1d4a89e6cb3cb9b7bed8cb9a78f78568f4115fc0a41ac201b3afab94a09616d4c4f69de0dc2c0cd4677eb44d353b079072b36171df8d213747d1ad383cec9074e6fc9f702a81de39a87bebf31d8bb6abd259f95d4dab3fb14f53750a362a914f01ef3f8badc685a97c41cd697d95cb5d2d43e6f3216e960a03e72a96d4a9f3da6c7961e4136c9eb146088268100dc31a5bf51c388e0835fbd02bb10f1675bcc3a126d20ea1629004b298cadec55b706⟩,
 ⟨73,16,0x1ca7998d2a399a8a66f87859e0989c1b96538e6cfe8dbf44a4fcef87e15202b88c72c233c2d1b28ed548c85a43d8bc565a29f58adc9aa5ecadb7b45759cf82b910ebbe9c77c983e5a6e4ef2e534121ffe077d6265d74b19b1accae07b40f92ad1f7cb5767559e16502a4a7a0670c4f5e03531e908e6e7490c8018fafcebe6a64dbdfc7efbb411123d635408237c14527f290e00faa87ab995497a75090e97f118dc082790983ad6931b0761d0749d65f1de821b7a86e2585249e66bb1af01120fea976af21a525fd1ce6c9fa022d8d7b2c6bd515eb3946cc347d9bb5e385ca6f4e73773799966e4f9cbfb9118220f6e04d62bf15043a8679f782227192ea077978beea15b9b9c69778369b0c9cff302e2b44ebe9e3a98973a3daa19220d9d1509ba077c227722fb14cb07ed06a3cc9c81c45e96370b3d0919c0d0c7d278ea5fb715b70ba351db932ea5afe442c12c986f22ba873e4156c2caef156200f861cedb416d4441da70a7c105619df800c236622cce6ced9350212e9d62686de905a63d0785d90679e59edfda19e825547bc91f5075d1055e2ddb16ddc751a8eca29a04a0f87792f9e0502f95a5004c217ddea99d899f74598a316d289f00c33d530a1fb301d3bda22f2d826331bc70d07fb4d7b5d63218ecb9d555e1281a7203894f8a49cac9d27b87c14816514dc5602aa19ab50037015d4bfa6152001df885dbb26e843385139c6919153b85949bd08696cabd6886fb5fdd05f14dde1c9fcc5feaf38da834f89ea8c3d8ba5dc7b6778ab2a1cf9055b0b2b9820a10989b94f8c47810202a2a36f1f7a13449f3fee0c12c2089c2486ed0621d4793cb018ee0d73ce1bf886933891e676c12d8db89291d2d99edb7bd8228bd59b461e210a69bf30d4781d4a9caedd5512faf03184aa447afb41eba96800cc797f68f76c1⟩,
 ⟨79,42,0x171704848273379aa49a40a5ab4f0b8e78b3ad5e787ee5e9fbc8deaca0f43c09062c26a24051eeecfabd8ac0a6889b857b353284e8cf7776f0471b05f1e2595d2ee5203219006e9340bd77f20cc6098c50644b5e2f7fb328bbdea8a9af8c2c17aba92dc7461de915730b18912fa24d7779ffb75b4a72b0a0931ccc4b95559ca261da5f113efa0e6ed3e00f22138c8604e608b0f9ebe00af7ca47b7816eaff2095f808fb97ed232252fd1741f8a2192d06ba076ce6ae550c39d72968a99857775b77cb19e6338f3826ea7b612d896ef5280fefb6c8f9fcd2f73c18598e25da5947c1910521b12446f879b67be653421b590acf1f4718356f715a404f2ce4890c0ed639bbf91513533809b9a559b0b7e3077028147800b7bb97a371a1ecadd6e23ee301dd3dbfdcf826cd2616c297d835e372f25d5b71f6c47c8277388dc71214cee19716bec5ce5e3fc9b6d624298003f7ee8697f3d48de9b244325416f4c86103f0a1c3b31c1c5d5843d2b717da970e98e1040a7affae3692d8e44474c6e81923f77ce016b6efbde1d941a0df87e489d9875bedea668bc42f732a715ce0b27968fe58e223f95fd109221338d06e34874e80b21825c8223a193a68da21bfe7ac03ae000821a62a0b2832848b9952ec225b7317257e7b31ec80d2a99ed49ca538d14ad5db4744ae88ded66c0a81688623ecd6b7d833f2e22ce533cf0b31fac63f3eb0b608a33489f1148f637c8c707175610f4adc5f6adf27338ffb230bec992edfa72495af59350781cef2a23f9adc963b8682861e5331d1b8ea9014b125b2a0683a6954a8864eef2fed3d867d2886e022399721c5af3be92093ed6393e512b0515a5a9f5e8019d9c3e0dd14b3be513482e483f4d366cbd600e571adf7ed5790f144dcadd6b3792196045e1783e6a570d7298113ace7ad85b04534435f86de75e85a603076490407f5c3185fc8d994893794cf9e31ebced2af280aef42ba2a775690c2e64939342139c11ac1818000fc7d6a843f44b939016177787c88676c5b404adcb3b7b64593232b1ca9a080f061024a7a97992c69e8e153665d4530a7f2fa229a5a5af37272f9997319dd⟩,
 ⟨83,13,0x110c42d4204bb99fbfc601f10b025fc95af999d8c49ee4bbe80cf99417658497716f6d3544449e84a4719e3239f8bb8b28dea4ebfb82961c907d1ee9ddc8f4d0e51dcae797bba5f7631aa432e6261a8cdab84c538aff92cbcbacfb4b073c90921913de4c5525d452a2e99860a9aaa6d6bd44753518a0cce7ac643ac0d43d68e41c1b83013e79203d0fde07ca96927b826cdf8469384a3ab6c9a309a8e903d0d2224fb5b250c804411d1a92a6980c187795d38bd70ae9579bbcf29f6d539c2812f7699cec4103bbdc0edd9601e4f1ebd2b8ef894333e31a31bc6d83408f13f69eacfdb398b44b635d5b32a66eecde01112b04db6cb33133c0c81303c195e990b27ebffcb8ed5ceaafd6bd52b681c6220284094747c7694fe2261bd1ea9f33095c5f9cdb9a67a43f2d9c9c2493ab471761446569b4456899aec6f6e20cb332ad5da19aaeb8410a0746f7d5b7408b7068f8f9e74a79cf22cccc1bf2b34727476658133d71c481c08695ade14de703b76580793c7af49ddffc6b086974ee7b11289ffaba605ef70a23c9320ac95d6ba56ecd565b284b3049d36c01fada821832ac51b738b002234d8c667b4c0c2c3991fb2b6a76d80ad7e087119767ae2e84d04e82dec4314c4c3748e83bc521b2836e36445e52646a09ba582224a9adb32e84bb943b6940f827b9fc3117f2715e9065a21e808552f523e952e49c5f75462931817a2cb55e9f01bc0ebc3414bdcf5f24f6cb87d731c624c27d0c78c62043f4116c436de5917d660cc4a2165704c567e502846cf0ea655b4308f6f649d151f301d81a3de961567cc369af25c3ee1b6c31ec71e0b246713076183bace8548d884276db73e2afd3216227355f40ab3948ef1aad3eda6693f6e789a2d1a3c45bb719b7d91675ceb45a70c23b0da277c0fbc90157f4afb7b9f638832bdb5bf266799265598e3aff0a5d7160ada2aa02b067a26a36ffc8697bd91657547e41b80da14a939d3247b47d3f386d67c025a97685130c5a01acb1cbc936f2dce77c437a2bd0b9433f11f5d94315e023ea078c281c22c4453ff7c699c583ab18f59a9e0b3becfb521949e67814101faf1a3637990df95632e7dd59d7f8f3faa3e85f30e937d39847ce19cc4cd3d8d1211689a042b374c09460f2788e76af6423524a6c2458050d752c8996efe23c34e82701d35430e76361591f82fc7ff9b0b1a2a2aa63d55⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p5i0 : (stored1p5.take 14).all (genuine 32 5)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p5i1 : ((stored1p5.drop 14).take 3).all (genuine 32 5)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p5i2 : ((stored1p5.drop 17).take 2).all (genuine 32 5)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p5i3 : (stored1p5.drop 19).all (genuine 32 5)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p5 : Valid 32 5 stored1p5 :=
  convert ((combine (n:=14) portion1p5i0 (combine (n:=3) portion1p5i1 (combine (n:=2) portion1p5i2 portion1p5i3))))

def hit1p5 : Ark.Hits := [
  (-824554,-41,5)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn652 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-652) 143=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn509 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-509) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn470 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-470) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn431 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-431) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn391 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-391) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn353 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-353) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn313 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-313) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn274 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-274) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn255 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-255) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn235 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-235) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn215 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-215) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn195 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-195) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn177 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-177) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn157 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-157) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn138 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-138) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn119 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-119) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn99 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-99) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn81 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-81) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn61 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-61) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn42 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-42) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn23 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-23) 20=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atn3 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) (-3) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atp35 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) 35 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atp74 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) 74 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atp113 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) 113 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atp153 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) 153 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atp191 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) 191 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atp231 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) 231 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p5atp651 : Ark.batch (row 15630000 1 5 hit1p5 stored1p5) 651 2=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p5j0 (X : Verdict) (v : ∀ y ∈ hit1p5, X y.1 y.2.1 y.2.2) : Pane 15630000 1 5 (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=514) (r₀:=(-138)) (m:=791) (j:=1305)
      (stitch (l:=(-652)) (n:=378) (r₀:=(-274)) (m:=136) (j:=514)
      (stitch (l:=(-652)) (n:=221) (r₀:=(-431)) (m:=157) (j:=378)
      (stitch (l:=(-652)) (n:=143) (r₀:=(-509)) (m:=78) (j:=221)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=143) (b:=(-652)) (by decide) tested1p5 survey1p5atn652 v)
      (stitch (l:=(-509)) (n:=39) (r₀:=(-470)) (m:=39) (j:=78)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=39) (b:=(-509)) (by decide) tested1p5 survey1p5atn509 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=39) (b:=(-470)) (by decide) tested1p5 survey1p5atn470 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-431)) (n:=78) (r₀:=(-353)) (m:=79) (j:=157)
      (stitch (l:=(-431)) (n:=40) (r₀:=(-391)) (m:=38) (j:=78)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=40) (b:=(-431)) (by decide) tested1p5 survey1p5atn431 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=38) (b:=(-391)) (by decide) tested1p5 survey1p5atn391 v) (by decide) (by decide))
      (stitch (l:=(-353)) (n:=40) (r₀:=(-313)) (m:=39) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=40) (b:=(-353)) (by decide) tested1p5 survey1p5atn353 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=39) (b:=(-313)) (by decide) tested1p5 survey1p5atn313 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-274)) (n:=59) (r₀:=(-215)) (m:=77) (j:=136)
      (stitch (l:=(-274)) (n:=19) (r₀:=(-255)) (m:=40) (j:=59)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=19) (b:=(-274)) (by decide) tested1p5 survey1p5atn274 v)
      (stitch (l:=(-255)) (n:=20) (r₀:=(-235)) (m:=20) (j:=40)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=20) (b:=(-255)) (by decide) tested1p5 survey1p5atn255 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=20) (b:=(-235)) (by decide) tested1p5 survey1p5atn235 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-215)) (n:=38) (r₀:=(-177)) (m:=39) (j:=77)
      (stitch (l:=(-215)) (n:=20) (r₀:=(-195)) (m:=18) (j:=38)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=20) (b:=(-215)) (by decide) tested1p5 survey1p5atn215 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=18) (b:=(-195)) (by decide) tested1p5 survey1p5atn195 v) (by decide) (by decide))
      (stitch (l:=(-177)) (n:=20) (r₀:=(-157)) (m:=19) (j:=39)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=20) (b:=(-177)) (by decide) tested1p5 survey1p5atn177 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=19) (b:=(-157)) (by decide) tested1p5 survey1p5atn157 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-138)) (n:=135) (r₀:=(-3)) (m:=656) (j:=791)
      (stitch (l:=(-138)) (n:=57) (r₀:=(-81)) (m:=78) (j:=135)
      (stitch (l:=(-138)) (n:=19) (r₀:=(-119)) (m:=38) (j:=57)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=19) (b:=(-138)) (by decide) tested1p5 survey1p5atn138 v)
      (stitch (l:=(-119)) (n:=20) (r₀:=(-99)) (m:=18) (j:=38)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=20) (b:=(-119)) (by decide) tested1p5 survey1p5atn119 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=18) (b:=(-99)) (by decide) tested1p5 survey1p5atn99 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-81)) (n:=39) (r₀:=(-42)) (m:=39) (j:=78)
      (stitch (l:=(-81)) (n:=20) (r₀:=(-61)) (m:=19) (j:=39)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=20) (b:=(-81)) (by decide) tested1p5 survey1p5atn81 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=19) (b:=(-61)) (by decide) tested1p5 survey1p5atn61 v) (by decide) (by decide))
      (stitch (l:=(-42)) (n:=19) (r₀:=(-23)) (m:=20) (j:=39)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=19) (b:=(-42)) (by decide) tested1p5 survey1p5atn42 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=20) (b:=(-23)) (by decide) tested1p5 survey1p5atn23 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-3)) (n:=156) (r₀:=153) (m:=500) (j:=656)
      (stitch (l:=(-3)) (n:=77) (r₀:=74) (m:=79) (j:=156)
      (stitch (l:=(-3)) (n:=38) (r₀:=35) (m:=39) (j:=77)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=38) (b:=(-3)) (by decide) tested1p5 survey1p5atn3 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=39) (b:=35) (by decide) tested1p5 survey1p5atp35 v) (by decide) (by decide))
      (stitch (l:=74) (n:=39) (r₀:=113) (m:=40) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=39) (b:=74) (by decide) tested1p5 survey1p5atp74 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=40) (b:=113) (by decide) tested1p5 survey1p5atp113 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=153) (n:=78) (r₀:=231) (m:=422) (j:=500)
      (stitch (l:=153) (n:=38) (r₀:=191) (m:=40) (j:=78)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=38) (b:=153) (by decide) tested1p5 survey1p5atp153 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=40) (b:=191) (by decide) tested1p5 survey1p5atp191 v) (by decide) (by decide))
      (stitch (l:=231) (n:=420) (r₀:=651) (m:=2) (j:=422)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=420) (b:=231) (by decide) tested1p5 survey1p5atp231 v)
      (apply_pane (h:=15630000) (g:=1) (k:=5) (n:=2) (b:=651) (by decide) tested1p5 survey1p5atp651 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p5 (X : Verdict) (v : ∀ y ∈ hit1p5, X y.1 y.2.1 y.2.2) : Strip 15630000 1 5 1 X :=
  of_pane (span1p5j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p5
