import RowanSieve
namespace A366724.Rowan

def stored1n4 : List Ark.Mod := [
 ⟨5,3,0x1177196⟩,
 ⟨7,2,0xfdbfd35b131f⟩,
 ⟨11,10,0x17145bee2cb6dc716db9e2cbf1c7d6e⟩,
 ⟨13,11,0xaa2a067cb4bc62f5ad890c66dc73b98f7e5b67ef84⟩,
 ⟨17,8,0x17277c419efa33d9df0cc9a317dda8ba317f858cd2cdd3f33de51067fd5f7ba060d2de05d⟩,
 ⟨19,3,0x16cf6e757c4196395216c35b1af49d991b9e2e49f3efd76857edb22b3a86b32d9ea1deafaef7c473aee5233f280⟩,
 ⟨23,18,0x16eaabc9d97b0e420a9930480d94e7e8ec24e377c9e5a9b8b1cb44b1cbb6796a0b307df78e726201a43e525a5c2623616933426f300a23a73460465725a9f9a977054⟩,
 ⟨29,10,0x3d1c581b9a3eee56176e87ea08690f27c6663a256026f9c0253343d2bb739bb9e24e3e8052a6bf826eb6073bc44042062c4b947afebe38065784ef7e428699d03eb734235076e35efe0e0fe7bb86646e2f5870dcb47fc44713525977305139fb43eaae49cbd7a39140⟩,
 ⟨31,1,0xfcc3f6838e76b77434a7b8a7d7eaa7da85d13fc298a5f1ee24d85c6f9a605c368955e07c4b5fb3ef5a6f27eb6d9e7fa5aa27adf1869ef426ca1bb16cf8a0ce6471d9d5444f4dd7501667e95307807c8c415b91f5ade928245275a75fd989fb0bb8751edc9042593f156df1db267ec91ae34d60a25efba668⟩,
 ⟨37,22,0x101718bd9f8b5fddab58f7d56f37803e8ed1282041db1b0faf07f8a8a789eb7317133304b8f4ecec9d2b8648bcb3a334eeece90dfda0b58a516f88e8e33740662d9e0d12c6278d0bc0eb79b9752e4dea4ba1b5983e0f38da118d8896683ac0cd40562c5ea56fd658782ae66cfcde85f9f80b8c5e364aa44588ecd17b29ef9d4a6ef02d4b4a0fbe1335ffb19391a01db133c6c9b3ffc75eae9a4572f84ee9a49884d94457543db3dde26f28e⟩,
 ⟨41,9,0x1359db3bd0cd2520d65fce85a4c1536c7f06d31ab9b4d1f1ed10d9b5cb757c4df67156a0d462b88708ebd1903e04c1e4b6ef896ca2653dc106adcf57f71a0444e5bbc710ac51eaabd1a1f35f13d4a0670687b2a67700f2abe38e5988473a4a6a40ac9225f70cee69790fcaa574b9e6fecf62e3d532b4b942dd6f85c3f6f29e1ebe28d423aaaa75eb99e5d6acded14359056e0e6fb3f2f9a71d4ef87df949d39fb3acdc53d467c1646186e1f48883742515d964b727937fbe5bdd85137eb797f3a4a41aedfe85c656e80855e697182b50f37d9⟩,
 ⟨43,39,0x13138344d5108fcaf3081b2b7290162532a7c605378ebf2fca4ebc0ef56f69cf6e4a5436702ccebcc0c9c811ce1f37bcc970da35fe187a1583d335e17d5b7eccf74ef8b8235b20bd080cb91bc2978c18a866c26bea9d305e2d3e5173b773b932972adf8c8eb0fc918e5259769986bfad6933f0887dde06f26aada372f3df5dde291f7962bf1c73bbb1b811ef2d772aa417dda0653dd7fffc0bc8aa190370485d5958efed8a47c539706130efe05ec5e02c311c93f09a210599bc3898373d7a3a157fe2112cd3f2267b59cf24f63077c1be6be93e03c6f547f3bf4531fba393cea1dbffca09c9bf3⟩,
 ⟨47,25,0x168830c26b10ece6a5b99c73ac774d4f9bf5c3d48c2f5cb7245fc84dd044738ebda0b5e9881e035293a913e131eba51f7335f6c4c8b2b1044dde9717d727421fffc8f3fd905f334c33e78f6f20fc6bfe1bd2bb1005bf8d2176d42235c44e0d4098066271da2c4eeb1bcc8a398af105aa5b8b2c21852b9698827b0349554cb18c8e913640d19352e358bc99ae9898e371c882fb9b04a1335c4c74a7bbab4660b736f14ed622678dbb4ebc109b9a00e10df6bf51c837036fb3dacb9b4c10a434ca14f41a495245747a6f7c3a2381f44722beff7663c39930ad0e86cd93a9ef8432f912e66a809534af617f06855fea874e4295dca20e77a615d56a4779c3b4faef39e1da8416ce067f2983bf930a7fca9b426b9f799⟩,
 ⟨53,5,0x65b32beda6e5efacff6f016609f09a88bbe20d4d1192521a7e04a3226311b9c34c5c649b49f69dc57a1277b8de6a093463c030ce6d3fe5155c8d7d6b1c2d78b72a499d42db9641f50006c5afe98adb500f3843af2541c9b19141c2c3281acdcf32dc6e977201355334b8bb9f6486c7cae41c908599e2e9162f017b610e00481f2341d3574369534a3cf0d2c0629fe9609e8c5c408983cb1ff3c2a231b9feff32926bf3224a5ff5664240e03077b70ec95511e1f1cb9fdee361ca79a4a859ee12ff25e7bd86965e5215c7cc7153c2338889c965652f45ba78b7a1f7b7e58e9145a8b98ff920008ca5253cd2542cf703e742a218585c82b2870d510cb96e3bfa7c4d142d5e50d34ae1d1d046c0df034165bc3e03fd237ee82759cad1cd91647b87376209af849d42fcb8c23eb82e04e0e247290b8c940a42dc55b12cbe6ac9dd1d2ccaac8047b444af52db8354d68bff9baaba59cce7a6eeeb3447d86a85f7cc⟩,
 ⟨59,24,0x7bc12bf706b523e2056624b1f944a135c4e6555e860eede37da11e95c8a4a78656d0af790e92a6949f0d5017f43dfba4e3a32f7119c684a2dbc687d895ee9a1d6c3ae24447664f8706a1c34860a2e66195072b2e9d4a73f9a058aeeed5e86b8b262dfcfa4db4738fa754f4728731517cf6dbb34eb79cd6e69da7aa34a19690531bed61204e7b4b8167144de6a6a2840a4d4714a8666ef87e5dbd4d27543a084337771201dfdee9a59a12de7557e6c360f49777ca730419683238761ea9742fa4fb87ec8277195efbe25bbda976e49565940306095aaed8c49a0017fc550cbade4a59a6e1936fbe21e78607ad9a481182cf7cf6265cd4e63ee8edbee657d86f3af650a8911f087dc5004d61f407bda5be67cb238f1d960d34fe90a442861621691ca6bda6b6bba47114b363703474180f01a2bf7e025642e1f88bf041af242b907269e594206bee204ee31643ddf2abd7e17308142d9dd504dae44fa61b564581b46e9c1c03f8e309c227650aa03bbb72fccf59ed4fa3d984b17a9c67863fc3c48ee9b56ead251af8308da8b75277d4186433330f5e66f1a2f2c90d0feb49390abe203e38d00f4a462de375e12436cccfa5deb3⟩,
 ⟨61,21,0x1d3cf79f06b49f76352adea9ef42ae37eff8507db8f19723b6485a468bd26ecfe79a298d7237ccfd24bf397d25f4c3a31f4095e1efb12f702cc7f37ddc75ba9c4fe6f61e8bd6f3dabe54c7acaff811e51e1d90dcda7cb294601b7ac3997b2fd2ef8e80f36ce5ef39463c99678fb4e33c2ed724e7173602e817c3bd223423427c85e40bbd659cbaab92a7df965c068538784193f1292f2134333fefe95192ef28042015d39ca926abebfce1703d4fce5887bfc06a39d540e2d57e7120be354debbd234794e1f7615ca21a842673b69af9e6728b5e735af3c253304ac48d6535f22c2c893a0da29e327779ee27b7c5c209829819f2028ac2309b2fa46ff869fade23397360bdbfbe3564b696e149ea054ef302a3f99d9d5c76bbe2cdec6d01cdb26ad09f598cc85fe4fa8949c4fb5a1d5b1de3025920ff6418ea27ac443185d64a3e5afd69837151d834ab682aa7e99bdf931f18cd53d9dc1cdb6d2945ecdc4c829725c4cc5918258c5fcfde95eb0e3552547e6c0972248840fff2e9a3e5e265bf314f5056f09e19b12572e6b7438aba004fb2505eac760492837e1b9931e9656383b3e85e5998c400df747782bea78883825cec6c2a50c3c75a11e76106323afc1c32bf36bb92e469f72b83f7f6485e30056⟩,
 ⟨67,44,0x5e735771c4dee8bc620724e62cab2cc4e03987c3fb0df975e613897d2246ddadd9d832a1bd6bdeb493278fd5ec34ef13d3f4736cd94d90d0eec0c6204bdb5c581a0d66f26d7f72ada84b06906afcfb4351aa8bc2dadfe69cb5b781be7341e5f187382f9745e1370bf939582ef9559004bc1f05b4db75ff267eff709842eac7316057ee4e1e74d48e09e16e511dffdc4ea5e18e28d9ccf7e1cef79805dcde5d2e6e04930d997d733f62cba3a94dd1af6992b43e062e9d591068be6bf2412bebf96e814aff3d10544d1a97889e0eb259ef4e89929e3dae232b6888e6b6531ebf22fc0a5eab97c4e5e6d67eab4f9aeafaf524ae740737dd0029d319bfcfe8b3da235edf0f09007bd6c087200f85aaba7aead6b41b47042fac0d6d4605e24b406de4d723f80e5fac89e5522699ab7987c8808ee519b90d018968a74cb7df16c3bfa79a8b1131a70c12f936675be8f7a853e1d530aa0fd579aa01a5084bcc457311b6c78260848e0ccb148bf34aec90d7f2d7c55ee5e4fc6fbb404eb042e1acbee5488e2f9e2cb4a0a9bb1c26fb34d4f9604b838f72e95ad727eecca3cae0b0363fb93d617f6a3d7f5833dcf2636d240fa195d1436ca00b0e0c475df3f95a9eccf53234868c1b2a8c04a6d33019de718ffc7757295ff40811e25571835173ddfb3243f39dc80a2ef1fa1f0f16dd0dfda6f78132a29bbbbcfe9515095a057370a5409a0674d153193348e821ef8d63ea739c56acd5abb5b40588f79da2b9300e92ac1c960b797d4e55acbb31ff1f9dfc0b997092⟩,
 ⟨71,20,0x1c4e3dc2df4669db9542e5edb1dcc49f548b7f725ae81818db3d94d5acd433d71719b41d16b2709051d49363444c5d411657dde2e4fac0386772452c67f40264d1a60d96885151513c8c84e30fef129a89f7c49de95c6514e6ff6a3a6584dcd9756ea77320652c81fbe405b3b0dd535b84079c6c8100b14b79a1dbc5154f1f53af8da6c5ae1b0bd919414f6f6500d64e120a3a926c68c5816ab4d8d3f8496bfb390a9de3c08b2d4a3faac2dfef20dcf34c13a943d7f3a08316208b3d922980f4589e659836447f6622d82f715a19157fe77ac4add3eeed4ee37630f2553732fe6d6b30a7be3a6b905173a25dac690797be93dc24105b32d7c334192e125d2b48054b47a023e716bc66b1949a39787851c2af41c15ae7f7493ca24fed8f0592ef72420cb53be1bab51d0893161964b175c818b85c38bae2780f9923910af6d6b960bfa18fe96cd4597d382d7fe642db81601079de228568af874c328aea1ba925b71102dc806e875fb0a8140897259ca7a55cefe06840b005a3b72ca02e54827da6c28544a4d4ed0b102e449437f601fd2528395a9321308178335f639cc63f91da953b37eacaf3f8ec4aac5bd09f3c83e9fbbb98f209ce63c32a0e3f2d018c5561aa99de47272bad2da8a78dd76a9bdbbad76d094e5b50d4894fc6f6956f406cbdd66ea2d9a6245ed51a8ae8d3406540fe5d0fe258c70eb52f2937df997bd1b1991637e159ebd272ba90cfcf773b67000a899f9735b7d20ca7078d4a0523896a88c3b1f47cd478fe71d705d02e55d4d513242d01426706e5fadbeb819e109cfc8257a405f8fcf3318620e98dd847c360ee8924b5a44887448a2d3e9fc96d6be128fb6f1fceb192b008c892b3d80934611c8801099d9f6⟩,
 ⟨73,16,0xa35bc74a872a006f938ce3799df76968d742a23460ba3857d64f30f0f7a75c8b6af60f43c4ae21c0afb9dd41c0a51743bd886950761f7ff93e13fc35410edd443d3fb87f9863b98a38e299c51471554b05e7eee3260cf9d3e27cce672223a630e37d990070a4fcf240515c93111a70a7c105619df800ed2de29a65f3693ca90d598c9bb90505cced73e3076b8644bc3ed165d9301f6b2dd04f020189dcc560b7e0d328df2ad37024c2f32822dee23c115852596babdb72d7eba891c1273d9a679f31766c772e07beb844fba99ae16dcd476488ea885632d5f4a2184a0a519f9f8c1491b68541aca3537650882ba6a68fc823bcfc7e26d69dfe8bede50feb252959abe370fcd1af1c23b6b0602b7e3e99829ae12d5102714a72f14bdcf9864575efcd7224f0ad1efb25ffe183a95fb637b47c4719697ef80c51b9e88552cc40187c9c38011f2ee10373ab77fa305dccbc7b0760346241c7cd00b5788ab249025bc40a5b611057149c0b72cceaa6d64fea0ee068fdbfe2b082cf3a61c4fe81d3efeb7d8458f7651f416d827840b97db5b168a52a02f16581bb8a1f0428ad5a70c3cfc335009f1975c92f75c1cd28ed9f02af8b01ab1b6e8ac293307be21e71a58f7923ea0da19e825544c2fedb7d22061cf7da93741e9fa8ebf796bbd696c37977a9e697175df4e3be4c1f2d374328e9bf422628895321bd34ccf72c7dcb3d26c265488a32217ecb8a1dbe04df13f6ca25bae5dea79a5c77ad2d86f07d35a5da434409370a9ff8c7b07b7ba0d6c999911d1c17edea5dbec94d0ee2f54da5842c670e422ebe75ca3d8ddacbb4e236b6198c4a22533b43656ec93dd9e75d76c2eb2401bedd803b52450cbf15e5b7425b30cbb1b9ceb8879cba86234629f49ba38f78f1ed0bbc7f4a051ed14949d4dbe737edd2c0dbcde73a17e6e68a⟩,
 ⟨79,42,0x1d51321131b9e46e2b48a576c5bde44d322e2958fffb0e19dccaf5873d71ebd66a2189cc6f5ffdfd8ea41c247073ecd982ea750eb718597f9c88b286499a43b8de5b2e99f343650cd3eb77f48dc82f4fb9facbf9ad9964e0850927c994c9790d7444d8cddcda730483e543c11c3698e5fccf2836ed0ffa9b8a0ef835ef1c6afae4c1cfb98685a18159a73c0a5af3893c38e782e9cd23bc94a2482188aa9b54a2b51c0e9bf82b1bfc58d9a2879eb16b506208ced80717e27feea9929da8f176e9d2a8ab79b835a269011868b2ec29ac314bdcd97b9ee2d83780c4335dfe8aa1ed7ce1931a1bb7b09b4fee7ab69fd7feecef5b01ee5c1f09ee31a228dfb674b18c6171efc23baed8c70fb1cedce1bd3803a8bb17a7ac2474899e7616b9143474db5653384ea43eaff4d7afac9333180a5a8616af732f73f79d409080f59655d3f3b1e65f487d8a2d56b5b40980c3fdf7953229c155670ee238b9e29c06cd93f8d73cf830daf67fe90bc86115bf3835647eecc446a823848915248362d19468c41faf73a1dd17d797afb8cd5062091143c0796f9c39c19cf248c2e4ca647103652a8bf7fa33c0cec2074dfac2bdf1461119623124befaf42736c7d954de47342e9500ff1957e066aa7f5cc496ecf4a76360e599441bf8d330ca457467c795a3cfc36e10fb3b710dfc1fbeb5a3a58b58f8d9a2d852dfcfb13d1995f190539b0716d195607c6be0064455be31fdee4ce86cf16f549808443d3d61d558933370065ed8695299a9fd17dfc857bbb605a14ff29c8f3962a8c5eec76790f63b6bfa1496ec24b33ec73294048194829ceefeb5b4f2fb91424d52468efcc2186c803bf66a2f7eebf1e7d6458e933475c3809863ba2ae9e6eaf7ed80cdf4821977835b1c9bb2eda8109ae94f8cf9dd1b79fdbf91a618ec62ff7c70a4253bd0d8338b35286a2f75361d52b7135e114745a4986e536157cac50c132c264813babdb2427c5bd31b29cfef5c7e20369ff84b2bcf778a769a8f2142966a3e8330f3f8f292a2718970f43e9b0a0e5534c536cafe585179ff88fce78eda3e702fe1e755186fd2f372616813fda0430945c640a8256f⟩,
 ⟨83,13,0x97086659b9c60dfa8f018a901ebbb1ed643c0dece100a36edc791b24e20b1378354aac393a205cb5078f904deeb4386dfc98bb08abb4da5593f5c67e5a22b03a673b90a9c38fd557f0de8b6168a70bc21261671f19a83106df6f097ef3aa5d474ddd8a19598fb297515b91619dca5992205e43b3dd2fddd8743922c7b5f623307429e173923220f717168d5a64faee9eff7ebdfe76e5c37090f79697350166f32fd8cc8c9a41513ae73725e8badab3e60b56f8813152d2882471561d35914cd2be3b64e9d7c1886127ffe26f57364d64052f7b982f2e80271def59e1a68f1bed29421c6408e6576bd1c58237bf483b342734e921747ac01ab473e609cb229fce1da9b3d2f93d2c1aee45bf05bffc12625715e1346b991503ca1a2ab1b8b25b810360cbb41acce653e917eb5282ff390b7880f3f3138107e05243e475a86382b43569113c2089b3a257b3a20edbd84c8d40d70da87c471ad0835ff163da3bd247686f5fb419066c8c2730872aeee2e4fbe05a68b2e3fd54d1b1155808ae61ca1f1239090edcbf6da03eaf48723ca689b2db378ced8889900bbe4505b89c895789433f2f8f8c54499a78e4cd2d52ae2001a50941bee35ab6250ecfa715d348429718f494c35127b53bee6c6e0990f2a143c69bd753ef27c348f20620d36102abdd519138e0b780bd9e62a880eb9e6de88cb8a36a733de43bdab99e94f563e3d20edd83dd87dd9ae9617366f17bdda6ceb55f5f20a85baae296c9874592dafd5a89168448ac8120a8f6e3473d89bd85a182dbfacab0b02e1ce156b141c233d8f4e3f9845f7047ef5250be8818817a326d8700b0d2bbcb1eba209cd8bf31b54e5fcf252be563118d4753365d30b2c8205fa764680ae70b3d978c54ea1d5a73d087dce2a442ec231f4a81c961171ce0ccee2b1a1ead72a9903763c3c53fa26747df872bcd9339dfd78671d6581ef5b6ce1486494a767398a59c519ebcd4c06f6c06a96dbad67fa0e6bf63949abda411982326aa72645f790ab4e11fc8c34beb5bca4b3a94018a46e2c9375141568fea264cec454dffbd8f8ed45e5054beba6b5ab158cf8b16e4a2a29cf5e98878b4ac360110c09e6531b15998737f6dbd966baec8e2ef24f6b284ab909dbd2450b79967fb67d0c79aa6b06a4997558236e8456c3224649affd70b29e9f7b27d1305ba9f7b8b99287fe35c8da681d29b3b6c83⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n4i0 : (stored1n4.take 14).all (genuine 32 (-4))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n4i1 : ((stored1n4.drop 14).take 3).all (genuine 32 (-4))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n4i2 : ((stored1n4.drop 17).take 2).all (genuine 32 (-4))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n4i3 : (stored1n4.drop 19).all (genuine 32 (-4))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n4 : Valid 32 (-4) stored1n4 :=
  convert ((combine (n:=14) portion1n4i0 (combine (n:=3) portion1n4i1 (combine (n:=2) portion1n4i2 portion1n4i3))))

def hit1n4 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn416 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-416) 190=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn226 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-226) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn212 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-212) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn198 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-198) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn184 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-184) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn170 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-170) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn156 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-156) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn142 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-142) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn128 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-128) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn114 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-114) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn100 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-100) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn86 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-86) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn72 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-72) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn58 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-58) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn44 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-44) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn30 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-30) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn16 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-16) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atn2 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) (-2) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp12 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 12 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp26 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 26 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp40 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 40 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp54 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 54 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp68 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 68 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp82 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 82 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp96 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 96 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp110 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 110 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp124 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 124 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp138 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 138 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp152 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 152 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp166 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 166 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp180 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 180 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp194 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 194 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp208 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 208 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp222 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 222 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp236 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 236 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp250 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 250 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp264 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 264 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp278 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 278 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n4atp292 : Ark.batch (row 4980000 1 (-4) hit1n4 stored1n4) 292 125=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n4j0 (X : Verdict) (v : ∀ y ∈ hit1n4, X y.1 y.2.1 y.2.2) : Pane 4980000 1 (-4) (-416) 833 X :=
  (stitch (l:=(-416)) (n:=442) (r₀:=26) (m:=391) (j:=833)
      (stitch (l:=(-416)) (n:=302) (r₀:=(-114)) (m:=140) (j:=442)
      (stitch (l:=(-416)) (n:=232) (r₀:=(-184)) (m:=70) (j:=302)
      (stitch (l:=(-416)) (n:=204) (r₀:=(-212)) (m:=28) (j:=232)
      (stitch (l:=(-416)) (n:=190) (r₀:=(-226)) (m:=14) (j:=204)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=190) (b:=(-416)) (by decide) tested1n4 survey1n4atn416 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-226)) (by decide) tested1n4 survey1n4atn226 v) (by decide) (by decide))
      (stitch (l:=(-212)) (n:=14) (r₀:=(-198)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-212)) (by decide) tested1n4 survey1n4atn212 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-198)) (by decide) tested1n4 survey1n4atn198 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-184)) (n:=28) (r₀:=(-156)) (m:=42) (j:=70)
      (stitch (l:=(-184)) (n:=14) (r₀:=(-170)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-184)) (by decide) tested1n4 survey1n4atn184 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-170)) (by decide) tested1n4 survey1n4atn170 v) (by decide) (by decide))
      (stitch (l:=(-156)) (n:=14) (r₀:=(-142)) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-156)) (by decide) tested1n4 survey1n4atn156 v)
      (stitch (l:=(-142)) (n:=14) (r₀:=(-128)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-142)) (by decide) tested1n4 survey1n4atn142 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-128)) (by decide) tested1n4 survey1n4atn128 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-114)) (n:=70) (r₀:=(-44)) (m:=70) (j:=140)
      (stitch (l:=(-114)) (n:=28) (r₀:=(-86)) (m:=42) (j:=70)
      (stitch (l:=(-114)) (n:=14) (r₀:=(-100)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-114)) (by decide) tested1n4 survey1n4atn114 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-100)) (by decide) tested1n4 survey1n4atn100 v) (by decide) (by decide))
      (stitch (l:=(-86)) (n:=14) (r₀:=(-72)) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-86)) (by decide) tested1n4 survey1n4atn86 v)
      (stitch (l:=(-72)) (n:=14) (r₀:=(-58)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-72)) (by decide) tested1n4 survey1n4atn72 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-58)) (by decide) tested1n4 survey1n4atn58 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-44)) (n:=28) (r₀:=(-16)) (m:=42) (j:=70)
      (stitch (l:=(-44)) (n:=14) (r₀:=(-30)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-44)) (by decide) tested1n4 survey1n4atn44 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-30)) (by decide) tested1n4 survey1n4atn30 v) (by decide) (by decide))
      (stitch (l:=(-16)) (n:=14) (r₀:=(-2)) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-16)) (by decide) tested1n4 survey1n4atn16 v)
      (stitch (l:=(-2)) (n:=14) (r₀:=12) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=(-2)) (by decide) tested1n4 survey1n4atn2 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=12) (by decide) tested1n4 survey1n4atp12 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=26) (n:=140) (r₀:=166) (m:=251) (j:=391)
      (stitch (l:=26) (n:=70) (r₀:=96) (m:=70) (j:=140)
      (stitch (l:=26) (n:=28) (r₀:=54) (m:=42) (j:=70)
      (stitch (l:=26) (n:=14) (r₀:=40) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=26) (by decide) tested1n4 survey1n4atp26 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=40) (by decide) tested1n4 survey1n4atp40 v) (by decide) (by decide))
      (stitch (l:=54) (n:=14) (r₀:=68) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=54) (by decide) tested1n4 survey1n4atp54 v)
      (stitch (l:=68) (n:=14) (r₀:=82) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=68) (by decide) tested1n4 survey1n4atp68 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=82) (by decide) tested1n4 survey1n4atp82 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=96) (n:=28) (r₀:=124) (m:=42) (j:=70)
      (stitch (l:=96) (n:=14) (r₀:=110) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=96) (by decide) tested1n4 survey1n4atp96 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=110) (by decide) tested1n4 survey1n4atp110 v) (by decide) (by decide))
      (stitch (l:=124) (n:=14) (r₀:=138) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=124) (by decide) tested1n4 survey1n4atp124 v)
      (stitch (l:=138) (n:=14) (r₀:=152) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=138) (by decide) tested1n4 survey1n4atp138 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=152) (by decide) tested1n4 survey1n4atp152 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=166) (n:=70) (r₀:=236) (m:=181) (j:=251)
      (stitch (l:=166) (n:=28) (r₀:=194) (m:=42) (j:=70)
      (stitch (l:=166) (n:=14) (r₀:=180) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=166) (by decide) tested1n4 survey1n4atp166 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=180) (by decide) tested1n4 survey1n4atp180 v) (by decide) (by decide))
      (stitch (l:=194) (n:=14) (r₀:=208) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=194) (by decide) tested1n4 survey1n4atp194 v)
      (stitch (l:=208) (n:=14) (r₀:=222) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=208) (by decide) tested1n4 survey1n4atp208 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=222) (by decide) tested1n4 survey1n4atp222 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=236) (n:=28) (r₀:=264) (m:=153) (j:=181)
      (stitch (l:=236) (n:=14) (r₀:=250) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=236) (by decide) tested1n4 survey1n4atp236 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=250) (by decide) tested1n4 survey1n4atp250 v) (by decide) (by decide))
      (stitch (l:=264) (n:=14) (r₀:=278) (m:=139) (j:=153)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=264) (by decide) tested1n4 survey1n4atp264 v)
      (stitch (l:=278) (n:=14) (r₀:=292) (m:=125) (j:=139)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=14) (b:=278) (by decide) tested1n4 survey1n4atp278 v)
      (apply_pane (h:=4980000) (g:=1) (k:=(-4)) (n:=125) (b:=292) (by decide) tested1n4 survey1n4atp292 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n4 (X : Verdict) (v : ∀ y ∈ hit1n4, X y.1 y.2.1 y.2.2) : Strip 4980000 1 (-4) 1 X :=
  of_pane (span1n4j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset1n4
