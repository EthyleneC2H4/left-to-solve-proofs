import BriarSieve
namespace A366724.Briar

def stored3p10 : List Ark.Mod := [
 ⟨5,1,0x1f80bf3⟩,
 ⟨7,3,0x134c2038e1673⟩,
 ⟨11,7,0xd4a3e7975adc775edb3540ee5fde2d⟩,
 ⟨13,8,0x14f2c761296fdd1aa06ddb5fef001d407a4b54cc0b9⟩,
 ⟨17,14,0x1131e73a4d131ffc2f887d91c166a5d8e4ee2460e5903967389076392f9ae0a443ee3e17f⟩,
 ⟨19,1,0x19b8aff1b9966b7de6dc4bd6e15384a2a76fd3a1bfc17ff617262164514993bf3c88bf19c7438def0fd3466bb87⟩,
 ⟨23,6,0x123a0de4d99c0a1a9d4a69509530342b502a18fe639a30a13eb41fabcbb56f6be39cfa186a830076c0678bdfd1c92c0565f2e258d7f22c2402782f433c99cc3307f5c⟩,
 ⟨29,13,0x3feb2ea02cbd53629f5528f41d27ce14bd28669b1067ed6438e3d46c5b9b6c14393eb4eba3560d2397cb65e8befdf90dfdd420bbd0674f2ef97b001be49fd451295c73ead37eef51c08c7af68fd5376cf44abcfc1748c0a3576feef1c9d697c453726ac9503e243fae⟩,
 ⟨31,21,0xb552bf59016f285fd0e77c626beb4089b20642d48d03d29f075c762e2dbea6017f1f3483cc93238f7bf44f737b446e4df9020239ee08e62219b4c87adb1939250f65b4cc4432afd3f93be2464570f2efb4671cffde3484eb0cde1c58ecbfcfc88e8e43ba9a337fe9bd5ada204595180b9a591ab7bafe790f⟩,
 ⟨37,32,0x32e5fed8c98ad944e9a65a190d3372b2547919da8f1cf5f7cdcaa5f6e2ff5e9151157044c775062d945e5ed8b34a64cb29c0433d29044bfd4423c5a356284318ac67f4e1bf9cffc15254a9a1dee1676cc5dec8d4dbc57f1e890ecf51979e0ce04c863e8255cabe724867185b8f48e635fe6ac077d68622f6cac236429f253c4183a832bcb00d01eeb4783ffa1f9f85da3e8026d15340c323f9c036d409cea27faee748516ddeb6089361ab⟩,
 ⟨41,3,0xf12f8df5de59d91e5f01daf1637cfb17bcbbda14471ba983c04f056c8f32db497a4231b871e464f475d95e569a9db1c9fffe02331dcecfe89dde898109e18ffba2679aa0a1fcbcde7510bdec528b74f7fe4fd9e5aa9557e785dfef630b85dab582eeb23bf01d6cf38891484bd880bdd66372de9ff9699d28cce0c9d285da6b2c5705504916c67a84400dc1ed83fd67d51ce6cc15cc1771bfd0dde697cbbc1ee4368633f711542b1e0772fc7aa0691b269ac8e7452fcd1a5e3e94e80ec0ccc7d4af8c9111f112999451bd8eaf07f17e480e73⟩,
 ⟨43,13,0x8826935bb5f604edb8e174907f973d5b1fcbf4d0f5547c21966a931f14388efa2e79312120de5f7d38e9ccad102dc55aab502107b9944fbbdcd5db24e4e665b2b08c59402fd9211f4e5721c64137b4bd29dd4b3cf6d90581c7b858ce02c703d810c36f1740a7b264f71834b085e81b13044f1f285cf1d5b57e04fb2434627e082502dc55a95a04ab924b034f81a091f5ecd6f0ad165dc6f39371285abb07e2ab0d1b2507f25bc57718d0dd5653788f535ab5ad457e73cfe6d281f54e08ee94c00365ffec1473d604d047fe7991ae72c695c32c8e428944ea08f4b115120a3f8ae4fe302ba94a30⟩,
 ⟨47,24,0x1e014d4c26039716ebb4512e1fc5dfb4214ced827f2bbcbff0b9665276efbfb9871cc97d1e5699294050759e3905671581d519e678bd4cb5855f86ef0f4bc4e93e61582ad0511c793b953839cc305ed0aff6f664590945fd63fab9023c27d55aa269f3e36a8d0e73dac62affd683aa47d2b5a14728453df286a364e8ce1dde6b4fc3aad48ef38655d06892fc2d1470fa10d64224293b08b26e9f30b05b0927a318c6980db8528b3ec38df28b2575b8fcdc12cc655ad12a12015726da1ad3da20a090f58d46c46f0259685886b6d19d1458aa3303ed1a39fad76c2bdf01e470310d0208abea9995fd51c1657121a56d53b22f088e7d719649f55f6e5da6f5e2556436e56bdf92903739ba82dc963ab9ef3cb8955af⟩,
 ⟨53,37,0xb0fee2f7ccc28066edad335b653433506b458b41b937e9bd327cf15739f5fb0b9916984aa91612d9260626b869aa9f42c98cd8e5c60360a3c7e1614984bffdb1014dd9fb385633df185787dec772fc493b185a523dc155a59562d2ee9a0ec11533b97bdbcd315c60ef7feed43746221fb3a8e57b3a9b9666044acec5c15f20c7052f583159f81f208844cddef54037fdcae51e098a2845a65cfa9789c83ae38b13dbfe499ce90a67562bb145bafe30d84e6a0cc78893046c750c1032f67b59c2042d9408b6f7414444d0c6632cd45ea7b325be8efdb8bb74f8026f3a3ae09c8f4a8c451b6b252948d6fad207678856a22fa2b8b31f4d7ff0140f40da8d08d48a868b32da3ee7ec23e95b8da345fbe9a33ab850e0f937b85099d08ed82aab4b2ac5a5dd2e21018b1c18f2cc25dda856923a31385c8789e5ff4cfb014c0243b86bd4456810877602b2471302797046fcb3e032bfd84236a5c605d4baed1cb024⟩,
 ⟨59,8,0x193471ea004f0a70fbdcee1ad07201036b3336929b2ce7054757c4c0e7f6c15c6b7b34e6c0ba98b13dd74961fb1df7aa62f46a27e10b94a16fa9a91e951453b37b74316b664d8f14c5bb0f2a16fd08a0bb7caede4bafb716ecc6a5d0e6effc77e3333a6cc16f99b7d73ef66973be904e638c3cecaca879ab37886a572b58e5cfe7789b7d33c3783b0a0dd2e313f194a9ea4616ca1f18909ab1e2d5ab8475bc61148ebb5e55bd74ad793f96b664d8f14c5bb8babf6b10675e8e0a95a39f97b894755139b71c9f65f3802b092dcc467b7bf0611b516ea4c220546cbb6b27ff2bbbfaed25fc235174d49551d1ff894ac7d77d19a6ac6e4a9e5d54ed04f1fcf6903df50acb78792d3c9b2c11dc3756cf3d713b0fdc648db946e57ff31f8324ebe6feff17c6b051c5509dda1e88fe4b01532a60f8bd8f140be4fd3e9135871f31632bdd9958c47e4935e4317fbcbce0df7334f9e8c3e3bcf8308da8b752b516ea4ef3e0c2334ecb6ab1167c09e6369f9b7e5a9ee6b8200a3b5b4459d1897b1ad394b757bb34aaf7cfa6420268a76cf85cc5d62d3ed7c1b77ba58e44121f4566807fb8bd7ab87fb7ec11cbf371b5adb7dadd92e8bc5fe⟩,
 ⟨61,7,0x1e56e4d2813cd7f3fe9c41246939d39e1679d09667ff5199587f60797eabde424d0f1e39b354f3dc08c1bd55ecce690627948b0027a0c68be407df29cb06b2ec185f3d16e0add1986299a0714215e807a730eb056dd7ae252b73fee1a685290b3dab83d7f91a9a0bfbedb92779ff0d68d077768d8d52e020c4d7ff6ec4b2fa1e8f69d4ca2ce9bb212f46ac97419eefa496420b93e1d7ec6ed85c3fa83ab5ef324e87bdf66cf2d19e7c6c7ded697d112cc775ab929ccdbc481294152acaf766eb943317ba767c40ee932c1917b87959b2b93d30efc749b08a32b49968555fe4821463d56ebeda9055e270c31469cf76cee89eab9d4c0c92b93aac26725b58119b8524c36e414c96f67f9f1f6be85d872371eee52965427f47a188942c8a8189c38bf5bb1c21e515d7e559ec77c063c5638960628644e01d6729a369ba43cacfe52738c20c368a4693e0efc427a2f34102aef0a9891a56c4e93a2431dea7883437866e772e54473988e2bccd343145bc243edde6e588c19d06eaa62e6b31ac1595c7cf33bdb77347b64ea1a74ab6b7508a8a08b0589d90f3ca0bf075c355a2c62b3fe0d1672f3d5ad9b50cd2909a7baf9f8dda9d6780c5459d45f1715969f87b709c09182ca4c244e7d6071bd3676df36b364⟩,
 ⟨67,37,0x245ca984091a753b44f71496f3d7dcdbafedbdd7c2228338155d58e32772d26af6eb3bbe112e171189a97a8993b3750b71712bf102d8e553ff4c8df5c04a79cd5559ba89faf194dace140dddace902083a8b94011411b0c0dbb07d8af25c655458595294b6a00a4f0ffa7e9b063d23c94d1a5c5cbe7c6f4269c9abc377bb9e49ac6f9a614640da7d81edad3967fb6ca21950cd602d96a07bc66a950f70d84093e5566e0716da53eee3f9d1cd419cf5d851a405fc8af937e098e206208c2f7dd56bcae60d191f81a1f4d99a4003bd78691fac64c0b28285de91e9b60a50a6851bc95abccd4fef8d9d2dbc4d7a00ab2f71129c7c76293f3f7a7d13b30aefbfc9fc79310a6a59e1c3bdda19b1474438845fa33fba8aa8eec81fa422d6879902ef8c20f147c8210135536cb683e0f49428b85efd42afad60f339fc0bebaeb58a58d561b40bd2da1831fc7f4ad19e8d54c559a8506ab9868e848cc974f16143b1628d49cd42198e6401995da6fbfaa95843614e4513c4b5239b399dca35eaeba98bbadf39016b0063efe765a0114816facd1e2c1f6b3f169f3b0dd3dd7d6999209653fa64a253edfd6fa4b8066856af860c6fd94a03b44f7c0c450ac75aec55cfe70717a3bef1f8be7afbe3937945a9c6c0007c9d602acf9a7ff8ed60e4987aa1fc1a7a29d20d971b3ad49a84935f9dec543e0ea8ac4922f8c76aa39f2ba30a8f71061980ba32dd50131e56eb5695d4a72ccca6a4c017213a3dd887503ac7955705a2ed1c51c7715e04416d4f9bd882e5ad9121⟩,
 ⟨71,54,0xadca0b0cafc470e8a892f45dbcddf483dd2d477a85fae8e28fedb525ffda7eb66a19a6d8073830f3fcc2f3fc86b7b2e9238fe6d03abd3be3e811a60084d0ce750deb52e5b5e3e92ea1c858876c150355ce4c696e9a0b641e42b66e98863249d92d263e6d05c402d1ff53bc7abdf2ed8dcccd387f4f26ca670ef9c8057e04591ca5c5ac7e5d3ebb1a8a88e3b8bee73d0300655db66088e84daa0f682454cd5720c3498d2b10cf4ca8fe3b97d4cddbcce63d1e0c1a6c5634f06548a3d88ca2faef693f71dcd94bd9dfcabed54e8afab8c596600ea6278eb4eedd1672c453412c3653faf59eda75ff14a44a8a1fbacf8a73c62ad5ce1cc12b7cde187494b77ba79cbd0d401e9b08cf5152397d41f285e81ad129862265dac0f5e4df862ca0b531c7aebefa674d1296490fc7cf77ba49b78fbea6485b8f4ed5859f882d06ec5d2c3562d158e81e05bc25f7b552ab8d794ce67eefcbe3a7471a857e3ebfcdf6d852295c15235075da513803fd0e6bed73cbb76d855a8f97433e3bf7c349c506f6d2bbd18458a64528ec623b615872583c48d1a748c378c6cfa6a9541fc514eebca63a7e2d64cf24a446278e118c8567ba1ce9043f94892c41397cf0422dba450f37528655f0b267dc4e725f54a62f59f4e4070a89c1b831a353f571f6fd8b0c2345db0b61b332e2af53455dd722462a218136482836ad2bf8a7b3a306b56ac1a2422e996fceb453e9cd8a12cb7f696d42c17ff83b4d5c4f2ba4284f319902ebbb4d97ce71e3c9f290fe0c4be8129405b7b8bb5e0be64110ec13dee62fecee4797d1899afb028796d8899972f8f7e304a011b434ef5ee995abbbd4f70d75539c256e687fe5a1afba7156f55743cc17ff7687a06acedd518ef2⟩,
 ⟨73,54,0x150b5088856854d8c6c5649640a8ebd00ecde03fb472455b6202f9c57b7880828b1ac1f23a523cb63d217025aa0a33aacd5fc7820f9d28596524241cb454ea414d85a54b29918b32131195e8069f5b4faf69c97f1908e77195aface29ac3d635f532fe2df9b4d2fd82443ac27534f0d95f8593fe5644fecdc9b00aa1e7dfe12b9b2bc777f2fa12bd6cf1030e383e5298c4b2844ada60e97b0cd7f20aa7c1bea3884e220ad3b82f8205fcb6ce4bbd41995965271a3d426c50d784c149074cd1f0154ae1634dbc4aa6616d9fade5ff4cd34b26796a337cfcecbc803b9cf07b722aa8517d23e5437b5740687b140c28a4574ec105356a5ebbee43f5ae41e778c0438c6d295e1d1f5e8a7c64ef59fda968b58baeea1f2b017a51d280d253261f0fd22a241e2d123af147bbb1e35d3287ac70e1a8b6374f2b3ec89d878a13a82f522e4733e8f5df0164738aca0dc63cf96697095c96edcfbd0a0ed92a450e84f2171a26bfeb22c71b5def00fdf7ed4edcedb2dc7c1c6d304f4eb98d2c63d472a80271d7349ac5f5fe9fed9004e6a44604cfadf944f9deee3da1129661b4507a113d2bf06d57ef18773d3568c4b643f71cd799481303e08519f41007290154da52e6eac6be094fc11011e0641d994f04d997f534214f02f6b72495715baea5ffef1381a7b06c1eaf2a2bafba77e9ee50827cddf08eb4f9ac07aedb2951e9d086c5ed82aefebc45305c5044fdf0428ebe87439673483cc12366665cf8e19ea508b60f20a753aa1e6e9477a463c2dfe7b7f5b8fc0c026ee74159f2eb42a79aae8c11cc90ce5edcb070692cf3e656aec7848e631ac17654f904c72db5837f2353f44f7dcd17c838043c8e491936cc4cfe015f511b1a38728220433840b59c3caadc6b43b254b7be37d5c78171d54fd41f730e696fd67fc6d62746545bb2085⟩,
 ⟨79,14,0x10e7c4f345c88af605efa0dc27fb0062a96c5333e6ca621b89f99afbdfe5ff6f818ff293a7af1cce57a0048f234d0670875c6daff2d78d9d31294d1fe1e1f729ba065a7d3babff9d5b7d429ba1af39ae1de7fcbd2a2f2fd01fbfb37faa874b3b513ed39d7e26d8b76f5677d165f561eddc60fb35cf5fd39d2ab545f88936fcc7b1f8c934edfe3aff2c04b43a7296535901f32398b8539b7ef059b825f9afbd61b25d715fde9452a406285ae545f52165589dd0bca34008da7ae52a42f78a1fb79606bb6852e5d0f03704da0cde222640af6e4b280992e34574b6314d77db07caa0c43acdc47271b1dc65f9b4c0ac6ef061584edbd7963fcf88b5a30dfae23203cc4ecf4bf618aae7902d4cb565bfdcd8b91be612b9d0af8338ec9a691a20afabd3a17e5fcc7d6a6f4ee2eb7b3de63bcdd581f4abeacec9ea2c755d07ae6267f678f7d431db0f157492fc00a6da3c6cc508b366999f7f9cfb4c1bef501a2acf66cb3fd25ef55f3aa3f1b87a16cb95098b20b4168edf35f118b66670f38408c9abd1b4676a943c592d62fc290b26ac021253303793dcc831d7fce1c6375656ee4ff26e0d922208427344b1f2efb2393fde560c53ec806faf80fbf6896e3e4bb7edce9121ef4c13d1f90478967277e932ada82b8a0f511d18ce913fd27e27447d9bf56255e264ba0f91731e4e51d9f94450e5737d35c5fc732bde2668cf9cb255a468dd92bab8ddb90017b27a77fbfb371ccd40325fa6a402bfdbfccef1e119806daa955dbfd32a7382af871bca6fccc367953362dac398f0d288db5410d557539d80468bfe1ea0bdba8da6fd9aa4622b3cf39e41b432767a5fb0c55719f6f8ad53cad215cd0198bdf515a60dda618886cbb58e551f62e68b755e007703b4d72acd580ba50254b1d714dbcf3b7653a79dbdd2100d27bec1175c2471f554bf283952ce0a6f15b79e84e2cf92659524265f714ab15e21b190674149983f52449c954c8a3d43f43fa6d8a58aae7902d0c9d9e97ef3139b98fa742b6bd1a0e75dc296fa05813665219c5bf77ade26d16ed3f8772d84c3c1bd78256a6b97f7507dad5a670f7122c18a6c7cbbec8e4ff79⟩,
 ⟨83,32,0x43fa99dd11161392bbae8b6d4f46a9800faea0fc98b750a1be370dc25e57206335f454835b4283a65aa51a61b4d5509a41106ce83b12f19fddeb5a7c11b696e8c20aa8b43c5b12aa912e23c76b7a1b77754d2526d869d1dde2a92eb3203676227068a8a815dd681f317e5c4259fc324de1f29734899bf5cc456edf3f70d220e34211ef0e924e8a186422ab078f38a256af9da16edac0c565383ef4da92b453c479754b272bbcd9745dd5cbe18240f3ffa8d4f04c67d3714bc91ee7f5745a6e9b311dcaa90d4ebf3c6473f1771651bd5fa531e16d3c86c97bad2e33cddedd407750bb97d2081161269a1ef1c234ab0b9705f12eb9670c9cd4aa8e6efedefd2db82d13a069a04bf55a98cfc51be34130822840e33bc1cf6af54ce21e480c31fd628dc4c5d12c5d9ae4ebc78a0e019e336f9efddac5a44825816b3634ac940da3048d29c6d01bac6cda387c9894a7ccc25717e736b0de8f51bee73cfd285dcccf5303898d66aacfc006b453160fded6fdfa30a215b1027ba6e86474e10c64c070c3dfa94279681daed29f949a06e715203366e5b89cf26922800543b745feca1c0c7d74994b91648380434de146fe17c49f453443ebd5c773bf5329636de180f03492a9d6313e2c63fb52ecbf5c197a20232bbac02403b220e615d49c64279cbc83fe5c9013c025ceca7186bfc5e34ab2603868a5cb0d97b18d970debdba26c026f94f40793dac20b6033bf7af355289abcabc8829f102bafff600c098c1b813702a943ba18454e442e4271812384a39d5ae32a2334b9599f38ea4416500c63538e3450c9f26ae510519a5562c1b035dbcf6e273777e13dee584924142937ae39e4692ffd346d5d73cc70bb39d76f3589519700d759c993f496460c1e0a3ef3e0deed70649240d35f2950828e7b64d631c5742a08f0d28889f7925475bc6d3bc3a9bce98f7c94bc614addc5e9ef11c301721dc451be912666e60c3d0103e6a90d744f700e7a974bd665d4f370f77e309b04842d9f43fbfa92e1cfa6008eb51828557b27a8b7051ba8db6e8130516165b00571831f2d20ddba7aa1bd1699dc62ef8458c7f6bc0d24aa758c4feb484bbd3cde7290a4a82f60aefe9f5c4f838ea23b03915aec1d9b8ed76dcdd5d302f7b8511e49905673191350255054ef548ca37926975148bc59fb6d5cb9ef1a3b3d1344f3c7f360bbb4a6e56011bbbce93d⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p10i0 : (stored3p10.take 14).all (genuine 96 30)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p10i1 : ((stored3p10.drop 14).take 3).all (genuine 96 30)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p10i2 : ((stored3p10.drop 17).take 2).all (genuine 96 30)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p10i3 : (stored3p10.drop 19).all (genuine 96 30)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3p10 : Valid 96 30 stored3p10 :=
  convert ((combine (n:=14) portion3p10i0 (combine (n:=3) portion3p10i1 (combine (n:=2) portion3p10i2 portion3p10i3))))

def hit3p10 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn3155 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-3155) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn2735 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-2735) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn2315 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-2315) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn1895 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-1895) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn1475 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-1475) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn1055 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-1055) 58=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn997 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-997) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn941 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-941) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn885 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-885) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn829 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-829) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn773 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-773) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn717 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-717) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn661 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-661) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn605 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-605) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn549 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-549) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn493 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-493) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn437 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-437) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn381 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-381) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn325 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-325) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn269 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-269) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn213 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-213) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn157 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-157) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn101 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-101) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atn45 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) (-45) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp11 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 11 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp67 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 67 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp123 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 123 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp179 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 179 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp235 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 235 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp291 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 291 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp347 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 347 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp403 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 403 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp459 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 459 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp515 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 515 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp571 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 571 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp627 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 627 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp683 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 683 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp739 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 739 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp795 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 795 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp851 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 851 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp907 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 907 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp963 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 963 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp1019 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 1019 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp1075 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 1075 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp1131 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 1131 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp1187 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 1187 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp1243 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 1243 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp1299 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 1299 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp1355 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 1355 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp1411 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 1411 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp1467 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 1467 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp1887 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 1887 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp2307 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 2307 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp2727 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 2727 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p10atp3147 : Ark.batch (row 17350000 3 30 hit3p10 stored3p10) 3147 9=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p10j0 (X : Verdict) (v : ∀ y ∈ hit3p10, X y.1 y.2.1 y.2.2) : Pane 17350000 3 10 (-3155) 6311 X :=
  (stitch (l:=(-3155)) (n:=3334) (r₀:=179) (m:=2977) (j:=6311)
      (stitch (l:=(-3155)) (n:=2550) (r₀:=(-605)) (m:=784) (j:=3334)
      (stitch (l:=(-3155)) (n:=2158) (r₀:=(-997)) (m:=392) (j:=2550)
      (stitch (l:=(-3155)) (n:=1260) (r₀:=(-1895)) (m:=898) (j:=2158)
      (stitch (l:=(-3155)) (n:=420) (r₀:=(-2735)) (m:=840) (j:=1260)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=420) (b:=(-3155)) (by decide) tested3p10 survey3p10atn3155 v)
      (stitch (l:=(-2735)) (n:=420) (r₀:=(-2315)) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=420) (b:=(-2735)) (by decide) tested3p10 survey3p10atn2735 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=420) (b:=(-2315)) (by decide) tested3p10 survey3p10atn2315 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1895)) (n:=420) (r₀:=(-1475)) (m:=478) (j:=898)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=420) (b:=(-1895)) (by decide) tested3p10 survey3p10atn1895 v)
      (stitch (l:=(-1475)) (n:=420) (r₀:=(-1055)) (m:=58) (j:=478)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=420) (b:=(-1475)) (by decide) tested3p10 survey3p10atn1475 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=58) (b:=(-1055)) (by decide) tested3p10 survey3p10atn1055 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-997)) (n:=168) (r₀:=(-829)) (m:=224) (j:=392)
      (stitch (l:=(-997)) (n:=56) (r₀:=(-941)) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-997)) (by decide) tested3p10 survey3p10atn997 v)
      (stitch (l:=(-941)) (n:=56) (r₀:=(-885)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-941)) (by decide) tested3p10 survey3p10atn941 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-885)) (by decide) tested3p10 survey3p10atn885 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-829)) (n:=112) (r₀:=(-717)) (m:=112) (j:=224)
      (stitch (l:=(-829)) (n:=56) (r₀:=(-773)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-829)) (by decide) tested3p10 survey3p10atn829 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-773)) (by decide) tested3p10 survey3p10atn773 v) (by decide) (by decide))
      (stitch (l:=(-717)) (n:=56) (r₀:=(-661)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-717)) (by decide) tested3p10 survey3p10atn717 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-661)) (by decide) tested3p10 survey3p10atn661 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-605)) (n:=392) (r₀:=(-213)) (m:=392) (j:=784)
      (stitch (l:=(-605)) (n:=168) (r₀:=(-437)) (m:=224) (j:=392)
      (stitch (l:=(-605)) (n:=56) (r₀:=(-549)) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-605)) (by decide) tested3p10 survey3p10atn605 v)
      (stitch (l:=(-549)) (n:=56) (r₀:=(-493)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-549)) (by decide) tested3p10 survey3p10atn549 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-493)) (by decide) tested3p10 survey3p10atn493 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-437)) (n:=112) (r₀:=(-325)) (m:=112) (j:=224)
      (stitch (l:=(-437)) (n:=56) (r₀:=(-381)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-437)) (by decide) tested3p10 survey3p10atn437 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-381)) (by decide) tested3p10 survey3p10atn381 v) (by decide) (by decide))
      (stitch (l:=(-325)) (n:=56) (r₀:=(-269)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-325)) (by decide) tested3p10 survey3p10atn325 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-269)) (by decide) tested3p10 survey3p10atn269 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-213)) (n:=168) (r₀:=(-45)) (m:=224) (j:=392)
      (stitch (l:=(-213)) (n:=56) (r₀:=(-157)) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-213)) (by decide) tested3p10 survey3p10atn213 v)
      (stitch (l:=(-157)) (n:=56) (r₀:=(-101)) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-157)) (by decide) tested3p10 survey3p10atn157 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-101)) (by decide) tested3p10 survey3p10atn101 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-45)) (n:=112) (r₀:=67) (m:=112) (j:=224)
      (stitch (l:=(-45)) (n:=56) (r₀:=11) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=(-45)) (by decide) tested3p10 survey3p10atn45 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=11) (by decide) tested3p10 survey3p10atp11 v) (by decide) (by decide))
      (stitch (l:=67) (n:=56) (r₀:=123) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=67) (by decide) tested3p10 survey3p10atp67 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=123) (by decide) tested3p10 survey3p10atp123 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=179) (n:=784) (r₀:=963) (m:=2193) (j:=2977)
      (stitch (l:=179) (n:=392) (r₀:=571) (m:=392) (j:=784)
      (stitch (l:=179) (n:=168) (r₀:=347) (m:=224) (j:=392)
      (stitch (l:=179) (n:=56) (r₀:=235) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=179) (by decide) tested3p10 survey3p10atp179 v)
      (stitch (l:=235) (n:=56) (r₀:=291) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=235) (by decide) tested3p10 survey3p10atp235 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=291) (by decide) tested3p10 survey3p10atp291 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=347) (n:=112) (r₀:=459) (m:=112) (j:=224)
      (stitch (l:=347) (n:=56) (r₀:=403) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=347) (by decide) tested3p10 survey3p10atp347 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=403) (by decide) tested3p10 survey3p10atp403 v) (by decide) (by decide))
      (stitch (l:=459) (n:=56) (r₀:=515) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=459) (by decide) tested3p10 survey3p10atp459 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=515) (by decide) tested3p10 survey3p10atp515 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=571) (n:=168) (r₀:=739) (m:=224) (j:=392)
      (stitch (l:=571) (n:=56) (r₀:=627) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=571) (by decide) tested3p10 survey3p10atp571 v)
      (stitch (l:=627) (n:=56) (r₀:=683) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=627) (by decide) tested3p10 survey3p10atp627 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=683) (by decide) tested3p10 survey3p10atp683 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=739) (n:=112) (r₀:=851) (m:=112) (j:=224)
      (stitch (l:=739) (n:=56) (r₀:=795) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=739) (by decide) tested3p10 survey3p10atp739 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=795) (by decide) tested3p10 survey3p10atp795 v) (by decide) (by decide))
      (stitch (l:=851) (n:=56) (r₀:=907) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=851) (by decide) tested3p10 survey3p10atp851 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=907) (by decide) tested3p10 survey3p10atp907 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=963) (n:=392) (r₀:=1355) (m:=1801) (j:=2193)
      (stitch (l:=963) (n:=168) (r₀:=1131) (m:=224) (j:=392)
      (stitch (l:=963) (n:=56) (r₀:=1019) (m:=112) (j:=168)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=963) (by decide) tested3p10 survey3p10atp963 v)
      (stitch (l:=1019) (n:=56) (r₀:=1075) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=1019) (by decide) tested3p10 survey3p10atp1019 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=1075) (by decide) tested3p10 survey3p10atp1075 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1131) (n:=112) (r₀:=1243) (m:=112) (j:=224)
      (stitch (l:=1131) (n:=56) (r₀:=1187) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=1131) (by decide) tested3p10 survey3p10atp1131 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=1187) (by decide) tested3p10 survey3p10atp1187 v) (by decide) (by decide))
      (stitch (l:=1243) (n:=56) (r₀:=1299) (m:=56) (j:=112)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=1243) (by decide) tested3p10 survey3p10atp1243 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=1299) (by decide) tested3p10 survey3p10atp1299 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1355) (n:=532) (r₀:=1887) (m:=1269) (j:=1801)
      (stitch (l:=1355) (n:=56) (r₀:=1411) (m:=476) (j:=532)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=1355) (by decide) tested3p10 survey3p10atp1355 v)
      (stitch (l:=1411) (n:=56) (r₀:=1467) (m:=420) (j:=476)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=56) (b:=1411) (by decide) tested3p10 survey3p10atp1411 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=420) (b:=1467) (by decide) tested3p10 survey3p10atp1467 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1887) (n:=840) (r₀:=2727) (m:=429) (j:=1269)
      (stitch (l:=1887) (n:=420) (r₀:=2307) (m:=420) (j:=840)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=420) (b:=1887) (by decide) tested3p10 survey3p10atp1887 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=420) (b:=2307) (by decide) tested3p10 survey3p10atp2307 v) (by decide) (by decide))
      (stitch (l:=2727) (n:=420) (r₀:=3147) (m:=9) (j:=429)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=420) (b:=2727) (by decide) tested3p10 survey3p10atp2727 v)
      (apply_pane (h:=17350000) (g:=3) (k:=10) (n:=9) (b:=3147) (by decide) tested3p10 survey3p10atp3147 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p10 (X : Verdict) (v : ∀ y ∈ hit3p10, X y.1 y.2.1 y.2.2) : Strip 17350000 3 10 1 X :=
  of_pane (span3p10j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset3p10
