import CedarSieve
namespace A366724.Cedar

def stored1p16 : List Ark.Mod := [
 ⟨5,3,0x16b5ede⟩,
 ⟨7,2,0x191a197d9adb⟩,
 ⟨11,10,0x13a63b9e47d6dc6bb1ff17d79bcdc90⟩,
 ⟨13,11,0x1017bf3fcccdb7757c163d5cf2bd68495ae2dc0f7f6⟩,
 ⟨17,8,0x1fb0d99c5aa94b4733e7f532666dda7aaf22ddad456c5f463f0b462f20cf7f1bcc5fcc998⟩,
 ⟨19,3,0x4697b8e616e5228e617cf50c793f554eb7fdd7f26f8367a989752b7aa740f6df50d6ef63e8c3b08a2fd65ab174⟩,
 ⟨23,18,0x17b64e9f800f6d964751727bf3a5bca3aca73caf449a453f53e27d2d4ff2b9dd8e31b9613a27372deff86f4d7d298c157fafce3c82b3920432e963c63eb53a8b6ad0b⟩,
 ⟨29,10,0xdc45a7a4e9b6710134988c83f01c4ced373f90a2e46c9e6663fd28ba3346c3e48f9e6ab1f6ccccd89fc1ba9cf0113f26aff1582d934a52f4c263da0bbfa9f9c2f2114386cc21fb2a1e21bfa7ba1ac2e988da516658afd8060d7411b9a11ac985f5b7cda779b10a09b9⟩,
 ⟨31,1,0x125cc8015fbc6c818306ad6140f8603538381999b95de9b583f272c137159dfa2a77071ce761bebb96c7f2d63dce599eedfc02479048e25eab282b6bc2663cb8043177c16706804d60df5650497a2740d2a085f8067267a1c03bad713819ea474262e59bbb1b8465711b18dc0de71c9eff733e4e618a9a3a0⟩,
 ⟨37,22,0x1338eab7a5efb95f9a3edba94ffac1399b3babb00443eeb95bca89384256f2a24df75ec0110cd9dd504e6dd4a7fd7a3f7dcafceb7a599c74f7f1a95e3b3d54fdf3f0baa687791163f0fc6d344ff37eb2253a3f30956ed28a788a149bf6b431b08a3f3d5f81d9a2bd5ef691ae0af8d77dee1654d0aedae0af8bded222bd7abf03b3f2d686361146fdf114293b4a2912ac894e8fcd7f34d13fcd87e34458fd5343bdc2d9eaa7ef9fe37bf8d4a⟩,
 ⟨41,9,0x12b6d57eb7220d65fce92e0bd41cdf6762f789a9be12d1712a39056a2e6fb3d4c742ff6f746124317325bb138f308e0d5959443a46ae7af147e0deec3d960d9007d3b1a5edf766cf3668a03ef8d8996ddb41d50737d9c35b5c25c48572f14523573f3f6d556df8e6fcf28ecdb2d19af3fd6dcd64c2f70162b49ed04162f91f59f1115d24ba8bb13741461302caac96c677f2d62ca9b094576592990e0cffe5c19f8c48f1a8f7a780c2a8e0444e5bb8553d89de3762abdfd8ef3af5ccf2ea1b35b1fad07cf2d447192d753645f7b4dd4521b49⟩,
 ⟨43,39,0x9e64c2855705840685eda074765ac6d4bbaefa92f1d6beadf8aa2dfcc27e7d6c35daa1ba22b36e80224f2e61f3b08c193d01872f7a4234e9226a5d2b3b6c8e7ac3c12b276235cbf01849a044b84fa3c5616079bd7c486a48526524bcef23079ec9e00af0c946f97392e32cecfe6a29bff21b77feb49d751fc504be402e2b87a0512083f231612635ad2f2f03324593fc0df4aa4a3c7842b05d2110b177e91d52b540eaa79544f0bea8d82fa23602a41fd24e0fe72ad8dd6948f215c74a96609d73c1b4ae5c88f426af041e874c5ebc48662fd87baa3762ee450c8871d2aee6bd0410d6648b27f8⟩,
 ⟨47,25,0xef43aca05afff0e6a7abb41f43cf5ce0fbbb253142c03d155e575203df795558b8f3d6d925ff5555c68b26ec852760d8bc0448dacfd737fb43caaaf31ddfd2af98a9e2924758eed0e44662c6b2feee0e49afd396cf11f398ffdc552730fb1a682ac924635ddb2dde090bdcd34cd85ca55d16b3c3357dcbeff0593aed7fa4e6f9993221105763ae6bf89f497557202f0b847e8608c917f21376f49b39c9eb6136187b794306968af16bca656c40831e3eadd891b1ea0b1ce83baf3af1234b558485bbf1e9479a3b73b13af3530a32658c0bcc7aeb6760976dd6bf5b322c84a2dfa40ec630d9166f7f9df2249a5cd5d0c09684bb8685dd72ffb37a382116279fb129d0b9de98aee5106364ea7be10d237de2810b98⟩,
 ⟨53,5,0x2bdddfb16d9ea6913c3f6c07147ef3de016af36d1bef2ef6464e1848f700c0cd5290c9917210592a6d59fa435259b367f95b2e8c69517130d2676ddbfffe230f8549751b327465cc23f2758dc04c2e8b6a3badd5ebf6914870233741b8c01908be36a4c51552e5487ba2d36226ecf24b99b4c09d0d54095be6496f1712dd7ace0e970735e8337517632546f9b7e35065d92de7e70f43aaf8329f01713442e79af9be18ed6784444d521b57c585450b78f57563b9ae5e24b739ed2ba72dd2b4d63dcafa2f401d3854aaa84d216b8d3bb8cd537378198f63f57258bb10a6037a5fa31e9ae5f624e1211030eb4427959241bc2dacf9d2dbf94f4e946282e72d05d2e8bb040695ff38bb0d4d7b6593faa64b9e9150c9bb511dd9b619a1269364333048415aa14ead0d1d358425bd228fccfc542f62fa7267656695584c6564a6688ed826b7549004ec490f6aa93189335560ea859ea6e1ce2dfbb531b10b5bba5c⟩,
 ⟨59,24,0x1a61e76f9adaf3d84dcda9adc062f4c664574a007d81dea7cf9dd39f3a68a71e03eaa8b0642eb32f6ce2061588da8b752779f061c521b33e64fcd4d26b83afefe1f20b0cf05e6b9cd30bb353c374132cd35254e57b9f23a460c1ffad15d99ecfe34445c8d9e8a6393fa0be9eba080738a9fd81794334d9fcae5ba18d53e341f6e41da8656c04fff421c725a2623e13de716d9f5f445f7a7a7f5ba469fd0986f7fbb4df8f5586343df0d83af51a31939c6ce940d1b4736332af4f03ec33c12a56b56e1176dfd9f4f2f5858a5defb11f1eb17dbff715c9908a9fc569b3d7f3efff8f714b092fd048dc953cbaa9dee56644ab39703cb5cdb7f4eb8ab30bb1ffbd4a838cd94aece54c31fb0202660ea13f7cf99dff8efb1a97439edc985bffc89bcf460cb8834e85f2477c4b69140447635f872ee55a591b2e8bc5fe6fb5bb2d1ead75292d2e03f8e9f7b5db1e74109824ba2cab34f8611b516ea4ef3e9d45c54ae286ab6cc9b1e298b765aef497ef3d3d4c9da3f1b3302c6b24f8f1eab0c687be1b0e36e8e9aee36788df664deadb2b1ef3cefc792d054a978ac9f95c2ca6a5157a8ea75f13704deb054561c61578308da8b772779⟩,
 ⟨61,21,0x124346804baf9b04d37b70b2a52bfaa5c37bb4cee985f9c0c2815b30e81b4dae8dde1eab0146612a8744ce9cb002de573ebfb9442123aa0eb26de4dcf74e4d02b7e80626cd56f0b7d8d169fceeaa5e19447dd7ce7fd7642b93d4e644021995ce1fb76e3e46dd2bbfbc9e8e288d77effd44ce2e2179f27c0e0e49282c1690daa518470b095ed95cd1246fd24b3ab25d067bbba3b8279c9065b99b72bef07bebd8238becbee41c4eab5412b5628c30e479e5e94cb2dd951e60d787b28d1e844773d546d1059c2c11bb9663c079394975e4da50434af62a7365df2bfa4693fe5ec9c391045ee977699dd30bf3dc34ef9f5adb0075fcd1021aca5accf2dc805be1947c75d3543360daaea2d11d3e3e80fdb3ea5780df5f261cfec54fdda23c9274aad164e6ff0c02051d6551e4f38bf2f175c809d9832a6953fb88c3755fcb45640011e9976466346a2c5d501dc0dc505a26df9227f8311bea688a25f364565edb85cd63359d1955d853261617dc51f39c849a1e3c7366a9e397cede27ad871b544df649ff0f4ab5073511a2ebc53e3400135169fd57670f93a081b7637ebc9fdd119bfa84728d8d52e020c4d7fe8c0a3abbdcee8062271d7e666aa8cbeb6eadcf7a9207a5e98e73c603230ce900303cc244b47⟩,
 ⟨67,44,0x12b6ec83f7e36556e848d24fc920e6d3eec46201d485f21f9959f92df193c2b939b953a320dad53944b6160c7effcceeba4d6f0ba65fc6365acf511c33d604d438a7a3a3377acb1ff695984b0e93037e60b2a301987d216a5ed0f99b34db100651c43eb86c3ee6d094dbfa6dbfb89209c272808dba19622143ae3c78151751865f491dd025bb08d1f90157ed700f39b5c8c15a7715765fe410d33dd9ec31547944c6cbcf29dd677e67d6cf2e62a6facd756883730f79334fb8c50fccc2fe0cb8e3163e7044c478dd326b49da57e8b78cba04660827fca3767eafb298f5f9176050e6b0d12169c565e4f099ffa2e7ed22f2f712b38c120353fc0e03694dc1c9a5cf162f077aa6c3697999c40e32e3fad4ea19df3bfe2708ff9a5853709e69d054efd3c85bd0f134b3655cc9f559c04a012d6d28c8ef19884b82d2a2d64a99e791760d0e6b6531eb6a9237e39f9becdb74ad71c6d7e53d1fbc51d472f9df8a9e8f1b70b5def3d9b8da7929bc702c97748214068cb05eea83ca269e8f2cb3c006ce7ef92a4034454b57ffda3bd6891d5c03d3662e6b6731ebf22ec0a1c8a557ea37dea06067cb2ef30adbf15a3b98d3a7311cc71ec6b9bb676eb7f9909d7236bb9ba9fc405b6fe7e8b8771846d6f6dced292b7d55974b1e87aaa6111678b70c80deccca986bd9828b85b9b7f6ba2bd60124bfbc8d44c552767fc2a97691ed7161ec1537bf79c8f7941507ce7de85111ba13641d40eca272a2f18317dad48a91c792444ef5a2475700f4d9f89a01dec9e0ed092⟩,
 ⟨71,20,0xb3b0d12a82b3ed7f8b3bb502930b8ad92e84a1e52de62e09d228d2cd6b63dc0f72badbf734de9a18dbec0f97fabfa8b3a812b4add93f477be3933739329e5e7c70a27eaac02efa85842b6cd27e818b64a3fab13b8540e21085db184260bca7681641590be4d1f8e6810aec5fb6f0221af3bbd5ba230186ff6bdee500461a16c0d795ac47c37bed492ed86269eeb8ebf4babc19ada1f05d6ec1f84f76ee6fb0f6295f2406dd61b6880959f8fd30772fb9743f4255727f8d2501629776a5933c97423043e262ea08b2beef17276d7d50457709ae91f6f12c45666632e669ed3407ef4ed83709a9aad74d1d610c58fa70868d300d9dd47931d1b8570cf04ff3cb217b1ac5e2a5726f37ffdc2c65a3d011f38b5e331fc9acfce2309e0868005c6acc761ca358ec63c932bfb89b9485cce5fcb05d83dd26d3e0e213893901b29278d7b49d4602944043334b4338e5cd532db6756bb99afeec467e3b61003e8d187b2560d4cff0a27df8cac6343a55e6f5dbbf5494f0d94bd93832c3dd33d503960031ad090879a75701566685409a44dca528df616990e5ba83783fd8c8c99e5586da4c2977a6dec5b285b5071680277a2e7f6d36695b01dc75ce95f3c5dc06dd61b6880c52be48ee0d8227b75b155c98a44c58ad0e78eaa9a308e440084cecfb1373fb91cd9680886dfbf37be3a1c8719df6eda7d7fd294ebb2415cf0ac06e11bae74717ddd2355e363c5defdd5ad99596ccc5698fc65e7f24243fa592f945821e85ff5c86f10a183f5069176e97dad43aa56fd465d40545912ae36cdf1928d3c8ff68b53775d26a55708680022bf9c7d3a76dfe6d57d62ff199209ed2f79a41bd68a6d9a6a1d99030f0e900e7b08af1355b0f391388d488⟩,
 ⟨73,16,0x1a87f1aa4184af94ff051743bd886950761f7a184ffe7bc7b55f100f12bb59769c46d6c3308c9dffd585517c857996ff01f1c4058898840302276ce874c9a4950399e8f37efb8538df3ae87acf34272c55cb6968e1a2ecb23099d35952b8bc4d9a144052bb87b18517d604705228be550ad17728c8c126a9548bf335aea0a1daf2bdd70ac5fb8e62fc71cb2cf30b75cca4faad546b350516faff7c1fdc85bb3001f54362b396a526bf853dbe8bfc6ca602cafb659045689e1b76eba5dafa092cad5fe43b8a2448fdfb5a32d46dd09f1a52b7067d104dbbf8af3dc106b0d1663ac4ebc74c74531d7e4fe6c2c929d244cdde49bb53616e6573d3771888fc54d57d7d3280b23bed29e4d73f990dbc7c77f3d0faa5c25aa204e294e5e29ec9f89d9993c630a8ec946e0d9945503dbacb36c797aacc0866764c65d1b650ecbee4d8dd2fd31c2a795b67bacddc1825841138449f3fbf63e7e713c4f50339f05ddd928b5142b1ebd4db2b6ef7ab84aeacb0cef9571bd1759b7d77cbee4eeccb55573c10ea27f63bfb37da56a33bb105f5f90a6e7d749e793f13c21cbc3fab1aff118245a64062e829c0fb83ed20b03eb28c2176544c4b1ce450e8f4054a07c28eec0d30538c28132baaf4b8a6eefc7fa29db647064acc975a0cbab0d58911f6f34f3cc13743c17b088e0ee6de8829ef3586fdb325b99df85aa664f3cb57f0f4e10f23f2057b794f7ff69c00da1195bd8d6576440a97b61201de76c72103a80f61a46bfbcad537a992720549c28917e938bbaf5a0649d7f39847bb9947d34c042a6c3687d278ea5f848ce0686c96989223eebe44aef4a1a51eec022a2dd13559810ccec9b36c7978b472830d330358a14c374b93897d968cccb88ec1d3b26780829d92ce5f3720c836e502a60d2040727f0257d0ac79d110dc5ced7319e70⟩,
 ⟨79,42,0x17cc9de39107517296304998b844259becd02e347b6a332c6c9c019d65cd649d1a9714f89ae9eaf444b350316936ab020fb2ccf21a353c157e6d9e939b275e9e0d4e882c90ad88ef40549d62cd8f64e645e9c77e8bd81a48af0cdc37e4659022492e4c6069e638367dbc974299a2968932185fa229fd6282183b45bbfb3bedd09c89abd1228be658cec3e081253d4bcc9634f470a4bd516dd2e93d1a844b6b7ffde47b32ae448784c37979d7fe7247f6801f0064d703219e58d36a9b26156caf343582518671b489fb1beba170e2dec815010606dd2a63d7d10fda83f9f4cbdf563be1420200f65681c9f1c4c3fd30e06fe908259c2e8813a07c52ee8491385cae1dfbe4f4343284fc52544ce73ea315a54a766d320555a6b9fa46af487eb7f878030386c2825bfb2e39e25a95816adc02c3ae29bc620975d7df0511f043f708bfeec21ea3f3e9df8c5361116b3b454e8e9684013bbe7933fd22f0f1eaad881cc73a5b310273551d5b7bcca547adcae33af20ab5353b1ca3ac037ff5f24920cf262cef248ee5e8af7419eb38a63b18511c23093bec452e14c8a6214ce94d17b2024d1e4b5eeaf6174e379f36116212281851711596ff956a450372abd1dc1a2a12440ea62293942cd0603ea41af0472a0ec1424d16c8f00ddd141d05b154ffce9538b34e39bb84d935b81fbde51ecee5ba9778e4022d89033030de5529ce08a860cefa9b47215dcde445ee14f5c4a322c9129a3275744fbe839bb4f802ed2f8913593878d6003abaebf64d8719fbbe975dc78e87523468ad9d44521b265a1b544fa109444fd91a6c4fc3442cae496fb4e00b3dbc45a258f10dddccc7cceb84f14df1132b9a3b2522f29c1a45cb5d52db9beeccbcc9b4da9d082a8c1b01b42e4b933c1b35350fd5f2cc2b99293bd8df9071ff227d44ad23bf9dd1ec6945a57be7762b2556b070c98ccf11b3d1ddf62df27ba4e9a47479aaaadaf348b602e6bd73e9938a38c23686a13d81e4a61797e0352d0d773c40b79c07adae6889565db75143022363c264e18326e2d2409278397d958c9c546564e3ff5eaaab6bcd22d80ba3a3cd3df7ffc51fe50c01ab9⟩,
 ⟨83,13,0xcef9f0889b4006ea9febd92ef7a13bd863218b525b516c26fb45b5eb3e943420656ab239c2e84a79fa59c1b0272311a27dfa2550898676d0588bd447f5112e7d6bfe63c3f69c1e1d859cb82da73f16adade382da58566b9777ee437b1f1ea83cdc802d877e8ee11bc61c5ac8d94b787738fe5bbbcf33904a5a26b5bcd7f86419c766fbdaa8672d9800459f8c637c97901073d4ba5eb32ea79b87b0cd6400699cc720cec63c9fc0bf0cef8a67afa9f839fda852d579f24bd2b53bea187b9204735b4f5dd8a53bd90a91ebfcbb7935b68729810c39cd2d543583ec6aaa17b827c9b46e4be2c532e7267343f4f90874813f9a093981b67a3695b6fa9b57eba8692744df3cc65dca1db4a07c13dcfe1734899bf5cc456edf3f7e51e5111b551694b4892d33553b114b41b7c371dbe3b95521bfd5d169ba6cc1944674f9b16035ffed5f0ae57bf7dee7bb0d54c91a82c449d6227dd59552668bb2b2ab088ba6b706e2dd37fe444edef72c694c01fbe720d5c1575a926c76c1cf9c57fc965e5d67da51df0aed2b3fd0d8e8a15ab4c3105e44ca20ea6994f4b77e0d3c433be8fb5f9013fb9a0acf015540909562b2856917a1052865e5189248def7276ab340ab84572759502217d00d8066d43179451efd9ba69f3b7153fc7b595eaf17205828c6c74a601cd9752cd2286ccf381defc376594b8369c817743281b620fcc28de5708fd0a209e118fa82935496527d5ab51945dff28f225f150b9e1adc14990ddddd589d5ce46cd529ee45f7a63e46067ea1df6a819cc7d5c4df68ba66bf5224ba6152f4459cdea672cbdc4081c3eaebb55a09f267096bcb2c7ab1db47e5aab7558e897dc266705085631657917bab16ecf0e57fb3af4aca61e4f91a3120a6ee079a3871294424f35da646de45450ed0b591320f6fc8430d9bc8a88c522993c4cbb39520e651a7f965e008aad2e1b246878d73aaf290bc9af3abc6f352a2715be2f076ad59f9589ad222e86d18444edab73208d06edd9f927146d61fd36dc93cf77ee930e8112aa2e214f8e6bd90300d648ee152eba90bd9433eec1ece61e0b6e564b3018a533ff0abb7686d51164489f4efb312a7ae36c0095df1c84cabd6584ffc8535e75cc9d2913d28c05274492ad849834e0d399bc5a462290f9a408d1eba73e73379c56e339711bf20922641edf90861b379154fe556827319088476c1a⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p16i0 : (stored1p16.take 14).all (genuine 32 16)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p16i1 : ((stored1p16.drop 14).take 3).all (genuine 32 16)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p16i2 : ((stored1p16.drop 17).take 2).all (genuine 32 16)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p16i3 : (stored1p16.drop 19).all (genuine 32 16)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p16 : Valid 32 16 stored1p16 :=
  convert ((combine (n:=14) portion1p16i0 (combine (n:=3) portion1p16i1 (combine (n:=2) portion1p16i2 portion1p16i3))))

def hit1p16 : Ark.Hits := [
  (-1181607,-224,16)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn652 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-652) 208=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn444 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-444) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn431 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-431) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn418 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-418) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn405 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-405) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn392 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-392) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn380 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-380) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn367 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-367) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn354 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-354) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn341 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-341) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn328 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-328) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn316 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-316) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn303 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-303) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn290 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-290) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn277 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-277) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn264 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-264) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn252 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-252) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn239 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-239) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn226 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-226) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn213 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-213) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn200 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-200) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn188 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-188) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn175 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-175) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn162 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-162) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn149 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-149) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn136 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-136) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn124 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-124) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn111 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-111) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn98 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-98) 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atn85 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) (-85) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p16atp335 : Ark.batch (row 15630000 1 16 hit1p16 stored1p16) 335 318=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p16j0 (X : Verdict) (v : ∀ y ∈ hit1p16, X y.1 y.2.1 y.2.2) : Pane 15630000 1 16 (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=388) (r₀:=(-264)) (m:=917) (j:=1305)
      (stitch (l:=(-652)) (n:=285) (r₀:=(-367)) (m:=103) (j:=388)
      (stitch (l:=(-652)) (n:=234) (r₀:=(-418)) (m:=51) (j:=285)
      (stitch (l:=(-652)) (n:=208) (r₀:=(-444)) (m:=26) (j:=234)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=208) (b:=(-652)) (by decide) tested1p16 survey1p16atn652 v)
      (stitch (l:=(-444)) (n:=13) (r₀:=(-431)) (m:=13) (j:=26)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-444)) (by decide) tested1p16 survey1p16atn444 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-431)) (by decide) tested1p16 survey1p16atn431 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-418)) (n:=26) (r₀:=(-392)) (m:=25) (j:=51)
      (stitch (l:=(-418)) (n:=13) (r₀:=(-405)) (m:=13) (j:=26)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-418)) (by decide) tested1p16 survey1p16atn418 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-405)) (by decide) tested1p16 survey1p16atn405 v) (by decide) (by decide))
      (stitch (l:=(-392)) (n:=12) (r₀:=(-380)) (m:=13) (j:=25)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=12) (b:=(-392)) (by decide) tested1p16 survey1p16atn392 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-380)) (by decide) tested1p16 survey1p16atn380 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-367)) (n:=51) (r₀:=(-316)) (m:=52) (j:=103)
      (stitch (l:=(-367)) (n:=26) (r₀:=(-341)) (m:=25) (j:=51)
      (stitch (l:=(-367)) (n:=13) (r₀:=(-354)) (m:=13) (j:=26)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-367)) (by decide) tested1p16 survey1p16atn367 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-354)) (by decide) tested1p16 survey1p16atn354 v) (by decide) (by decide))
      (stitch (l:=(-341)) (n:=13) (r₀:=(-328)) (m:=12) (j:=25)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-341)) (by decide) tested1p16 survey1p16atn341 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=12) (b:=(-328)) (by decide) tested1p16 survey1p16atn328 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-316)) (n:=26) (r₀:=(-290)) (m:=26) (j:=52)
      (stitch (l:=(-316)) (n:=13) (r₀:=(-303)) (m:=13) (j:=26)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-316)) (by decide) tested1p16 survey1p16atn316 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-303)) (by decide) tested1p16 survey1p16atn303 v) (by decide) (by decide))
      (stitch (l:=(-290)) (n:=13) (r₀:=(-277)) (m:=13) (j:=26)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-290)) (by decide) tested1p16 survey1p16atn290 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-277)) (by decide) tested1p16 survey1p16atn277 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-264)) (n:=102) (r₀:=(-162)) (m:=815) (j:=917)
      (stitch (l:=(-264)) (n:=51) (r₀:=(-213)) (m:=51) (j:=102)
      (stitch (l:=(-264)) (n:=25) (r₀:=(-239)) (m:=26) (j:=51)
      (stitch (l:=(-264)) (n:=12) (r₀:=(-252)) (m:=13) (j:=25)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=12) (b:=(-264)) (by decide) tested1p16 survey1p16atn264 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-252)) (by decide) tested1p16 survey1p16atn252 v) (by decide) (by decide))
      (stitch (l:=(-239)) (n:=13) (r₀:=(-226)) (m:=13) (j:=26)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-239)) (by decide) tested1p16 survey1p16atn239 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-226)) (by decide) tested1p16 survey1p16atn226 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-213)) (n:=25) (r₀:=(-188)) (m:=26) (j:=51)
      (stitch (l:=(-213)) (n:=13) (r₀:=(-200)) (m:=12) (j:=25)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-213)) (by decide) tested1p16 survey1p16atn213 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=12) (b:=(-200)) (by decide) tested1p16 survey1p16atn200 v) (by decide) (by decide))
      (stitch (l:=(-188)) (n:=13) (r₀:=(-175)) (m:=13) (j:=26)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-188)) (by decide) tested1p16 survey1p16atn188 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-175)) (by decide) tested1p16 survey1p16atn175 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-162)) (n:=51) (r₀:=(-111)) (m:=764) (j:=815)
      (stitch (l:=(-162)) (n:=26) (r₀:=(-136)) (m:=25) (j:=51)
      (stitch (l:=(-162)) (n:=13) (r₀:=(-149)) (m:=13) (j:=26)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-162)) (by decide) tested1p16 survey1p16atn162 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-149)) (by decide) tested1p16 survey1p16atn149 v) (by decide) (by decide))
      (stitch (l:=(-136)) (n:=12) (r₀:=(-124)) (m:=13) (j:=25)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=12) (b:=(-136)) (by decide) tested1p16 survey1p16atn136 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-124)) (by decide) tested1p16 survey1p16atn124 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-111)) (n:=26) (r₀:=(-85)) (m:=738) (j:=764)
      (stitch (l:=(-111)) (n:=13) (r₀:=(-98)) (m:=13) (j:=26)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-111)) (by decide) tested1p16 survey1p16atn111 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=13) (b:=(-98)) (by decide) tested1p16 survey1p16atn98 v) (by decide) (by decide))
      (stitch (l:=(-85)) (n:=420) (r₀:=335) (m:=318) (j:=738)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=420) (b:=(-85)) (by decide) tested1p16 survey1p16atn85 v)
      (apply_pane (h:=15630000) (g:=1) (k:=16) (n:=318) (b:=335) (by decide) tested1p16 survey1p16atp335 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p16 (X : Verdict) (v : ∀ y ∈ hit1p16, X y.1 y.2.1 y.2.2) : Strip 15630000 1 16 1 X :=
  of_pane (span1p16j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p16
