import BriarSieve
namespace A366724.Briar

def stored1p10 : List Ark.Mod := [
 ⟨5,3,0x1f223ed⟩,
 ⟨7,2,0x17e9e78ecb18c⟩,
 ⟨11,10,0x1e5f5ebb96a4b5ad9bfb8f9c755062d⟩,
 ⟨13,11,0x4a506d80754cd8ec8d57de125b4f2bf75b5d01e0b9⟩,
 ⟨17,8,0xbb3cee3ecf6e4cf6e7dee7678807a9cad1f34dc5e37833a397c7783bc6c7e69b43941ea0⟩,
 ⟨19,3,0x1ae521fac7fb00fedbafd83983cb983c8cde1492858b56ce8386e948786cf509648b7d58a4026be6c4f2f196478⟩,
 ⟨23,18,0x286a742b50284fad0e39cfa19e2f72e2588bd0cf91d06e94d2a10c7f33f57970c3541fa3926bf916133986936670953034e68c2b56f6bc01db0c0565c9009e307f5c⟩,
 ⟨29,10,0x7592ab59964efb992cfaf068349b1d14be6202baedefdee14243e8b77fa1eeb23e00a6aae1fc5b04094df38dc29628ba0818363a20d091c60e96f055912ae54680baa6d5fbf4d1ab35eb42d770aece97ca9f2dfc80caf7ffe41b620462b8b0bb7434439d8a41dbc053⟩,
 ⟨31,1,0xbc620e6b72fc2d7fa0383208c84bb86777992e4b33bbcbc34412e21e3a713732005925a6e5485fd21af4b26fcde9a3a482b2384205dfb8c23ee636d784c83b737525bd8a79ae3788acd3573fa34aad40a765052fde0f8a389df0cdb371b206fdcde14939d502c06c638c008740303770a94977ec50186f0⟩,
 ⟨37,22,0x99686434cf7cdcaa5f5d418b65173d29044bf19fd386fe76cc5dec8de7833813185b8f48e72b08d90a701eeb4783d4d030c8ff48516ddeb315b289d3ced478e7aa22ae0898f26594e020ac508631554d0ef70b5121d9ea315f3924338fad0c45ed4195e5806b47d004da27513fd77232e5fed8cdcac951e46e2ff5e91797b62cd29d4423c5a373ff0549554dbc57f1e18fa0957235fe6ac07c94f1060effa1f9f85e700db50276089361ab⟩,
 ⟨41,9,0x1943a720c134fa9370cd219a86a5958a621767ef6072bbd084eb1c7a20109ccd31ddbadee66d7331f36e715eeffc83ec8e402f23bbaf5387e3ad432e5a1dbb93bb599a876c390510d087884bd765b46dee7229c6d0003fbf38062ecc32e917100363a3d16a53e884eff8453316bd16ca69fc24f9053050cb41e21f11a070bbf2d0b58bfc9f9f5c84e3a1f2989b86c3f98e4567d3fbe386e6c6e2cce2313117557d780d4c8261a556ba84537103fca48d21600796a3eabedbe4ae31933eb346f25e730664d9653719ace0ad41cde0e81b7f18d⟩,
 ⟨43,39,0xdbe01a30a90e0ebc77105d4bbf48ea95db1b199a4d4e6fb212d0b71fd38fc27ebde85f93b3ebcb9d81f7da1f97db8284d44f81d54f2eb21dc2b295f7116b3ffc9b94634e5a8edf5c0751b013f6248e3d15c1ef34cab6341058e2c65d8221195125bdc16351bc7d3f1c23d389b3611cf96952540fd826f6a8db69f96c8636476bd3511ce5e45500c96bf0558bf65f70030c8afb85a775777d96ca44a380d02cbc2ad186cededf252bf7be119af73a6bfd02588ad30c249f3c90e8bf58ec3835e8c38fd23aa56a5ca43d4ba688e4daf80da43294aea0630da0013eb8c2b34dc6f5dae9cfd456b5cf⟩,
 ⟨47,25,0x7f177ed08533bfb9871cc97d607546799e261582ad0511d991642517f5aa8d0e73dac64f7ca1a8d93a5d06892fc2d07cc2c16c249e8b2575b8fcdeb4f688282439d1458aa33024340822afaa6f088e7d71965af7e4a40dcef00a6a61301ddb04fe57797e8f2b4c94a02fa996b0abf0d3c9dca9c1ce67f57204784f957feb41d52399c3bbcd69f8a387d086b21146318d301b72096632ad6896b1a8d88de04f68d1cfd6bb732bfaa382cae4faafb72ed337505b92c7575c5baed144b9f0b9665276ec1d678e4159c6f0f4bc4e93e0c17b42bfdbd55aa269f3e374ad6851ca113aad48ef386590a4ec22c9ba528b3ec38df2848055c9b6859685886b6d10af7c0791c0d121a56d53b23d7895590db91ef3cb8955af⟩,
 ⟨53,5,0x12f32be52e9d2fe967b556e9ed27f27d70e07a7afa87821388d03b7c4fbab311a10c571a84c56469981f837ddeecca305687637c51d14073c9ec657cfbd26bf74908bc091d122c1ff6729052df89877b5cbdcadd5e5d3cc547af1f06c8477bf9d38f9c340b304feb3fdbc1a3ee40d307f3a7808e84199ebc8d902c859b0636cfceca3cb2aacf680049dfd64b6273d2d6e11f48659d473e2100cfdda989d1f5042157f90046a33a761200db318e70eed9f72715f5ddd979cce69818b8a3ec6e16a4aee82ea3a6701a4b823027b82e3d7b317b893ea67b444af52db823ca15dd4bf7ba804f7b92b473fe64494b32926aea8c60a04f46682f4d9cc9c68e2604c7a9cc20e6a969aa74b4458112bc8b9dde0437ce3eb429f3aae1f675d7ba599bd662a7513ae93efcd0984a63dae8561336905c73bae494dad6b6ca003fafc2fc8a4725cba04165552d354e9688b5cec7a378761a2227f536e3b3f7a2b4512e34fdb⟩,
 ⟨59,24,0xdacccda4a6cb3ba98b13dd74961ffa54514ecdedd0ccaede4bafb716edf5cfbd9a5cefa40e5cfe7789b7d3387c62426ac78b5696b664d8f14c5bbd544e6dc727d97c220546cbb6b27fa52b1f5df4669abb78792d3c9b2c11fcc7e0c93af9bfb2a60f8bd8f140b924d790c5fef2f3b516ea4ef3e0c239ae08028ed6d11420268a76cf85cc01fee2f5eae1fedc9a38f500278538e0a8eaf8981cfed8efbd5317a3513ad6cc9b1e298b766352e87377fe3be9cc71879d95950e1bc1d8506e9718d708eb78c2291d7c5d5fb58833af4670056125b988cf795ddfd7692fe118dc953cbaa9da09ee1bab679eb89d9fe2f8d60a38aa1327e9f489ac38f9c1bee669f3d187c9a765b5588b3e053a312f635a7296eeb169f6be0dbbdfd82397e6e36b5b3ef73b86b41c804c15c6b7b34e6c0b842e5285bea6a40f2a16fd08a0bb78ccce9b305be66d9ab37886a572b58fc652a7a9185b2b5e55bd74ad793f82a568e7e5ee2517bf0611b516ea4d45d352554747fe71fcf6903df50ac3f719236e51b95fdda1e88fe4b015058caf76656311fbbcf8308da8b752798da7e6df96a7b57bb34aaf7cfa66963910487d159a37dadd92e8bc5fe⟩,
 ⟨61,21,0x1859e742599ffd463dc08c1bd55ecce1acbb0617cf45b82dd7ae252b73fee09de7fc35a341dddd4ca2ce9bb212f4170fea0ead7bcc90c775ab929ccdbc43ba4cb0645ee1e5fe4821463d56ebeb0324ae4eab099cabe85d872371eee4ec708794575f956a369ba43cacfe522bbc2a624695b13988e2bccd343145b056571f3ccef6ddd90f3ca0bf075c34269eebe7e376a7582ca4c244e7d607fd388248d273a732126878f1cd9aa798d17c80fbe539610af403d3987582aff2353417f7db72fb762597d0f47b4841727c3afd8ddb3e363ef6b4be8897d728662f74ecf88d845195a4cb42aab9eed9dd13d573ab20a64b7b3fcf8fa8591503138717eb0314322700eb394c1df884f45e68205bc3373b972a239d3a0dd54c5cd66355ba8454504582c4e5e7ab5b36a19a50acb4fc3db84e049e56e4d2813cd7f36561fd81e5faaf7e90627948b0027a2b746618a6681c51a685290b3dab83da36354b8083135feac97419eefa4967a1ef7d9b3cb467881294152acaf76666cae4f4c3bf1d25a9055e270c314696d60466e14930db2965427f47a18897b1df018f158e25f38c20c368a4693e4e890c77a9e20d1c243edde6e588c1cd1ed93a869d2add5a2c62b3fe0d1659e0315167517c5d1bd3676df36b364⟩,
 ⟨67,44,0x4948a0f775f31faa85766e4c8af48e8edd81439ad94c7afcc0da39aaba7aead6b40e42f658d950f621135de6af329fd2697c4f018b8caf98c2894351df2e6e07e5e0b927d6bf65eb90da9789d6c0c09582ec4caef1dee81730915d5fecaac93497c1f4b79caa792fd0b4979f333e8b0e9ebc4e9d746ebb4ed2b7193198feeb7e92532e1d3e16b0480a417d1fe65faa3018f8e85cc10e196001c4a7c6d9e55bbc1f15753b6dd07386ac52a5a8ad634cd2e3ae788ea1fbbe97611d6d238504648aa6220f768f5773b2a4147f6b0c6555cc8b75f7279f9227c13eb95b86d65cb47468392c1bf0929634c024d8355363f1d24b58338efcefbbe841154a7367e9afaf542dc2942ffaa684776b9c0b4c3c78844bcc9d777f8839ef875c1bef6198c87e828a294eb532bd7cea33cb8bdb44b2080aaf4f793d637f4a7fce081c4d2852ccdbed3580b3eb7d841f9dd7a9c5288c737fff06c53faa626295babdb6503109df3ccfe8f9a455fd9bc57e29c35747d2e9dba3567bf6e59ac4a8a9c736234b6542c560efd271aac00b37894d5bf7df15d1afe95ff5b8f0058164f9186d94e45967ae6ff8439956af0af27bfeb96fe80dd41b307d2665bffc428796e0d0ecac041c98b490ef51050360386cef595c44df896f74a5e18bd747a102fd50529f80e02d4b985eaaceab632bde6719bff66cd728545159d1148294e0e960c4f22c22aa541f7ce409ad7f1074185049c6c86ba5780f961758f7c9a398955c60d45cf7708cd656cffa37b17099af064277d1a526ede⟩,
 ⟨71,20,0x151dea17eba38a3fb6c6b7b2e9238fe6d03acba8721621db0540d563e6d05c402d1ff53bf81164729716b1f9744daa0f682454cd572783069b158d3c195228afab8c596600ea627c52912a287eeb3e29cd401e9b08cf515239282d4c71ebafbe99d35859f882d06ec5d2c3bf2f8e9d1c6a15f8fbed73cbb76d855a8f93188ed8561c960f1232d64cf24a446278e109143cdd4a1957c2c993f571f6fd8b0c23458a0dab4afe29ece8c196d42c17ff83b4d5c5f8312fa04a5016dee2fb028796d8899972fce7095b9a1ff9686be56e5058657e2387454a4bffb4fd6cd4334d9e9df1f408d300426839c98d2dd3416c83c8e3d5ef976c6e6669c27d76351511c7717dcc61a4c6958867a6547c7b11945f5ded27ee3c75a776e8b396229a078c55ab9c398256f9bea0f942f40d6894c32252c921f8f9eef749ab168ac740f02de12f7f9bedb0a452b82a47a19f1dfbe1a4e2837a34e9186f18d9f4d52c642b3dd0e74821fcafb89ce4bea94c5eb3ed85b0d9997157a9a2d6ad58344845d32df9795d2142798cc8175d76bc17cc8221d827bc7bf1825008da1a77af4e2adeaae87982ffe24bd176f377d20f74b8073830f3fcc2f3fcb39d437ad4b96d78fa2b66e98863249d92d2fd3c9b299c3be720153d0300655db66088eb8ee5f53376f3398f45cd94bd9dfcabed54e4b0d94febd67b69d7fe187494b77ba79cbd089976b03d7937e18b1b78fbea6485b8f4edded54aae35e53399fb5075da513803fd0e69b4aef4611629914a3d41fc514eebca63a7e224b104e5f3c108b6f4e4070a89c1b831a35775c8918a88604d926b453e9cd8a12cb7f6ed365f39c78f27ca42e62fecee4797d1899bba656aeef53dc35d57687a06acedd518ef2⟩,
 ⟨73,16,0xfed1c9156d880be7133aacd5fc7820f9d284657a01a7d6d3ebda71b4d2fd82443ac275346caf1ddfcbe84af5b3aa7c1bea3884e220ad1435e1305241d3347c396a337cfcecbc803b82915d3b0414d5a97ae64ef59fda968b58baec8ebc51eeec78d74ca24733e8f5df0164738a3a13c85c689affac8beb98d2c63d472a80273e77bb8f6844a5986d1cd799481303e08519f076653c13665fd4d08af2a2bafba77e9ee508abbfaf114c1714113ea508b60f20a753aa1fcbad0a9e6aba304732654f904c72db5837f257d446c68e1ca08810d54fd41f730e696fd66ac92c8151d7a01d9bc291e5b1e90b812d5051b0b4a96532316642614d61eb1afa997f16fd9b93601543cfbfc2572256d3074bd866bf9028332b2ca4e347a84db6cfd6f2ffa669a5932a86f6ae80d0f628185c63694af0e8faf453e264c3e1fa454483c5a3644ec3c509d417a9172ddb9f7a141db2548ae76d96e3e0e369827a009cd488c099f5bf288c3b9e9ab4625b21fb958d7c129f822023c0c52fff789c0d3d8360f5db652a3d3a10d8bdb01e6091b3332e7c70cfeb71f81804ddce82b332b5763c247318d60b8791c92326d9899fc0192a5bdf1beae3c0b8f50b5088856854d8c6c5ede2020a2c6b07c8ed96524241cb454ea4165fc64239dc656beb38f0d95f8593fe5644fec40c38e0f94a6312ca3b82f8205fcb6ce4bbc552b858d36f12a9985cf07b722aa8517d23efb90fd6b9079de3010ea1f2b017a51d280d25eb1c386a2d8dd3caceca0dc63cf96697095c1c6d77bc03f7dfb53b1d7349ac5f5fe9fed9141e844f4afc1b55fbd41007290154da52e6e53c0bdadc9255c56eb827cddf08eb4f9ac07b7c10a3afa1d0e59cd26e9477a463c2dfe7b743397b72c1c1a4b3cfb53f44f7dcd17c83804e102d670f2ab71ad0ffc6d62746545bb2085⟩,
 ⟨79,42,0x164d67793d8199490806b93500d287263ced6f2e4788704d0b774340bf810a9e1233df04ca38a02cf163daeb39bf833719d39d7b51aba0bdf9aa7620bf3f23ec97cc977766f63b8d8e4e23ba065b3f4e4c2d0279d5461bf4bccd42c5e81a433829790b467e60261c20af7893cb10afedd5b099b4c02da1d26663cb1ffdcd951b937ce28133eb9c8a9a91184dfe4541fc1825fa4707d47ff0aee2e7396ec02efbc6a320b28ec0eb3520444c8e332bfcda059de790d640ccf2e1ab32f44d765902655b9dd5c30d99d086ba977c8b679dddafdab4e68eb6430c48bcc7d643ab2d85ec74c1b36ab375d2bc0fc0596746288f7e417e9fb666b78680caf8252a598f8cedbec7b809ff3aad27599cd62ffdb86e597dc7bc52801e549057ac8bca1ccb140ecb3a44874c4974d42e6d9626038a11a7f6914f26d1475630b5d6ade10ebc090d7f2a92f5a3ce759441afc1aafbde29e0ee95b9e40a3b9bfb6717aa3e7389b2cb72efab6f82a626c2ba71565f0bba65eb33040318259f35ece9bf97d2e245943dca6ce9fef7d667e4761189c1a209b8d90cb53e75b0b7dc3b4c6d41b66a92b68be0dd1bd3635d4c0d36a2a395237ff426c3c6caad5c48259ab18faa0d45f313fdcba00f0afe11ec128ee5586a5bd465f0ffc47ea5946a995bfabd147bf1c1d5681af9d5b2737cc5f5b3be176ddb19d9c8ce0b17ada85cbec4693d9e1f2963edcacaf383b0cbb377509fa1844241f9e035f161438cc41e5e48d645f9a582c45013a0555ead312bb04b072d54abe0776c903394deb192053ed91f6819452f435cbff725c51afdbdd4246f35fd9b477ea2d33910f9ea7b1262c6dc012a6d008c9d5b9067b5593d1484c299c4b22a7e0aaafb41ffd64970e4ceb0aa0e75c0e5785e9346be6655af2e9b4a740f5bb80d91f26ffdf7bd8cbb6d12048c5bb7a42cfb6ad81d8bbc2640a9fae1d887665cc18d36a9eefc8bfd402c03310f1ee67fb95f19c3cb5fc92bfbcaa61bf4bcdc985a04f3aaa4d129deab827665d22aac7872423deff2d8413e66bab6f66837ad53a877e755186fd2f3726168118e9022148f64ba54b11d3e759383441371b2196⟩,
 ⟨83,13,0x2dd4286f8dc3709795c803b12f19fddeb5a7c11b6c9b61a747778aa4bacc809734899bf5cc456edf3f67685bb6b031594e0fbd368d4f04c67d3714bc91ee7e94c785b4f21b25eeb4bb9705f12eb9670c9cd4aa4c208a1038cef073dabd59e336f9efddac5a44825a9f33095c5f9cdac37a3d0fded6fdfa30a215b1026681b9c5480cd9b96e273cde146fe17c49f453443ecbb2fd7065e8808caeeb0a7186bfc5e34ab2603868d80cefdebcd54a26af2ae442e4271812384a39d5ab94414669558b06c0d76f6d5d73cc70bb39d76f35849034d7ca5420a39ed934f7c94bc614addc5e9ef14039ea5d2f599753cdc3db27a8b7051ba8db6e81311631fdaf03492a9d6313f03915aec1d9b8ed76dcdde49a5d4522f167edb57221fd4cee888b09c95dd74c66be8a906b685074cb54b746105545a1e2d89554ecec44e0d151502bbad038691071a108f78749274552568a788f2ea964e577bfaba2d374d988ee55486c679bbdba80eea1772fa447377f6f7e96dc1689d0299c43c901863fac51b8980b59b1a564a06d182469237dce79fa50bb999ea60dd374323a7086326038604d245000a876e8bfd9439eae3b9dfa994b1b6f0c0048076441cc2ba938c84f52e586cbd8c6cb86f5edd91053e20575ffec018133195119a5caccf9c752209edc4e6eefc27bdcb09244a8cb806bace4c9fa4b22c638ae85411e1a51113ece180b90ee228df4893336fc613609085b3e87f7f528b0b2d802b8c18f96907d690977a79bce52149506ae9817bdc288f24c82b3f3de34767a2689e78fe6c2db53d1aa6003eba83f2651a61b4d5509a41106ce84b88f1dade86dddd53497317e5c4259fc324de1f2861908aac1e3ce2895abed9745dd5cbe18240f3ff93afcf191cfc5dc5946f5081161269a1ef1c234ab0a6812fd56a633f146f8d05d12c5d9ae4ebc78a0e0271b406eb1b368e1f26253898d66aacfc006b45316f7ea509e5a076bb4a7e520c7d74994b91648380437c0d24aa758c4f8b18fed1cbc83fe5c9013c025cec89b009be53d01e4f6b082c1b813702a943ba18454d940318d4e38d14327c9ac142937ae39e4692ffd348307828fbcf837bb5c193925475bc6d3bc3a9bce9b9830f4040f9aa435d13d92e1cfa6008eb5182855776e9ea86f45a67718bbe0f60aefe9f5c4f838ea238c644d40954153bd523288bbb4a6e56011bbbce93d⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p10i0 : (stored1p10.take 14).all (genuine 32 10)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p10i1 : ((stored1p10.drop 14).take 3).all (genuine 32 10)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p10i2 : ((stored1p10.drop 17).take 2).all (genuine 32 10)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p10i3 : (stored1p10.drop 19).all (genuine 32 10)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p10 : Valid 32 10 stored1p10 :=
  convert ((combine (n:=14) portion1p10i0 (combine (n:=3) portion1p10i1 (combine (n:=2) portion1p10i2 portion1p10i3))))

def hit1p10 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn1517 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn1097 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-1097) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn1037 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-1037) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn981 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-981) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn925 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-925) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn869 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-869) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn813 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-813) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn757 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-757) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn701 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-701) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn645 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-645) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn589 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-589) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn533 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-533) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn477 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-477) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn421 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-421) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn365 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-365) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn309 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-309) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn253 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-253) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn197 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-197) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn141 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-141) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn85 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-85) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atn29 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) (-29) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp27 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 27 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp83 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 83 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp139 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 139 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp195 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 195 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp251 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 251 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp307 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 307 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp363 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 363 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp419 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 419 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp475 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 475 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp531 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 531 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp587 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 587 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp643 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 643 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp699 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 699 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp755 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 755 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp811 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 811 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p10atp1231 : Ark.batch (row 8340000 1 10 hit1p10 stored1p10) 1231 287=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p10j0 (X : Verdict) (v : ∀ y ∈ hit1p10, X y.1 y.2.1 y.2.2) : Pane 8340000 1 10 (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1376) (r₀:=(-141)) (m:=1659) (j:=3035)
      (stitch (l:=(-1517)) (n:=872) (r₀:=(-645)) (m:=504) (j:=1376)
      (stitch (l:=(-1517)) (n:=592) (r₀:=(-925)) (m:=280) (j:=872)
      (stitch (l:=(-1517)) (n:=480) (r₀:=(-1037)) (m:=112) (j:=592)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=60) (j:=480)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=420) (b:=(-1517)) (by decide) tested1p10 survey1p10atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=60) (b:=(-1097)) (by decide) tested1p10 survey1p10atn1097 v) (by decide) (by decide))
      (stitch (l:=(-1037)) (n:=56) (r₀:=(-981)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-1037)) (by decide) tested1p10 survey1p10atn1037 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-981)) (by decide) tested1p10 survey1p10atn981 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-925)) (n:=112) (r₀:=(-813)) (m:=168) (j:=280)
      (stitch (l:=(-925)) (n:=56) (r₀:=(-869)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-925)) (by decide) tested1p10 survey1p10atn925 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-869)) (by decide) tested1p10 survey1p10atn869 v) (by decide) (by decide))
      (stitch (l:=(-813)) (n:=56) (r₀:=(-757)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-813)) (by decide) tested1p10 survey1p10atn813 v)
      (stitch (l:=(-757)) (n:=56) (r₀:=(-701)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-757)) (by decide) tested1p10 survey1p10atn757 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-701)) (by decide) tested1p10 survey1p10atn701 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-645)) (n:=224) (r₀:=(-421)) (m:=280) (j:=504)
      (stitch (l:=(-645)) (n:=112) (r₀:=(-533)) (m:=112) (j:=224)
      (stitch (l:=(-645)) (n:=56) (r₀:=(-589)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-645)) (by decide) tested1p10 survey1p10atn645 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-589)) (by decide) tested1p10 survey1p10atn589 v) (by decide) (by decide))
      (stitch (l:=(-533)) (n:=56) (r₀:=(-477)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-533)) (by decide) tested1p10 survey1p10atn533 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-477)) (by decide) tested1p10 survey1p10atn477 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-421)) (n:=112) (r₀:=(-309)) (m:=168) (j:=280)
      (stitch (l:=(-421)) (n:=56) (r₀:=(-365)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-421)) (by decide) tested1p10 survey1p10atn421 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-365)) (by decide) tested1p10 survey1p10atn365 v) (by decide) (by decide))
      (stitch (l:=(-309)) (n:=56) (r₀:=(-253)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-309)) (by decide) tested1p10 survey1p10atn309 v)
      (stitch (l:=(-253)) (n:=56) (r₀:=(-197)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-253)) (by decide) tested1p10 survey1p10atn253 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-197)) (by decide) tested1p10 survey1p10atn197 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-141)) (n:=504) (r₀:=363) (m:=1155) (j:=1659)
      (stitch (l:=(-141)) (n:=224) (r₀:=83) (m:=280) (j:=504)
      (stitch (l:=(-141)) (n:=112) (r₀:=(-29)) (m:=112) (j:=224)
      (stitch (l:=(-141)) (n:=56) (r₀:=(-85)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-141)) (by decide) tested1p10 survey1p10atn141 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-85)) (by decide) tested1p10 survey1p10atn85 v) (by decide) (by decide))
      (stitch (l:=(-29)) (n:=56) (r₀:=27) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=(-29)) (by decide) tested1p10 survey1p10atn29 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=27) (by decide) tested1p10 survey1p10atp27 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=83) (n:=112) (r₀:=195) (m:=168) (j:=280)
      (stitch (l:=83) (n:=56) (r₀:=139) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=83) (by decide) tested1p10 survey1p10atp83 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=139) (by decide) tested1p10 survey1p10atp139 v) (by decide) (by decide))
      (stitch (l:=195) (n:=56) (r₀:=251) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=195) (by decide) tested1p10 survey1p10atp195 v)
      (stitch (l:=251) (n:=56) (r₀:=307) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=251) (by decide) tested1p10 survey1p10atp251 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=307) (by decide) tested1p10 survey1p10atp307 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=363) (n:=280) (r₀:=643) (m:=875) (j:=1155)
      (stitch (l:=363) (n:=112) (r₀:=475) (m:=168) (j:=280)
      (stitch (l:=363) (n:=56) (r₀:=419) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=363) (by decide) tested1p10 survey1p10atp363 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=419) (by decide) tested1p10 survey1p10atp419 v) (by decide) (by decide))
      (stitch (l:=475) (n:=56) (r₀:=531) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=475) (by decide) tested1p10 survey1p10atp475 v)
      (stitch (l:=531) (n:=56) (r₀:=587) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=531) (by decide) tested1p10 survey1p10atp531 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=587) (by decide) tested1p10 survey1p10atp587 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=643) (n:=112) (r₀:=755) (m:=763) (j:=875)
      (stitch (l:=643) (n:=56) (r₀:=699) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=643) (by decide) tested1p10 survey1p10atp643 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=699) (by decide) tested1p10 survey1p10atp699 v) (by decide) (by decide))
      (stitch (l:=755) (n:=56) (r₀:=811) (m:=707) (j:=763)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=56) (b:=755) (by decide) tested1p10 survey1p10atp755 v)
      (stitch (l:=811) (n:=420) (r₀:=1231) (m:=287) (j:=707)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=420) (b:=811) (by decide) tested1p10 survey1p10atp811 v)
      (apply_pane (h:=8340000) (g:=1) (k:=10) (n:=287) (b:=1231) (by decide) tested1p10 survey1p10atp1231 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p10 (X : Verdict) (v : ∀ y ∈ hit1p10, X y.1 y.2.1 y.2.2) : Strip 8340000 1 10 1 X :=
  of_pane (span1p10j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1p10
