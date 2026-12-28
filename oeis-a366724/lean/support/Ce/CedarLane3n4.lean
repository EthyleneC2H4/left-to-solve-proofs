import CedarSieve
namespace A366724.Cedar

def stored3n4 : List Ark.Mod := [
 ⟨5,1,0x1bcf739⟩,
 ⟨7,3,0xa18914ff2ce7⟩,
 ⟨11,7,0x13ff00494acd66a7c65c502d2b77f5⟩,
 ⟨13,8,0x1c9f3623ad01b6d7fe3de54d71744999de3ed51bd7e⟩,
 ⟨17,14,0x1e0f7feb6f3a5bdcfae7493f96d5fe2e5775438e42303d7b31f097baa3fd1bf7e5b62e7df⟩,
 ⟨19,1,0xf369615e6cfbecba6295ed4b51839a9c338b58787e7c9a6834724d9c47f77ed1299d97f6b0e3b99f8dc57f2f02⟩,
 ⟨23,6,0x17a102ac59080d1fef538d082378c5b20948bb56f5da7ee2e2e098e3afd7c2996485672eda213e9c3f5613811c99fb9b96cd9c9d7b7c8c1f4fa08b6542db602598f52⟩,
 ⟨29,13,0x14aa8db1c40debc4fef177b1a5c09ddfded0e8d1b70448f508e238a31907025e0bd43d1ff4c360ee453c7c75c6665270b9e9fbeed7232e72f0b5067d75a30ee140d57de5f80dc931e6b57501f37dfa170e598bf38ff6b216d6e3bae74ed5bac5e73d007d7c0670dffb6⟩,
 ⟨31,21,0x16016c6f8115d9dbe352780701d5d61590321698a4793148e1c8503c6d3b93f224373241585d177bdfa238257a0cb8ac311de9bc38b1de7eb785684af4197afe6b71d6be54c5776a0d0b740e475a8969a0c533ddccd165024c6501fbfe41b5383fc883e2a2faf8e70ca92a1910f8fcccb06c664662974005e⟩,
 ⟨37,32,0x1bc67a7bf5daa7427dfbdf93cd31e3afa0a4a2a1447dfb2d1016563a38f9ad6f7dcafcd1fbf5343bdc2c7e68fdf72b5bdf71f3474d10165650a23efd9be82928c779a63bdf93dfed53a12ef19e9efd6f2d58f97cdb427be9597343bdc27c8feee00c4f45cf908133663cac87c16c786b85bb43a9873d716c7b1d79487de1f763af28f873d716cc2dda1d4a85b1e190f87958133670e27a2e7cf23fbb800e877b85973be966da12bdbcb563e⟩,
 ⟨41,3,0x37f5fafec2d2f029ff936c845d2e1c48b2ee1e88a1002e9b5fef5d56da4e9fb446bec76d263ea57c65f8ad7a45283b801429cd99534efd0402d39d3d6c5d54b4ffb166c34f00c8e7ae191c1a5257c64931f57f9e291eb64931f52be343799aad75acadfaa317e19d73decfff2b721aaf4ee776e2eb6e43677feca7b4bee90e8e7c0a81f601b0bfffd7168178dfbc469b7a26e438f72b35a2c18c9ff2347ff74c3db4270916d6f94f29a006e7d75ad751b7ffb60fcc16bd9fd3697814ffc584a602df3df7c3bbd2527d8e6be0cd292f770fbe⟩,
 ⟨43,13,0x61012955fcd58558f5d55029c61b78ba2156a63c075b96be1fb5e1a58c5cad1a86b7f832f5fe1cd4abdd1e7043cf4b1779e0a7c0a2634e4b50608a3cc63d98b43fcb0b0eecdd49356f86d125ec275db18c6acccc6f11539a35e5fb921865a88d971c491bf245e8941520755524e4e665b16db26ab54125f38f08207848f5e8ca326f244169282747b511a1a8cff64034dd7b722e5327ed11907054de2a2b5ef960154f2ab81f2061095b488c374c10fcae39fb61ba90e220052d8af26324851eaa9b3d86a1880f0f7afe13be79b4a07d53b6fe8c57fd4d6ac0a240b192cdeec3a67684f318f662⟩,
 ⟨47,24,0xb6e9f65e9780826fa7fda36b41d00fd9eb1f6221e47ee6ea581c77d6fd97ef2cd8a1cc0520f1e22e133813f6314aad840a1bd7ef3289d907677182d818c5eb34ce1297ddfa9402857f8d0190ba66f5263c832851cc57882d19dd00515a9030592785f0369703c31f9ffd0e8a04be2f23788d246f6ed591ffa4448c71d25e6025d200bb799114bd0319abdcc5978e7c827a38d99ceadf57a14b018b8b0d14cd07548eabff5b6036bd0424a223e58035e68314de9356e191e6d1fb62407287ab41049ae595b9c53f4a3cb403f0590e4ea7be10d4756a7174ed253d2a3b9e84db4a20e77a62bb8ef32ff5d348386d1fe32bef9d7f01c26bc7442c0894786b696b7efc78b4c94a02d1e56ddf8af7e2c9971dc8fe39a7⟩,
 ⟨53,37,0x12f6cb788b927957ec1ffeceb16477dd8b166e1b2e837697830db103e74376833f786eda8d553df3dbbc381abf427eaa3a9c2619f97c22c5a9b230c79f46299da51902b201a176267206cd02fa56b55ae94d59fff59392638ef025192554a4f63a276439fed9eb61791b4afcef1deb50a452ad4c865dcc1b3825c3ea05585f893c67bfeaf0b44628436e593bf17eede7f28648fe41e8977c56e07ffe193b0c7ead5176c5a727ccb8ed179f5afb7e4c7da1ba40b47f2cefa247e41e3030fe0aa3d226c4a887a1c0854b002b5bfe6a2681d8368351cf403df82eb0d6beccb3da417349ad3c257f92ed8f9d9728b3bf9fd292781eae16d95489f5f22552480c3834c334e721ba25bcd77423bf9b0cb7fa24553f30e1eeebfd9e4b8eafd3a5cfe1fa42c75a4b03303aed396eb058aa7e32bf2fb183e0c8a7968f0e17dbcfd0313721850daaa1b5521fda2f23013f943215359f685a4553142e1ef084045b9dfb96b⟩,
 ⟨59,8,0x1e401331aa279e413c9b2c116f0f25d4b2f5e25827a858688d86891df8c6b2900c36046ff1b7914512e7edaf529922538d6b8e1fd0f5a0de75691227c1846d4dba93bf6cdf4d499b8ecc1f6be0dbbddd62d065c41a742f92468e421d1c0f561c9d85a06c295aa84cc2ab9f8e2c842071af73d75c60f0a5fad4ad4a45f1e3701eb12793ce8c603ef3755fe5a969b1f53aa5444f67d131b207a42ae81c594dacbcdb9890afefa0e5363fa88331699093141eef9e4fd3e9135872557d795ab8bacc66c7d4ea95113d9b887f55c75f69c06b6bcf6d30f3b7f5731766d307771b165ee3c4f0954f974fb12eeca86f9eac78997d77b0489a5701ebbd80a7c7fef52a0e3345d3246dca372bcfdd9ee1cd0ad8e8cbb1bc70d3c65c269611b516ea6ef3e01b2ba50501cd62b6cc07f325bbe191bcff6b3ce053bf05b9feaef2cbf99b4a068da39b1995df89aafdfce98c61d32b3e4bfe8d1cdd46b3dec1c8afa0e09b9c4d7f615bc03afc43eca32f4d69d83d8dfa0d9a94e097e866288993471ea004f0a7d55807c66dd5c2d8b94f7488fcfef7a7a7f5ba4688be0baed912904c03ebccc4e87615d0e58a2eaaf871a40711b516ea4ef3e0c⟩,
 ⟨61,7,0xd82f8fae6b3c4d21c67a64536718a987417fae7814cf89ffc61f10771679e4966fca2518fad8fbc43803ea165217f99a42e79a1b15f85ebc2f608b274835470ad9b457da1195f47e91ee81f12c4454fa408e3678f6738c7a0c7e5e8cf2d19e743defb3e9fc7763876c2253e2ef29e2a08e781d72a8ca813d06cc1bab3b850221bb5a53d9e2ffd7a33ac2c1c069513fe2d7fecd51fa7ca2f61444f7b86ea032a89e33a3ee7405a15f9d4eacf50d8dbaf1bb53b09a7baf9f8573dd353002f521f1817c248b0a11866c1b55d45a23a7000153723632ecfe52490afdde34be6d5ef9ccab24f7e0bda3db2c5d4ea3a1ed573f968b1bec65409d2e49486255e9ecf153769a65643a9c131ff47cf8f3c26d875c1fa0aa559cde70eff8b66dfd5984b99eb9800c8c34bd31ce78fd12925398346abfca780387feacb0c29620eff85d63a3418a7d2a9db759be6f93bb2043aa01ee824f90449a2e2aa1bf966f1cd99407a2f211fb83020b3c5047e93f9e01e253ae05e2a9835a992521f3bc1325f042acd80bf8d5b8ed96d878f1587f87cd19e743defb367939eaabe53d5ea4ee2f7d242766ffe411580a76bc9ea91fc09dfd854ecd4e14b10c782b2562227263a9b110d64c400708f7d094d0af882908c1ed81a4a3⟩,
 ⟨67,37,0x1b37ef4b490261ff5fff124f5d54e0a35d5f32d82d005fa61d94f8aa30de6ef32c21e55ac44895d44711197e97fa4c38836bb5acf7bd5b9d45bc1ec2f85d724c59e54c9474bd1affcc7a91ea5cb2d6e0779e075f0b0321e4f4d472d097ccacd7d9519d3cdb668249c44f4be24f387225981fee6bce3fe90dd099f791e404fb9cc15d1ae173f3d8a19bee3db72b191d7ddf272d45e47ee9bfa09136ea3918818809ddf63d9c0bed5ae89faf194dace150f00eb7ea809f8b139bd19d84958712214173969160d57d6db8f43a86f0f4957dfd48521a91b27bd501c2a6aadd202ae5c46ed50f1ee24330bccf6ebfe890d19e7973fec4fd78ca6d670a06ef405b4e30256c73cfd4e630a47694371d64429a7104b7b3dbcd32aa3a60231d8e2d4c360aee0d8bca22b73f48a30f364c1f2335f772617fa367da5731e1a6d76c654dbf528c2f3a9a441581083a5df233c21f36c988b303b6b84b63efd4b725a8174c7b45c0b7ac5653d2c1f4386f06ec7ef9781ff794ca575d76f89c334a8a07f45a8c2a556194dace140dd13f7ef660160649b1dca83883d37da1c843a0ae472a6f3810a0eb92680b69c604ad8e79fe350fcdf477a77506afdbd2a6fd9ce5a54bd86e7f831f15ad56814099e58d49cf6634e1df5170540c548f7fa72088c880a3e6e1132d877206298e4c75776ebf8b3e33f47f8637ae16feb813e85823b2ac89528ecd3ce29aee947bf7f0e63839c56f909cf2ad2a011976adfe7dc29d47b9d266d3368f62de8193e8dafc95d132c52246b82b7ce⟩,
 ⟨71,54,0xc5389994e4ba6bce8ed488fc7f6a918761aca23c42c30317e350f95854a80def18a9180b772684212953d5c4146306a36648d2c4eef3938916589e94583b3be4227a405d1e090e2544e70cc028c82ef140676225fd8325f7a3c8d7265aad6ece31e3f2017be11e9d094441bd4819db008d0498d4bc490438e550b3ac57c9e3e5b33b0a69670e27d4b58b346fd8150fef129aa2791909c764f1aefe123529600ff35db21865986e5d05b85a7e408c9b560c080d0b9a5b997d765a126929e67201b2c028bfecbc4016fb9a2cca97d0c0c31601f6b801c25ed935b9070c21fd6f7c1816e18a1abc19894c9bd54998164c577316f427cf20fa7ee3b8006ba88ca6c1a85212e29e567763a5d6059006b32e98825ff7f41cc65d276e4403bf5689c7deb532162eb48373cd304d5616ff7ecd095c13ea8b633628d7f88180a3f57849db33651265cf188cad12fad1bdf7953e26a7f278f96ccec29a59eb15e12128d330d8db63e8f309b5cbd47da4dae1d6b6eac2939655b16aa194fa493cb98a193b4afffa6b4ed489f6df0b14eccb5cec7a4b98278a54cd05e1a4362b6de1953807d769402224208fbd09bd3bd2c3028b1edbe89befafedb85d2d872043373eaf385576898cb3420cebaaf7939e08036ccfa3708287f51a308acb9ced431d5fe75f21c8719df6ede6f7c7a0abcd32bc7c142440bdbef1c06d8c5b142da51dbc0d2be3925a208ce32a6207145bda95a49d9c37b39afc82fd38aff7947bc81f5e1cb9ef28e9a297bc683e3642c7ea866887965a118ce2f9afbb333c30299b38061b57f75305e61ffea5fd9c1c7dd126e4ce146c891b741c32e4a20d3494caca8cd219239b7b12071180c37fb5ef72803a6c103f65acfd988d5f⟩,
 ⟨73,54,0x124f8f509daeca92d92c11395b0c73238023d41eedfb6c1d60c8495a5554da7b73d93fe71683ef2f7f6626edf80a049539e3bdd8179fc4ece72f653a1c7acf67614530f3d992ffeceafb8a5d9b0230b22c41c2c70b042ca2caf03bc02f53f32e3c3ae4039c5ef99b5425fac07ce74ef008af5921117380d4bb95fa2cf50d7d6feb9b720d2ab36f9637c76f8137c4fdb2896ebb5a845fe64bb26827c808917a435ccda3542a578839a1342039cd4fe39b760fb46d9f0338d4fd7725654937a56d25969374a982471086410de5c0bf91c32e79bfff158c7b9a6eb2532a16d0062c9db956b57d71cd0a4c9778583e6f1c976425d6147c208797ac79c531f922d59871d6d031487757d42376e13c1d393975a01872b5b52f6495352775df14d82d38004e123b52b47adca5e601caf9b039476a3835e9c309b20bc1b526ec469d63bca1344ec2bee699678e241a230b11a80de7f38e4bf9c7a090f0898525a755ee5c2ce49cfd2f28fe1f7cab46fc78171e1d7201ce0bd4fcc75b9978117b53cfc38b9ff00596fddaca8f1ecb70dc28d00ef9449c83cd0f0c729a760e467ce58de3df2a9b352603f0b9b8baa5978260ac991641def56ac3b6cb40909fb3c5ffc30979623b917617ef0df8ee7bf130bfb6df4881860876ea3fe4f84ff0d5ba3fab3de273440eded88e5ba6b75231986d0ee0d73ce1bf88693388314f56c552b2b26ecea2b9062d11f1384f183d69360084f19cd4b364e5afff17f6099c98d1ca307463ccaf00d1a36ca1d97dc9b1bc65450f76281b39f7a1bc9ac5f8ecc4715f3f0df250d28f76011516e897b67874c5445e7be29c07a47f50468860d7e49fa5b6e739e7cc9d45e616d33a49012aa8c877b7587d0e97474201d467722fb14cb07ed0751fddb208be6041de7bc581804abf24296197caf98ec6c7f133400⟩,
 ⟨79,14,0x543a5d972418a1cc47527b37b7be7cb286dd130a8bf6be8c8505bc40062ea225e8f7a46be6b5ec5460af8022d7c5c0158184d0d6cef549507c67f8570fea993d2073e23f5f2e1c9d102508e196e4d633ddd1f48ef34d3231fce2606f794dbfb407f32e86673f8b19adfc4508ae952c223dfdc920b2d0b227bdd7ce2166a322e4a280f97767478c4f88b6f8a9d8818a1f0f1b898a41226c640989b71af530e542de052fd552ca302e85e6365ae2c60becdde12c37080be57bb36c8c3e97242e0a78872d616e0a0762196d82363ce19dec5f288ac3d228a5442814b007c616179403a74525110e674434a5a86619734ed480b68db9844ef650da632ff477cb47bea34661afa8beddb087aa0e8a1fb6ed0c96f8ea3fb79c7d091d347662ee08089f8f9379ac5f20c963122754cde27bffed643ca844e10c68662e1c87dcfde1377c28c60a8cb85ae694b6d6fad70d1a0287a227b3ba84e2d95f50e84b4da30b64d2534e599f929281a23f0d46515fc9f0fa270b38c88539605454f24d5cde2f60d05e2924ba19e19dc6000b57dfeaed03dbc4a7dea00ede799ea5ad3dd198f77009115cb6b1ce4379188a6ac8851596785cad68935ac2e2690560f39b0460d9da809505006744df394e33f108c4ad340b3e552e9562507ada111e858eb389cf5dc7b9ed88261a082692ebc36035a464dd48297751ae35c7899dc0ea2712a537ebd9235e53a3e64e9da4f0098b5025bc48ae88eb85bae30526b97e318691defe19be92fd9f985efd345e44b90cc405ffe2e1733a2ef27e1ed179123364b98bff3131e0f9175a620d7ad9dea92a0f8cff0134308596ea782ae8823a5070bf2a67c49b9bdda5885e6910a71e7631c6aa6fc4ba6c9574221c133631136e9c09d3347bdf19c3b33aa367fd7dc3196f444b22b12ed4d6c6879bdc0908e88a674ee2e607b76b06e1efd332580dea2bc65b86041cd1ab8d64bb5b4c7a8051ff9c9c1dc32fbbec88e44c80767ec6063db6e67987ca348d278d567e47219cfd79c907c034e16e815a87a66ec943a8d16ff8d925770db4b9acf4290e739db84198af56235e8f17010f5177f60c7a05dfde4ced⟩,
 ⟨83,32,0x127dad1bec730a060c45020dc713d0c235d0a39428075b6b6be73d3ae22b22e8668ee97992766d7bbe61a26fabd166494d5b777c871837d042f89e6feb1395f153ec6081c8e4db528ada62c40c122577314099a6250b4172ae0624632336dedad7516d573610dd9e9d0647039c9e34e2483d34aac583606bb7b9441467825127a170d784bba9ccb40c55739d21c1ab8823a2d6f0dbea65900494f9ccba128f376988380a57ffcc7ef5c6fe963164c4617af1c370db8488d1cfc87111a3cf90107179703a1cf337d103c20cfce3c8ef4eecc6604fbe4e0079895103691a8b8ce6d5bb0cd608fac5b5b792262f54f2fa108a83f32e83624c6cbdc58cc57963f25921219de60217a57c3165c47db0cfec2f7cd7caf92682ce3b5699b00982c1296d76a8b1c581dd26fec474e475f99cd2ea600efee42f1cf0ce9c3c2271e7b1bfdd253dc430892aba274f74d61c67fe9bc4eec6b839c99bd619845e5eb9237d29171ddbb89fb687c038bde2eb1dcbe0f42e1c90012ac39bb86e219ab6cef8fc0e87d21a9e1ec6718dfd7204b90c2e31553c06e0687c7ccf1a49584c2c641afaf1a3f312442b6c1de7f4d3703706027cf2400f5a39075dc2ce76cf601a0834381faba2d374d988ee55486ec93677480638a4ce97f742328c2c24b34f839d3efae2733a21c32f0a2a4a4e8438b7a9a660a7b82bf2abea478871b8acfb7619bdfa78cd9e91cdfbfec70911ca8ca026775ccb44c970cbba3a9c27cfd41fa17890d852b94420ead06331624eb113eeacaa933a82c0de3e774539e0e372c7674afc10e232ecf5c5d09a0a964db881154a21a958ab8a9c29624d1be836a502fe084e1c08e69132c8c0fa44f061616d6492b259b99ab8ab0561c3af3581fd5dbbd9d53c895ef6b5009eda1f00e2f78bac6ddc4fc018133220a7c40aebffd81da759ff75b4a315230b2d0dde1323eb7cb5bd02e37c691d7e3dcd1b68c9e511b95b2fb5a048c04981756226dbdc28a5860d08f5c4b2903bc18485119eb4b3ddd0c6c0c70f97ecfbf033c9077165cf05685efe33ef5f88758bc17fd5190b8895af385ad821dc21f50d9737e8924ea275f12804129ac6149512d359dc5215f9557541b212b0b4fba65fa53f8ea50a9de8fa4323fd3cd301cfc7e1f44cc15aabe30a4cfc7e5bd928bc85aac58930973592a6bcc75bbe08a0064dcc37872b3f1670fd80b97b9⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n4i0 : (stored3n4.take 14).all (genuine 96 (-12))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n4i1 : ((stored3n4.drop 14).take 3).all (genuine 96 (-12))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n4i2 : ((stored3n4.drop 17).take 2).all (genuine 96 (-12))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n4i3 : (stored3n4.drop 19).all (genuine 96 (-12))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3n4 : Valid 96 (-12) stored3n4 :=
  convert ((combine (n:=14) portion3n4i0 (combine (n:=3) portion3n4i1 (combine (n:=2) portion3n4i2 portion3n4i3))))

def hit3n4 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn1355 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-1355) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn935 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-935) 242=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn693 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-693) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn633 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-633) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn577 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-577) 44=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn533 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-533) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn504 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-504) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn473 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-473) 28=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn445 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-445) 28=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn417 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-417) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn388 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-388) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn328 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-328) 59=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn269 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-269) 57=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn212 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-212) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn152 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-152) 59=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn93 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-93) 57=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atn36 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) (-36) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp24 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 24 59=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp83 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 83 57=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp140 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 140 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp200 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 200 59=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp259 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 259 57=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp316 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 316 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp376 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 376 59=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp435 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 435 57=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp492 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 492 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp552 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 552 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n4atp972 : Ark.batch (row 32511000 3 (-12) hit3n4 stored3n4) 972 384=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n4j0 (X : Verdict) (v : ∀ y ∈ hit3n4, X y.1 y.2.1 y.2.2) : Pane 32511000 3 (-4) (-1355) 2711 X :=
  (stitch (l:=(-1355)) (n:=1203) (r₀:=(-152)) (m:=1508) (j:=2711)
      (stitch (l:=(-1355)) (n:=882) (r₀:=(-473)) (m:=321) (j:=1203)
      (stitch (l:=(-1355)) (n:=722) (r₀:=(-633)) (m:=160) (j:=882)
      (stitch (l:=(-1355)) (n:=420) (r₀:=(-935)) (m:=302) (j:=722)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=420) (b:=(-1355)) (by decide) tested3n4 survey3n4atn1355 v)
      (stitch (l:=(-935)) (n:=242) (r₀:=(-693)) (m:=60) (j:=302)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=242) (b:=(-935)) (by decide) tested3n4 survey3n4atn935 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=60) (b:=(-693)) (by decide) tested3n4 survey3n4atn693 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-633)) (n:=100) (r₀:=(-533)) (m:=60) (j:=160)
      (stitch (l:=(-633)) (n:=56) (r₀:=(-577)) (m:=44) (j:=100)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=56) (b:=(-633)) (by decide) tested3n4 survey3n4atn633 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=44) (b:=(-577)) (by decide) tested3n4 survey3n4atn577 v) (by decide) (by decide))
      (stitch (l:=(-533)) (n:=29) (r₀:=(-504)) (m:=31) (j:=60)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=29) (b:=(-533)) (by decide) tested3n4 survey3n4atn533 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=31) (b:=(-504)) (by decide) tested3n4 survey3n4atn504 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-473)) (n:=85) (r₀:=(-388)) (m:=236) (j:=321)
      (stitch (l:=(-473)) (n:=28) (r₀:=(-445)) (m:=57) (j:=85)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=28) (b:=(-473)) (by decide) tested3n4 survey3n4atn473 v)
      (stitch (l:=(-445)) (n:=28) (r₀:=(-417)) (m:=29) (j:=57)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=28) (b:=(-445)) (by decide) tested3n4 survey3n4atn445 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=29) (b:=(-417)) (by decide) tested3n4 survey3n4atn417 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-388)) (n:=119) (r₀:=(-269)) (m:=117) (j:=236)
      (stitch (l:=(-388)) (n:=60) (r₀:=(-328)) (m:=59) (j:=119)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=60) (b:=(-388)) (by decide) tested3n4 survey3n4atn388 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=59) (b:=(-328)) (by decide) tested3n4 survey3n4atn328 v) (by decide) (by decide))
      (stitch (l:=(-269)) (n:=57) (r₀:=(-212)) (m:=60) (j:=117)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=57) (b:=(-269)) (by decide) tested3n4 survey3n4atn269 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=60) (b:=(-212)) (by decide) tested3n4 survey3n4atn212 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-152)) (n:=411) (r₀:=259) (m:=1097) (j:=1508)
      (stitch (l:=(-152)) (n:=176) (r₀:=24) (m:=235) (j:=411)
      (stitch (l:=(-152)) (n:=59) (r₀:=(-93)) (m:=117) (j:=176)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=59) (b:=(-152)) (by decide) tested3n4 survey3n4atn152 v)
      (stitch (l:=(-93)) (n:=57) (r₀:=(-36)) (m:=60) (j:=117)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=57) (b:=(-93)) (by decide) tested3n4 survey3n4atn93 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=60) (b:=(-36)) (by decide) tested3n4 survey3n4atn36 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=24) (n:=116) (r₀:=140) (m:=119) (j:=235)
      (stitch (l:=24) (n:=59) (r₀:=83) (m:=57) (j:=116)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=59) (b:=24) (by decide) tested3n4 survey3n4atp24 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=57) (b:=83) (by decide) tested3n4 survey3n4atp83 v) (by decide) (by decide))
      (stitch (l:=140) (n:=60) (r₀:=200) (m:=59) (j:=119)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=60) (b:=140) (by decide) tested3n4 survey3n4atp140 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=59) (b:=200) (by decide) tested3n4 survey3n4atp200 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=259) (n:=176) (r₀:=435) (m:=921) (j:=1097)
      (stitch (l:=259) (n:=57) (r₀:=316) (m:=119) (j:=176)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=57) (b:=259) (by decide) tested3n4 survey3n4atp259 v)
      (stitch (l:=316) (n:=60) (r₀:=376) (m:=59) (j:=119)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=60) (b:=316) (by decide) tested3n4 survey3n4atp316 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=59) (b:=376) (by decide) tested3n4 survey3n4atp376 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=435) (n:=117) (r₀:=552) (m:=804) (j:=921)
      (stitch (l:=435) (n:=57) (r₀:=492) (m:=60) (j:=117)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=57) (b:=435) (by decide) tested3n4 survey3n4atp435 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=60) (b:=492) (by decide) tested3n4 survey3n4atp492 v) (by decide) (by decide))
      (stitch (l:=552) (n:=420) (r₀:=972) (m:=384) (j:=804)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=420) (b:=552) (by decide) tested3n4 survey3n4atp552 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-4)) (n:=384) (b:=972) (by decide) tested3n4 survey3n4atp972 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n4 (X : Verdict) (v : ∀ y ∈ hit3n4, X y.1 y.2.1 y.2.2) : Strip 32511000 3 (-4) 1 X :=
  of_pane (span3n4j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset3n4
