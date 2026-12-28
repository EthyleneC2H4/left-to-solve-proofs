import BriarSieve
namespace A366724.Briar

def stored3n12 : List Ark.Mod := [
 ⟨5,1,0x17f3ba7⟩,
 ⟨7,3,0x167eaa726edc4⟩,
 ⟨11,7,0xd4a3e7975adc775edb3540ee5fde2d⟩,
 ⟨13,8,0x113178fff5953d1e1f754b53748db0884e07430f08d⟩,
 ⟨17,14,0x1a4b9f1f3acc4255665a64a2b41a3dcd0fa275609d5d343ee68fa28a3216ab396620b8f9f⟩,
 ⟨19,1,0x3bda3075ff8dd461a6dda514b58a4c82179db642a72155972c4f39c664b9abcd852e9cbd9fda9a48a4446ca9d0⟩,
 ⟨23,6,0xa5186cc982498167cb7555eec594c95770b1653737a64208f348796d6756fd95408b1a323bf9d83d6d35100de47464a30eaa238de39cf111d1d143e47381015d1a9e⟩,
 ⟨29,13,0x1ae4ad467c958e4b7b3d6b6d5d4ef7f5ce7f8b51ac4854701b8589ed3398e96af908cb49a7072cc5e7593dd53d126f3419d1bd0f5258e0e69c261a5d96b77845f3c6d85e309f2777c2db0ebddfec9db44aa934b189ad1cae8f7f2f18186cc8f36d82b79f8675beac78c⟩,
 ⟨31,21,0xab99e7ad8bf2d5f98adb988f73a1ac564e9bbe362da196ae81c8eb433c6383e6658f8c8165996b9bcf1bbdbbcc03e9ec0594a84773cafca94f7c69c457449c73ff78a964bee62077484730e8b0c480e17a88b0f3a44416cb57e3defd10858a099f174cb74dfb80c6e02ca49ecbf95a69c554274ab1e39faf⟩,
 ⟨37,32,0x213be33359966b2a171e72f96a19c923b14c7619b9a6451ea4a4c68186eb14f9e6d7b0bc1eb610744c498eecf02a10a1b51d265d0d6025bc45057b32ec99c8425ffbb8cf0bb356038d7e7640a61a5c4a62934bca5fb6d3f0b40c1e12b83f1e73e86b5b3bfb9864ebb7435654d0ef71f12c37c3c58aa840fa0bd08d35c737da532c3e5237aafd09273ea39cf8d065fbf15ab6eeba50787166551e24ecf024e34110cdad18be7fb88d31780d⟩,
 ⟨41,3,0x13b8d08cd6c3639e5d5aa6264092c985a8edd55be34ba018f5527b3619696c4fe1d0840874da2937e3a56cc99e18c6e2d8d69b560dce20b6bc56bc401a5cabd5c295dfb7691ae19915bba73146fb11c92f465903f45cb245ef80fcbfd708a7bd58a07d4af8c926b7bb0208c1653288db493269ac8e74c7d23cf75f673adfda71ee54f59dd9d5d574aef7502aeee994078a1a6481f3a04e1210bd32aec1e72c48b522072bf3c64e4ce554f0edda3294bb779606fc896d52e0961bc663ab080643057291fedf1088e55b8591e81fd6245a3d31d⟩,
 ⟨43,13,0x194e6f54fb837ac7ec07103a5644972c5b09bf7a6edfc53a5fd92d55a67d8a30db42f933b3648686cbe6a2e0538c36f17717ce1d0e8b14783686f02dd9a1124df56d32831568a983d05bb04e2ad15b4ca0427894b5e3a231c4954384dd9f69ce945ed2f4a3209fbf6850e0234abdd1fc39aaeb0511b5d67bc46e51a8bd15a4f67a5c2870b79d60c1886e7c30b89a5392bf155db7c59c7aad041189ea62c00aac1ea47aaa319242653d3ba90e8f9f52d8d35c23b8f5c1cd086ce046685946585b6a20ba5784a4459b45a2199400baa4c39b3f619805eb0154dde76359e87bfece9f0732e0922aa1c⟩,
 ⟨47,24,0x112e28e70f20522616f3e5fb4ee7be10d46c90598476d345126885c5f4ccd0bbaea12ee1966666659f86c20fc6b54b50b1cff31ab1078923b6df54d4dc9b93f70bfbbcffe6c0161e4e76fbd420ad656dff3eae3267f57cce4e83ae2a24df593534472a81060480fd33850e9da048a50383727b44dbab9e57f872db65d7d6710f4b0e7db28100e3894a7b90165a3f5ac94421691836015cc3af1526aa94a09894c9ac91ba6017207ad7175b57368b7f30b326431ea7dcc6805ab3304c77aed6c7e627a8730bf7966c0d3fb55ea9a1c1f862236fdecc58d3b439128243d69ed1068c9a88599e8619f3c7b79149cb8ee47f1ccc922524585d31d32e6e9fb1611f01e4952f864abcd0348552b4d8fceb0aeef1d0e3ec7⟩,
 ⟨53,37,0x4235beb481d9e40a0da2a3a99e34473b8bc21b31fb98e1112158894ae906348785285a6bcddebd67a3eac5d682eedd014151864beb8fe4d066f1f925c3994487e36d7fbf3ac920e26e10bed551bbef7892d42b774867efbbb58c29ba30f54690ab863f29a449826d0873759134e9f3e5736793ba35a30d4f5854ba3c569a2836fb0f4802e9d0fe849ef1ff40bbcd95047a6078900bdba49176642d704d8b06ab130068ae43bbe19aacde6b96d4988dbb12060028aa4141b4bf31dff15dae5135607ed5dcdb5bcb2347822aef36f863f07aa34854c192c94d3eeb3e1ea11fa771bdb9838af6b0357035bd1cdafd6f5f3df2566dfc822af7f550eee37cb60ee5c0777b39b2665c01469f1efd93208e306c184f45287b8ceb0e636a29cde8b19b087a3b9c421ec66bc23f5254037fdcae6f7c75f205653d001dfbf41a790538bec687ef7052e8dbed07160e7c82b917013fd5b1e77b786df318f212164ef5f1b7⟩,
 ⟨59,8,0x13664a791ae7b871393fff61f34ea3fc3cf9317b62bd38277503e27a4c7dba55f2027b63e5c448a0e6c48e66f37449d02df25fa3786ffd678e9bb1ac116f0f25a7936532777a4bf79e9eb9530c7ec0ca57642194ea264eecfcf41a655d747bfcca6dac67aaa31060ce7b6ebd0838ceec61863e4e3d259fb4d3aef8cae8107aac31a1ef86c7c89bcfdb930b7ffe0a9ea631f83275ebd5c3fda07fb8b44359b98446177763c502f95307c57e3b7273ebb7784a4ef3e0c236a2dfd7dca3f579e817eec78df27c60b27289aa636d9aae8b987e9a276adf0ce6b992ab83b062df6f65682f267bc12baee88a2b64db734b1bc70d3c65c0dba433a4456e71a3a25f7d0c9c453830cda8b752779e5cfdb5eade451464ef3e0c236a2dd6af208e004ce7a274fb12eeca86f938527af77f92cfeb6a86a1b54ed6d196644656d95df7da1e88fe4b0153baa029d68d9a0d516221d154f0b526953b5b47b54350dad4b00ba26107f2e2c8420985573f1cf54dfdce2f952e22f3d6ff27134ac96dbf03e166ffe76310a715e9f38abb5a91128353ef75ef709755f759d556b66acde21a95db187f6c9426e322dfdd4d7239a5fade1f3f3bf1bc8f8⟩,
 ⟨61,7,0x1429aba299895cbe353002f52c2b9eec07a581a9c49bb8d6a3aa0203f25f0089e67f8613c89a3de445154c05761dbad279a2fa1597456eca8f3797a532d1813c542875478641861414164e4ebed831c1a0da1cd623a28769742431889941a714afdf306decb2afea52a68759e1e9d4dd003b4ced638faaff939b689321ac7a2248729858cf4fdb49de28521b932e21de410ec975c50ea8888e57bc7493a89a9e27094417e7a6b94742c49167536f521be4bbf01a1be7dfce78c06461a5e98ec695388bcb48c631672a641a9e677558f92a52d60f63e7c9f1e4904a6509bd3403c17127f888d555dcd84c7ec33c86d82244edaa00eb89d656d00b4147fdece34f9ba5ed414275b4ba21a2dd7991c3814febafeb74cbc8d158b1989f0a5dc984b03dabdd3d638b323e64a520da86bdb5f39f00f279c5f978bae41f0e89020371fd3a3103d55d0e92c4383972a1457c02807faf2321688d4337494e1494dff9eb0491614231f1817e0ae2d1c85167656c70ff996c674e372d33a8f332ddbf616a8cd8cb3d8f16327abc6aeedc838d677b1d2b1182f8adbc87dcd745333476b5f724062ec7223b19792938f92353b256cb984aff74eae369f856b92e8d40a90b7920d30c472b84df3e2ff8c984af083340f6a05⟩,
 ⟨67,37,0x1e7e9ea66dcfebc218c22aaa9099614175fb238eeace7a47a2ee88e71a5c51016d8d946baa51f0af3d8d1dd95046c42464588193c9292dd8e6ec38704f07cdb52eefcb94d039a80353de344ef6034d271fe86d6857e6bba2aaff1d91376e69bbfc6b1849d41c7cc9e4ebc2eb204b933856c9f05e38d573d076dfe8f6e982f5e329b59c281ba2718650342cf8d5e1e22da6b39a522a37c8af24b60ffcb8d33c825df2e5bdfc556ee8c98ecfd43460f4b22d8c01f5e137caf77e75e69a2729b618be8b3ca55d60aafcd20ae9090067a4c8523e0b6d1c51c7715e046c08d9ae08d16a528450cfc6783c04f20faf3c5c7bd2e915a9c2f70b5ada5e1404293cf83adee695eb5cb9816489664c654583f4aca7ff003595a02f2bf82163e5bcb513eb97a17bae78f8f22c4dacb5bdf7a920aafb9031a99cb69200e41d737cadda19cd6ec6210a6124ae31a4542736d6c01b48365df6deb336340713951dc042ddc7339dd5e0f6b9915d9bd212b74c40edfd9174f7849359d7b8c6cbfc075da27893384f9ef20c0b33c930be83bd4a07df53c10c4ac3149eb6e38dd95ec36e4f8c71b22ef724e1cec7b05ee50b91127fe779fdd3c2f49a417d1ab2648c3381ced8a607eab170ccb92ec1486d64002727a2e8bf813034732c46b7921936a2d1be528e4d0c447a4d25a92d045cf94c182d37b4fa5fcd223ed97f95d6a8d31932d9e055f2a05f81bd37016949951ea404b186a90b9707d40be320372167da99be86b9d91819a27be1501c5a013c1fea81ad30995a6d25f⟩,
 ⟨71,54,0x1a8788c1fedf21c3d5d2691a1c4bfb35041c674d0e4df98e0102e43c5f788f29c5f7ac29e9a1cac385ec44f99b521f399a740fae512615e83e5eb21d26522c8374e76efca6cbf0e20fcf2c303ee863cf602c70ca17b8a80ecaf5d724ecf8da68cdd6fbda7d0228b689df3273fdd85d8c145e3755d9f80ce353864967e0700de703098529a274dccbd34e2883a70b59531435ed399fe5f6be6e6fcdc6bcb916ccb295e3accf29e7ec383e2905abfc7f43de3ec4fb5096eecda1bdf66add70c6148c11527de0a21bf9a1cc56c9c32fc723fa3127bbd12a2406152d19bedca98a6e5e307628169ce2592033518e25aea05656b3cf5d9b3933016e30904dd92a8390bd7b16a122164b7efad2ec6ac5beaeb86827b54d9516810f1085ca70a73651553c46cb4802dbe78f9127dd63a5cc74c698f98ef6f5546f16d3d24cb1ff94ad4729b8e84839069e2d92c186741be5b62dedbb7a308ac6a946a8b0444d13a8e7c9dec23470b06811e3ff9a0b5bf6b68de66fc31bf20c25682caf7e539a1405d0eb5ade298dd2dc50d24838d57fa415023e92cb07e43f5e3feb701f930c504d4ccb45386f6e2abf9a2c6b333a521833a207a9120bdf618bde077d763bf975e87667ac3b41c6289aaa84819a54678393fc08b2394b8b58ecba49bf2051585162e407778477ea6330d90be1cedb66058df7fcd4f328f022f67020e4dbfed9150a94007e218aff8cd59b30ec41f35352e5b5e3e99cea1bd6adb90ae3c06b77134e69d1ca9352d8c06874e1431903b1d6dc996ba1964350cc622b696a5472a13863cbb615d67a73977856090a8c750956d4f2658d11fcf1e180b0c6324eca19c04bf65736eaa3a5c264cbb1d61aab32138e0b38a0fa60fe8d931⟩,
 ⟨73,54,0x19f820fc5dfa5db628ecf46541b3c7f45412c9501bfad36b94472a1ae67af6c6eceb16be337cbb712d62585bf3f795aafb73c2bb356e45b6580199858bbfc1fa6d37df9a5cc147b247372f41515241a0976f70ce3512d9f5e7edfecb1314daa15764eb3febc9372920ce87f35996bf94e7c3a73df2a53d955172d983bfd8482fc2ea359615af694d10687ccdbf612101905831a10a070af6f855f50c66ba28dcc589e7a552c8a286d0afd78638752dee8ed99fad4aec1b672660abb1682d3962055cee7710be817d38a903ac6cf97daa2b70478919b68e728d08ada706ce43509a2864925ab6d30f54855e1fbacda1b993c8578235aab2e32cfdb3cdbf34c76ac18a60f319a6438ad815f9559afda59c33be6b57d2d1e4e0b67c6cb578704ffa6c755d0f23d44310a2cf5c3b5656750cbea4b979fdede19663326685f4fb9a04e5407f4522e1441307dc10b62a0cbc91634858c1cf57f26b25662b9f7f99cadeb45a19e119ab1d4eef9888aa4b14b41ec5ede9d5a31c3af21c88651d1bba3b2c04e95338d499c54dfc9f73447ae991f82756a65593270844d0797a107b52b257e6873ff43f38161ec233a03975604ee380dc2a3cf079e30f45dbd3beac14f5b6e5b1e6d4d7fbd15bc57a0770ee3275a0baa28d0282871d62f43169250cd11116bc6dcaf96055ceaa69ea2e9e152507d48a408052f3b6becec47cbb6e2d9c0ab60ad23dc00cadd7f74294177ef6ef75739f1a33bf202a8dfa9a3d1114a33726f438906060aa4c30ca63167fa0c7bf4114f4e0936397d7dad0398e7cb3aad89e886b291cf2d8becfbfb3ffdf791985c8b165ced50ffcdbf4117834cb2aecfeff37338a40f4f838da609e9cedb2dc8fc2487443a81cefce7c2790b8d135ff59165fde1acd6896b85ff0a2321516a25435b8b727ea8e11bd3de413aa6⟩,
 ⟨79,14,0x109594368d9f2547f1612f92a478472dfb3983bcb6d2ad5ab7af2305a57f968728e54f58edb50959fd475626d9f5fc12f669c31d2d1cf1285738afdbedfbd9c911ad01a0de75eebe2e12e926245f37d5c1ef05bad53e0752f4c7f93401851d7c30b46ea25eebbe3d3ceeae3773370c7fd2439d8f924754e38da3dfc8ec043ace3a19d25e22416563006fb8c9d9f97ec3155cf205a3f4a1340ff9eb7878ab55ba298f5f1f68eae48fb373e447e17fb9ea03343e50e54093f32f53d9b8b70ae55af60b37b6aeb2b62388f3a72704f661a32bac7be3ccdbbe9faa28aae790ad0c9d9e97ec37f00611657527b0fdf87a35151b2a7dd7f4ac6f7cf9ee527b0f8a517fedf8c392fe99acc13a8b6aced65f6ee1ed19e504fe8b763a1f368c4a03567e2bc569dfbdbf4539c25404631b3db243ac5f782107418b21ba3ebf89cd088e89d7a5bf1fbeedaf76f9a12f6ed1890245b528170e3c4fcb5d04c59afbbe04c0bf566e84a773c7ed3bd05986f0d3e87dcc25817a342b1a13d284a55fc09ded7f9c24cfa03da37e0e5cc8c66aee6ed8348aa071759548b48fde8f3daf30be0b5952c76e093fd3f5b45ad7df969f4eebf0f0fb94dd02ac2d9f4fac4184acc8c4426d1964be584cffad3912fae24e2df132a5d731a75d9680e263d93302f2e114ef9a6bee8f2fc2fb79d2e53fb1f5303b27dab19db4f8c89bdfffd45487586c975c57f7a514190fa65fa7c5d1883233699b9626173ea7219022ed5cfac0b55c1c7ef1405e3ac2e2fb3ceaa2f9a4074162f5d81d2f4184761cf0776258cbb67b23c4f00730270229ebd06e4540d0bc8839bc5de89ee0930a9e170f6f7e400cdc66b5132c17877745f7b7c99a2a0bb5f83463824f4b345466cf17f87a489bd805c2d58b0f758c4cef1e1198068057fb7ffeb9dc7f2bcf49db50d38c9b19a08ab85d9ece82e7902d4c9d9e97ec3155c482bff0dc0dd40f5be6adb066d7b2cdb356f945145be1eb0d0c067286037192ea7a64001447d4407b0de291545435fab5377c8da3ad2e735a6f541ad26adf55d3a28bfa2c60583f72c9e5ffeae65987bb635bfe2d156772a42f82d654a7ef479ed79⟩,
 ⟨83,32,0x1c7336a61d95f9b673c9be2809ce3390f0d4f68b7ebf184e1d93692f3af154acebf51f2cc3a3d520ab7a21bb1aa1ee5a23ac3c0875e70b5b043b84342e2254767972dc8122c45868ed647022aad6429c74cae5854b6595f785440100afb4e7850df659d095b6a1dd9488eb08b39e126e6821197e5ac55fdda46df9e96086dddd534909711e3b5bd340611f24af76dcc0f8987889e8fc2c679d1f721f801191bf01f7711daa5ed0e1a7f544c7dd87598f516adade390b39705b4e7e79405bd854abe031b3611523123325b9a963666aab886f83f5a48f588b39e0367ad92906ddda7a1fb47e63e337c42eed33ec3aa6d7419f9db488777f825d8c908e3cd7efbe26d28c422879721c7123e83fa4100f0a03d72ae83e503d338576866b637b71065999573095563c27066d1bb9f54215526bf534583061c9dde608adbe05ceea9be77638a1ab73208d06edd9f92ec503b7d173d8e53975b38e5344ff8a3aa0c7ddee7303ee49facf445fb1a756694f7f101ff437ead6f5430ed84b3b6c809a49876a4171bb8b1f350fd1d9506a6542f1b1b5946e6ef3e36bc406b48de7d12400b68a59583b5c10ffd3e9cc61954a72aff186c6f86bab477c2bb4acff4363a2872026d11f9713028ec68f2b6498aab553dc1d6ff40e992347e41b80da14a93865b59d48eac28017d1c61676ab4bac10aca2a6c1be36d335b74307ff91c9734ca42bf2aaea83642561143207481e8691127dad9f07ca420535303218b4d90813c01e5cdb57289c3194415a6f3b695d640c5244d8259029b7e286e3518c31a7f7776a1f0f02caf9d1a2522be4ca9ab1904a77a54bf09f33a3b7e6c55c0525160f8a1e268e25a37c99c43c901863fac51b89d9fb31bfbc7628e396a7a4dae7f1003f0ca869a3a9b0bf33b41f917dd800f3c4c1661d684fc9c9afe55f90e2bc70dc36e12234728bb722efb2b86761b2da937e27c9abbcf447ad57e7178dd74f34175d937bf9550e9587fccebadf88ea7f50dd76f029ea94fbd750e47db757ab962766ac3cbbfd6d67f32039f5761a62aba775e70f1891a6825acca023bd938d5c934034f6ec1d333bac1815a53e024ef9ecaded847058291d85e6e3fb709b8fcab34bf77cb419a6e2da88c842ed73ebd21847f079ebeadfcf656f6c2382c148e24ee358b3393fa092a7db7dc8c63c7401409cd4fb9b9c50ce855dbd38904494e7c⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n12i0 : (stored3n12.take 14).all (genuine 96 (-36))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n12i1 : ((stored3n12.drop 14).take 3).all (genuine 96 (-36))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n12i2 : ((stored3n12.drop 17).take 2).all (genuine 96 (-36))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n12i3 : (stored3n12.drop 19).all (genuine 96 (-36))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3n12 : Valid 96 (-36) stored3n12 :=
  convert ((combine (n:=14) portion3n12i0 (combine (n:=3) portion3n12i1 (combine (n:=2) portion3n12i2 portion3n12i3))))

def hit3n12 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn3155 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-3155) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn2735 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-2735) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn2315 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-2315) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn1895 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-1895) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn1475 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-1475) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn1055 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-1055) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn635 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-635) 159=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn476 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-476) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn462 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-462) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn448 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-448) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn434 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-434) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn420 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-420) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn406 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-406) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn392 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-392) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn378 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-378) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn364 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-364) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn350 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-350) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn336 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-336) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn322 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-322) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn308 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-308) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn294 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-294) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn280 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-280) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn266 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-266) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn252 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-252) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn238 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-238) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn224 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-224) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn210 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-210) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn196 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-196) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn182 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-182) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn168 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-168) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn154 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-154) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn140 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-140) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atn126 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) (-126) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atp294 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) 294 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atp714 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) 714 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atp1134 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) 1134 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atp1554 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) 1554 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atp1974 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) 1974 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atp2394 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) 2394 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n12atp2814 : Ark.batch (row 17350000 3 (-36) hit3n12 stored3n12) 2814 342=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n12j0 (X : Verdict) (v : ∀ y ∈ hit3n12, X y.1 y.2.1 y.2.2) : Pane 17350000 3 (-12) (-3155) 6311 X :=
  (stitch (l:=(-3155)) (n:=2861) (r₀:=(-294)) (m:=3450) (j:=6311)
      (stitch (l:=(-3155)) (n:=2721) (r₀:=(-434)) (m:=140) (j:=2861)
      (stitch (l:=(-3155)) (n:=2100) (r₀:=(-1055)) (m:=621) (j:=2721)
      (stitch (l:=(-3155)) (n:=840) (r₀:=(-2315)) (m:=1260) (j:=2100)
      (stitch (l:=(-3155)) (n:=420) (r₀:=(-2735)) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=(-3155)) (by decide) tested3n12 survey3n12atn3155 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=(-2735)) (by decide) tested3n12 survey3n12atn2735 v) (by decide) (by decide))
      (stitch (l:=(-2315)) (n:=420) (r₀:=(-1895)) (m:=840) (j:=1260)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=(-2315)) (by decide) tested3n12 survey3n12atn2315 v)
      (stitch (l:=(-1895)) (n:=420) (r₀:=(-1475)) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=(-1895)) (by decide) tested3n12 survey3n12atn1895 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=(-1475)) (by decide) tested3n12 survey3n12atn1475 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1055)) (n:=579) (r₀:=(-476)) (m:=42) (j:=621)
      (stitch (l:=(-1055)) (n:=420) (r₀:=(-635)) (m:=159) (j:=579)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=(-1055)) (by decide) tested3n12 survey3n12atn1055 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=159) (b:=(-635)) (by decide) tested3n12 survey3n12atn635 v) (by decide) (by decide))
      (stitch (l:=(-476)) (n:=14) (r₀:=(-462)) (m:=28) (j:=42)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-476)) (by decide) tested3n12 survey3n12atn476 v)
      (stitch (l:=(-462)) (n:=14) (r₀:=(-448)) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-462)) (by decide) tested3n12 survey3n12atn462 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-448)) (by decide) tested3n12 survey3n12atn448 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-434)) (n:=70) (r₀:=(-364)) (m:=70) (j:=140)
      (stitch (l:=(-434)) (n:=28) (r₀:=(-406)) (m:=42) (j:=70)
      (stitch (l:=(-434)) (n:=14) (r₀:=(-420)) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-434)) (by decide) tested3n12 survey3n12atn434 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-420)) (by decide) tested3n12 survey3n12atn420 v) (by decide) (by decide))
      (stitch (l:=(-406)) (n:=14) (r₀:=(-392)) (m:=28) (j:=42)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-406)) (by decide) tested3n12 survey3n12atn406 v)
      (stitch (l:=(-392)) (n:=14) (r₀:=(-378)) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-392)) (by decide) tested3n12 survey3n12atn392 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-378)) (by decide) tested3n12 survey3n12atn378 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-364)) (n:=28) (r₀:=(-336)) (m:=42) (j:=70)
      (stitch (l:=(-364)) (n:=14) (r₀:=(-350)) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-364)) (by decide) tested3n12 survey3n12atn364 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-350)) (by decide) tested3n12 survey3n12atn350 v) (by decide) (by decide))
      (stitch (l:=(-336)) (n:=14) (r₀:=(-322)) (m:=28) (j:=42)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-336)) (by decide) tested3n12 survey3n12atn336 v)
      (stitch (l:=(-322)) (n:=14) (r₀:=(-308)) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-322)) (by decide) tested3n12 survey3n12atn322 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-308)) (by decide) tested3n12 survey3n12atn308 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-294)) (n:=140) (r₀:=(-154)) (m:=3310) (j:=3450)
      (stitch (l:=(-294)) (n:=70) (r₀:=(-224)) (m:=70) (j:=140)
      (stitch (l:=(-294)) (n:=28) (r₀:=(-266)) (m:=42) (j:=70)
      (stitch (l:=(-294)) (n:=14) (r₀:=(-280)) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-294)) (by decide) tested3n12 survey3n12atn294 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-280)) (by decide) tested3n12 survey3n12atn280 v) (by decide) (by decide))
      (stitch (l:=(-266)) (n:=14) (r₀:=(-252)) (m:=28) (j:=42)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-266)) (by decide) tested3n12 survey3n12atn266 v)
      (stitch (l:=(-252)) (n:=14) (r₀:=(-238)) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-252)) (by decide) tested3n12 survey3n12atn252 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-238)) (by decide) tested3n12 survey3n12atn238 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-224)) (n:=28) (r₀:=(-196)) (m:=42) (j:=70)
      (stitch (l:=(-224)) (n:=14) (r₀:=(-210)) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-224)) (by decide) tested3n12 survey3n12atn224 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-210)) (by decide) tested3n12 survey3n12atn210 v) (by decide) (by decide))
      (stitch (l:=(-196)) (n:=14) (r₀:=(-182)) (m:=28) (j:=42)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-196)) (by decide) tested3n12 survey3n12atn196 v)
      (stitch (l:=(-182)) (n:=14) (r₀:=(-168)) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-182)) (by decide) tested3n12 survey3n12atn182 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-168)) (by decide) tested3n12 survey3n12atn168 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-154)) (n:=1288) (r₀:=1134) (m:=2022) (j:=3310)
      (stitch (l:=(-154)) (n:=28) (r₀:=(-126)) (m:=1260) (j:=1288)
      (stitch (l:=(-154)) (n:=14) (r₀:=(-140)) (m:=14) (j:=28)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-154)) (by decide) tested3n12 survey3n12atn154 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=14) (b:=(-140)) (by decide) tested3n12 survey3n12atn140 v) (by decide) (by decide))
      (stitch (l:=(-126)) (n:=420) (r₀:=294) (m:=840) (j:=1260)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=(-126)) (by decide) tested3n12 survey3n12atn126 v)
      (stitch (l:=294) (n:=420) (r₀:=714) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=294) (by decide) tested3n12 survey3n12atp294 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=714) (by decide) tested3n12 survey3n12atp714 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1134) (n:=840) (r₀:=1974) (m:=1182) (j:=2022)
      (stitch (l:=1134) (n:=420) (r₀:=1554) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=1134) (by decide) tested3n12 survey3n12atp1134 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=1554) (by decide) tested3n12 survey3n12atp1554 v) (by decide) (by decide))
      (stitch (l:=1974) (n:=420) (r₀:=2394) (m:=762) (j:=1182)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=1974) (by decide) tested3n12 survey3n12atp1974 v)
      (stitch (l:=2394) (n:=420) (r₀:=2814) (m:=342) (j:=762)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=420) (b:=2394) (by decide) tested3n12 survey3n12atp2394 v)
      (apply_pane (h:=17350000) (g:=3) (k:=(-12)) (n:=342) (b:=2814) (by decide) tested3n12 survey3n12atp2814 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n12 (X : Verdict) (v : ∀ y ∈ hit3n12, X y.1 y.2.1 y.2.2) : Strip 17350000 3 (-12) 1 X :=
  of_pane (span3n12j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset3n12
