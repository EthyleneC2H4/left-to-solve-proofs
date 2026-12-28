import HazelSieve
namespace A366724.Rowan.Hazel

def stored16n2 : List Ark.Mod := [
 ⟨5,3,0xdeed77⟩,
 ⟨7,2,0xfdbfd35b131f⟩,
 ⟨11,10,0xdc796db8e2db71c597eb8eadf7145b⟩,
 ⟨13,11,0x1d2430bdf4ff7021467418e34daf885018d408aab63⟩,
 ⟨17,8,0x163fa5a0f7b919d1c1f742954c6afb9eab9330c7ff36de995362fa38be8d5fbd0697c687⟩,
 ⟨19,3,0xe7d335da1babc86036ff89e457445d839621389af768772462bf20999f91780a26bc8c02c33686cf7c31e13db7⟩,
 ⟨23,18,0xc1052a6f6683788ab1646e4dee0850c7f3442c37d7ea562f01c13ed2f157709abedd5da4886500c4cf3ad9c66e78d8e80d6fc23fe11d62784801db1835511c713254⟩,
 ⟨29,10,0x1715b30d80f3fe4674c7e6e88342c614df2fbe2875d21feb2d46776d754a5965e62aaa59f248b1b3efab1d3a467544392c16068d888bd0021fb2a9f3dafbdd28a0caee3ff6505a8f97c033ed16febc8ece1a5870bb7435cff7eaa1f9f32cd0f2b2fcfcc08f8fb43e9cf⟩,
 ⟨31,1,0x1c577cef98b8e5ec566edbf3c93c715575874b2b793ef5a5f36f4539c99d5d90e7f4ccf0a719276fd1d9a2680f87f48084e1b4dddfb9071263bf1777f2f9019289dd7b25a7ab65a572d7fe05c50a352bf75f7243a8f38cb50242f50ba99376f802b53b77d90dd8b58381e647e9421aa508529130ff9e67eb0⟩,
 ⟨37,22,0xe7e7b109c00914abcbf2dcd7b71ea65d7c3c3088530c0fa2cdc729ba630a9e053d2c6c58559a2b75d5e65d31f26960546557209c6b47febc605423ee3d8c026b1e96362c2ad60952c04d444dbc2aebc28688526fa60886b32f67df3197e1ae57d23b59901ec71afce355b05460483710acca33abf13569d3bc4f5b98a88fd810dd067ca7330e1f7330655e6afd0e04385ae87ef300f83ce36c3823175c3508ae629a1b0ee1fc5118025cf9⟩,
 ⟨41,9,0x1eaf3b56c774d4dfd8bde24d1bed320699f0575cc3b1374146110338343d52def6dd2bb09c42bb2dcfda7d643e56f22ebb5df8f4753be5f34dbaf7f7aec1be998413582d7eebf03f82b50f37d9ec7df01459b1f7c05166d55e6971404568f71e6068efa4493b980e3dda7222244278e8fc80049f55f2556b6019f223b0fac6fe79a078da4d566fb382b5272cc6bee2f176271e610564a04cb7d89115d24ba89aa6b0a2ded9b2172e0309728d0ba2c86efdafd916b8fb891f77f5a01b35b1493abba8f6dd197e548bdd6adb024ec83bbece0ad⟩,
 ⟨43,39,0x11fe817294589b3a29386e9526c2896b57672f1632269b6f8400e02be8f275ed59d0ae6e7b0d7aafbb1578fbc809611549060d14931e28384e9e8cec650ab2cd2bb9dc2e9e4dc8fd3d4f567e076080be278d9ff4c505f88ebf83dd4608d6caf7c5cd554315877ee3402a421b61607f6fd4cfcd7c7ee305b9d018a6e837d27d36db8aef782ef8e068cfe6dd5fb8c28a4a6c16e5202c4a6a2122d2dba8d764b120a5c244f42bdef2bf31f89b42563765321c5376f337a0d98e643450eb6a6c09817d0e023cde7d58da3a84be3ede1b675a09354590e5323a6b63381bda596f91338c876b8171502d2⟩,
 ⟨47,25,0x1244c2de7cbf5d4dc9b93f70ac1b93da26ddb05c81eb5c5d050487ad3da23aeef1d0e3ee242c73fcc6a850c0901fa664c1526aa94a3f7e0fc3111b690e192af340cfc19666666537d741d715102d27d6b2510966c50e617ef4fd8b1d32e6ebe99c49a2173f3ea95acadb8071c67db281cc131b402d588fe39a72e3b886a364ee7be79b005fdde7f0e5b6ce795feb7f30b6ae6d042ccf468c9a9ce1e40c4b8a3b6df548f12502452818e9dab246e984a649a76872233164d8fceb0aa563f1ad52d3612688e550264d6015cc3af306fdaaf54d08d27c079254bb08bbaea12ee1a133fabe6726329ee405968cb5dad8fcc4f5c922524585d1c16611db4d143c9cedf7a841d7d6710f4b0993218f53ee61867cf1ede45⟩,
 ⟨53,5,0x1b24363e572ee7b695ea445bcc1c7019e22f5161d4901da5539f327d9d75ee9665c74969bfb56cd621ad526f4c07a817bc42089d5522a13eeb5f9ca1aebae2afc2e36debba90d9bca77bea0f1000809b4300f931c63fd0d17f1c16f1118de97d395dcda92ba8406be1c54c870ceb63e5e6c5c2c182a2e9a620de385420a5e67784e70b7c5291f438d7e9d8bf58e17c4b46e59de139c2df14cd833bcbbc361d8098b2b6aedefa32a0ff4a3729cbe4ca20d35b2db0a39a988618291619fc19604ef39909b12e6e01aac59bfb2b6e64eed9f72715f3928216f4748688f19aede0724b401df85153f5cf519abbe47d0858558a10ce08ca3f74ec19dfda50ce7da2b5abc3d9d56faf92d037a5d8ed33cecd60b12cbe6ac8e2af286e19b85a89eaec75d3eb38e60c73c3283e10ce9ebfe4fae1c0998da106b57535e4d3954872b0b85a4fd99f1b1fd53d1e26dedacda76f484edc7e8302c17804fd3d2553fc42233a3⟩,
 ⟨59,24,0x6755c9711c2e1ecde6cd32b30ac35135916068cb8f9d87bd872177e5e2e687fe796fc622a4cb5dc7e8e9f8dc4de8c35d69e54cd3e52064d83cdd1dc8900701fc7fda4c1786f8750002dd86f219f2a704de3bbb5429229a7818b0057a3f6cba1c3ea93128582999380e95ae6562a9de2b3d4b661d77ec47dd92dfdb43fe44bb8097bb6638eea4ef3e0c236a20d87b796a74048ea432dbbfed1f5a4f6a7d1ecc24cf5c9d807d3f87afc57fe73c6553029ca218af23156ca33fbcab9cb163feb265a58d5af067cdbd25a69574eea3369677edacdcab5f1aaf34b42b26f386f034b82bc46dcb3e1064b3389aaf037abd13df94b56f0a795e8ca21be3c2ef6f67982954014bd5102668d49c8b3ed3e716a0702bfe3f7f5238383bb2e98c9030e8d5e15ff863b130574f29df8cecece8a4798e69cfbd7bf36560c77cfbfa628a850230eaa2abd69b0aa6537a53ad5c14df72c09285f127860137c049d3eea12e678d56df0b0f88fff0d8b072d621b6048cad2a6d9c2fa589e0d2f7c31fe7b662f9db0102be57782a1b248d7878ab81ca4f97fcd7bcd30e269c180245a613dd83f573ce2d249ffb462b57ed496e1ecdbac445bdd402a⟩,
 ⟨61,21,0x12134320c9f8949714da3985926ecdc0b8342f68704ca7217d185241f1964db8f9232adbd46d5995b0ab6aea38bf78ae924ec51552666b4150cca08c4e313b71db372aa0f85f2fe9dff5880fd226cec1d82160bb05aeb39583efefea9b10346b3be76c88070f4f9dc277ff90da238c49b8fd315685aa31ae4d8e2f6827331e368fd04b2062310d7ddc4114d0cc26d913f02fdd41ff3469315568fb2fa1c7c9391d9176993cc47087f2b4f1d74275f3ac26133b5b1a00752c48d4833290f3cd6e0b36294e77bcfe65232713c7c5b49a3c0496a8046f5fa72fae35276196d161200cedeebfe94fc2f46ebfaa6952e03e5dec731992c2e2fd2eb2c7f29d663921232033ebf8fe3410ece1dfec82e4da44a0ff2091fb58c48be5a97b9bbfb49b727ce8a56c196ff5a60dc547654a031f55c3e0386b02c3b41f29907182eb8b0ffe0199c041ea6916329f26387f757bdab344c941711fedddc6d92991b8858fc0add04932ed1ac3a351111105f459a2fa1b628bda158e6efdf5a8408ebe7d891b7c7811a1ca569c4b3604af09a00a564d111065398c772f926e9e73bb162b4168769e9e4de489529456ee8fca2a6977c1ac5af3b8dac2e4cfef558ec53c13b9d94e344660ad2e30ebbe0b9384b8a1b7a697a3ca9⟩,
 ⟨67,44,0x1efda57a2bbea9836f7517216f2a1f09464488d5657d7431025b7e92532e1d3e1fdc57f849601d076b1d4f1c07966a890d44a6cd2d4158afc7976c2b4994d1166e3eb00ad65c3ed3d769ef3e6d3b9acb44645e38e92c05056fb6053152f6e1c3f06115bd182379271a82bf4a6dd7ff11b7faac836a03298f5f9176050e6bba4bed355ac39f2daf122cfaa30be24806f0e140da4c60658e6ad7aa35cb3597b7d908f187fe2a85f23f32645b2c0c1ba8885f4862c8d4db56d2f82a76bcd201f43108890d1111397cc8ceecec364ee314a482ab6f4dc1af1a41d3ac13eefc5d869f7d51a5de5d86e7cb47e6b7722874b59717d1297c1feda1626e91953c48b72b962408654e639d1b3a27895a0af38d27c5b15989bded387b6080700fd06f854b2edc95d4c392a5d463ce32779400f21bbf781b68b19880de52b7f5287ab66730a9b8fc5abc3cf892645c4fe12f85792689330af6165ecd93cfdfebdb2ccc98b684b3d86446cb6ad46b87f5698baf02476b64b7a9e7b19bc49b1ce868d87c9c28c548df1088ca924573f1355282c6813dc7a8227a33585ea5959b82987241fec9448c6c60bb596e88c55737eb9f1a9a947680e30e44c041c98b490ea1d970dc645d67bee2d060e2e8fd65e9bf9cbfb662b8b5f7d80867270aa4de0740a9b11ab372b3cefa5426e44cd402e7381be489d3052f01ab54fe16beb4cfcd0e99156286f011b2bf61a322e5ea7721c914a8164db7abdcbc9f8df76809842d7d992dd97a49830ccbbd2c6266a079998e985c6c3e124a5⟩,
 ⟨71,20,0x1f3b1145cc35438363b984b587ac9d768df16d2b40982d2479077b3e054b45bfaaee888552289c35d496945635c0f3543451ef9965ad96e212ec4e7d3a2b555f58bfc664827b4bf4d44a75179c76f32e40135279ccba99f297fd8325f7a280cec44b518c5ba1a2beaaf6fe194220c5c2bd6406d75cea0bdf602f0dd74a914cc418227452fa396404cb077e88febf997aac71efb6e16bca3a6319581b5eb6533d838c390ce5f824815870296840cd79edd650e5fd1095d07f7b1986592ee98f09a0013e96ac6b272e64fd4d01397e7c1094f854f5cf043a92b58187b1316dbc596912c2185d38b254d4de27c91a103fa6403a928cdd0da98ff3d8bbf5fabc8147a27c466f16aab7127b51e5e06a148bcbcbab231f129dc1df0a7262b9dc7aa798baee4608e4cd67e71184f04341fc86e8123ab37761ce88b860ad18a388fe4a91595e7f1d89554ecdf99726eacf96ef7d9d083a0ba5dd41c5be4c409d26ec4831c15916a39ec22acc818787482ba00f1b31915cd935ff30653bea6bff02a27179710e701da0a22151f26625b4ccde0e138c2f5ab1410bffdade7804fb0905b873387500a58ad12bebf9f5be3d506cc32f94973ffe4b9c6d1d9691bddb9a11f38bf0f7350369d4677ead3bc1b85818401accba62097fdc2d395e1677294f162c35fb7ebc72540fc2f6b2619226d6d9484f44d2a59b3431930bdb52143bfac37e9df8c34874d561186207c884770990927826685625744cb55add9c63cf235e1ea63847e5c8e60500be440aa36c28608573c92454098c335b2442749bb120c705645aaa72faad33c71afbe6dc51e381421e46dd5a05c89286fec03fc2c5e91feca1d76ad50bc8b7fc5622011adceafc13303874172a7ad00⟩,
 ⟨73,16,0x1e439e1327254cdb7a2245da3865615ee0544580ac41774331a993babf93591ff6fc581dc0cdbebc33be55c6f45da4bb00d1ba9bb04783abd5d4ba3afde5ec04a920ee04d7b10394f1e364eeba01e2304effcfe2df9522fad6b51d4d75d025aae397b94caac0462496904fce437a55fb29fcbeb8a64146f302e2b449b4d864e7b1b4841a3bba94962163c7bf140a5fc7ba16f4de90e71d9acb6d921d4c38b744822a077a8214568a4dddd07f5e3649025bc40a5b60455804e4e37e6bf4a6531111d6fe47c22f63e4933286d128161b73a3018a88fa288419561bbfb8ba63d8d93be9b8536e8aa1abffb9314f509ad6dd208682aab5c95583046ab16bd5884b5aa82669824f82b4c5e882b79bfd65fe5a95c5baa6aa3a931041d4d8a6cd498f9cb1bc7be54d585b80565a964b1f6f9232e4637dcf329dfab8d711d4a82db92f23921f2732ad99edefa8bbe646e655eefaa3343cd4e2ae4ba6fa201fbbf8af3dc1033e8826dc8c83cd0f0c729a76074f095af7971468c633b87aa1cce80ac4b135ec24e4621ee6755d7fa62314f6d0d8a2aa9f5553fecb7e7d602c393cd22b027c2af1b22044e325d40ef279f7823bb7edb0758321256825ac6f105eb809272af0aeb3ab7be1ba2f2772d3ef8b549f02df73759eb418c5dd7d47ad6f78ef558b8f2fdb521b74b89d589a994ea58031b2f288e6e40b335fa276d67247fad4c1d5a4bea6fec764e1b5339e9a4c233e99c3ef5b1bee7994effe48cb918f96c107ecc074ef688a1bc2867618d8900c782720549c28917e938ce4a8af830e9e8a001ed3a6071b9beae2eedc916a9f7c3f8a7a078fd1d9b78235164be07b8e50cf3f7df3dd504a38ca728fb2b71090a4c0ccae8640016568eb2f0a15f47667f5fe7190a1e8491b79ce7847c785ba706ae5880522febbce742fcdcd14c0dbc⟩,
 ⟨79,42,0x1d80a6d802875f7a11d45d48d1bff167385e0957fbe3855bf91a618ec62f76fd63297a0cbf99f13df2fec0f6cf632c597554397ecaf0946a71cae9d8d0a5406b6658db07ae44ed81ea6551b31a00758d1f91192f345891a0a9c4d026c80be2e700661f73b046c87ed1c0a5d116024c2d37ba7a18c90c149c55fd1e2327927ab1f524a433dc6e25e12035acd246ecd09378d817c14f826a18cff24e2f912c743eae9ec641d9f66dcb58e0cc3e3c2f731c6f2fcef870b139dbf9a4b95054858dfa92212ff34011f2b95d23af4154421c1c2d79bdfd51f17eab4b6ee2ade3eb4c949ba9db59eb2aa8bd9ffe52f93abf677557f4c22acb1be17f718e92317399361eb681ed9a5d3de434feeb66e564f95a3253cc4be8e18d9484b49d4d5237167d85c14649bee621d05c4df4af15a7fb88688b9df0eb2c6c39f5db76e8f9ec6c488873991eeee0561783b43bd2772cfd97aed3a67f0b638162e6877625e33ed5c1416b0d71c233615662e3b1258af110afe04eedef997fe24ad4f9be21c24a30353337e9391ad0c896dce501abed45bfe2faea0d5901147eeffbf9a26a325878e765b90f9e4611c1b11f68d29ee95edaefb2fd8903355303e693d467b51499795c83ab39c17af4ba04220f122cf1c0ebe7418fd4a995eab68500759dac39ea04403eb151e814c41dc7e6625c0fc1ec7e4c2f378202be3c15fdf0fc5c96571d155a8249a3ab2a79ea3ef93c51b48d6ba8b1d2eafd7a493a9c5bdf3891658ed1dfb09743eee123ffbb0040f93fed13e941ead260564edcbcae622d4df9e7af2220e2eb25b342f2dedaf6dadfb48fd2f50ca039d1362329fe3bff8402fa4b6edbb4343375eca4ae3558dada0fad4d6677b7b98ed7c30bc66d53b523639a1587741f22291594f158c87e35f6d387d147a8b7d222a829d06ce3c8033dfba43223a639db40a3bd7afcd68d7ed58d0fd92fa0d9427a260023cdc985a04f3aa8c37e979ed50f1acfa2175fda59b185539525fe1f4fa7a24c2752cc8e29ba23423cdd0335f801b86587031b92dc3b7328e8cf87f734d087b87c81806b317a7152cc26e4457b8f2ca77ca99a0b181880fd1a51b⟩,
 ⟨83,13,0x4b90f6f9fc18ed1136f341f2512be6e4f2e5e961f69e11c98fea12c242d031f6b57f34f91dd6fa17d15e4dd4cd6a9ef1ca20b2be627abddacbafec3f14c1fd7887f738f0b9ba0ca7ecfe83d33fc7d2c7a121177dc75ae50768ed27ed78e9193863a7fb8b3458fe2c6a1f6553c03fd6271a22669c03ec92326b47e9a4e0b20db5febab28ac104b39163347699321bf5d98373d61b32fd1525e5295f11fed8cdfaa3b2c4111b0b4a82a8e6754ae07b8bcfe66e4df06eead8ce3c07031fac5af1419fcc9931d32bf8dbd711a38c1bce91508ebf41a5cd5ddbcf8e66402868f4d42d1ea33323dc9c7e65e307940f46940bd855eb3bf2dcdf5254b0c42f9148d66c25f5bdc5f7bf438f91cbf39529c48d9db67697d3fdbc5a31d8d35cfe5ec393ccf015344b276900d30ad2aa0b49161c7afe4d82012cde0242b2dfd9e4d13b73f1696a0b7e6aae4b8c11fd39d2b66a5fd3554580dbd3672630655e928129ebf2b303974248ac0d62ce1109667596c4e5ae0132b7a1fe5ef6961a1f4050966c14341b25e97d329aa55d2833dba3a6c83ad8dc8b2ae00e68d1c3a18562e2f33e589769f5b99dde25b07c0c3655e3935167964384141517aa2eb1e692a8289dd44ba9c38fd557f6074ce77219a4c15d1da3e55d9fe616ac19479a0e3f8e7b1a8d514c3f4a9b7fb93c856ee41aba0e50e73ecbb42264fe9b3239cc78aaab529f269a45fd4a6b4f1ddef7a53d4048fb722dc80f06cd066c7279c5ecd2efa939898820d2659e6b62b4de2410193ea3550b914fd2c42e364bb2a2d726a0e42dda1b20a755b8f8387591e18b521bc566b154d149888f1021df4d1b6faff8f67f4cff4229a6faa1d4aa7b220316ca8d3501bec97519eab60dfed85caadcb37cc567afa49ee36fa46ff10065bf8b66dda5a6da113676927dffadcd728f2868d37f0741daefd268fd9f744eabf23b02a8dd1a9d4e6e38de42814e6e40acab38db5561c0e28e900a6f1e9f816ae8bd204d10ca6866e0a87ed92f34a19b512638f0ac9f2bdccfdf2fc6e8dd3474a6ae28098c36ec8d015ce165b2f18afe9f93c8b8288f9fa1a3a3a411226b2f57ef7806707007ab42e196284d85110f9d0d0ea7ab3927ba0c11a0fbaff134bbe4f521fe59521e4c8dc7e3789cfe50890877da558f31938eb862ff5a70a861efd24e1c47bba6034c46ef74fb6337da97472051c73199df7c92⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion16n2i0 : (stored16n2.take 14).all (genuine 32 (-32))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion16n2i1 : ((stored16n2.drop 14).take 3).all (genuine 32 (-32))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion16n2i2 : ((stored16n2.drop 17).take 2).all (genuine 32 (-32))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion16n2i3 : (stored16n2.drop 19).all (genuine 32 (-32))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested16n2 : Valid 32 (-32) stored16n2 :=
  convert ((combine (n:=14) portion16n2i0 (combine (n:=3) portion16n2i1 (combine (n:=2) portion16n2i2 portion16n2i3))))

def hit16n2 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn2636 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-2636) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn2216 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-2216) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn1796 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-1796) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn1376 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-1376) 319=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn1057 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-1057) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn1001 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-1001) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn945 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-945) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn889 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-889) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn833 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-833) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn777 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-777) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn721 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-721) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn665 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-665) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn609 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-609) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn553 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-553) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn497 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-497) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn441 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-441) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn385 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-385) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn329 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-329) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn273 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-273) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn217 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-217) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn161 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-161) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn105 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-105) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atn49 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) (-49) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp7 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 7 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp63 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 63 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp119 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 119 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp175 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 175 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp231 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 231 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp287 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 287 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp343 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 343 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp399 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 399 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp455 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 455 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp511 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 511 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp567 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 567 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp623 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 623 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp679 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 679 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp735 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 735 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp791 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 791 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp847 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 847 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp903 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 903 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp959 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 959 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp1015 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 1015 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp1071 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 1071 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp1491 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 1491 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp1911 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 1911 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey16n2atp2331 : Ark.batch (row 31620000 16 (-32) hit16n2 stored16n2) 2331 306=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span16n2j0 (X : Verdict) (v : ∀ y ∈ hit16n2, X y.1 y.2.1 y.2.2) : Pane 31620000 16 (-2) (-2636) 5273 X :=
  (stitch (l:=(-2636)) (n:=2643) (r₀:=7) (m:=2630) (j:=5273)
      (stitch (l:=(-2636)) (n:=1971) (r₀:=(-665)) (m:=672) (j:=2643)
      (stitch (l:=(-2636)) (n:=1635) (r₀:=(-1001)) (m:=336) (j:=1971)
      (stitch (l:=(-2636)) (n:=840) (r₀:=(-1796)) (m:=795) (j:=1635)
      (stitch (l:=(-2636)) (n:=420) (r₀:=(-2216)) (m:=420) (j:=840)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=420) (b:=(-2636)) (by decide) tested16n2 survey16n2atn2636 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=420) (b:=(-2216)) (by decide) tested16n2 survey16n2atn2216 v) (by decide) (by decide))
      (stitch (l:=(-1796)) (n:=420) (r₀:=(-1376)) (m:=375) (j:=795)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=420) (b:=(-1796)) (by decide) tested16n2 survey16n2atn1796 v)
      (stitch (l:=(-1376)) (n:=319) (r₀:=(-1057)) (m:=56) (j:=375)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=319) (b:=(-1376)) (by decide) tested16n2 survey16n2atn1376 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-1057)) (by decide) tested16n2 survey16n2atn1057 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1001)) (n:=168) (r₀:=(-833)) (m:=168) (j:=336)
      (stitch (l:=(-1001)) (n:=56) (r₀:=(-945)) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-1001)) (by decide) tested16n2 survey16n2atn1001 v)
      (stitch (l:=(-945)) (n:=56) (r₀:=(-889)) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-945)) (by decide) tested16n2 survey16n2atn945 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-889)) (by decide) tested16n2 survey16n2atn889 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-833)) (n:=56) (r₀:=(-777)) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-833)) (by decide) tested16n2 survey16n2atn833 v)
      (stitch (l:=(-777)) (n:=56) (r₀:=(-721)) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-777)) (by decide) tested16n2 survey16n2atn777 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-721)) (by decide) tested16n2 survey16n2atn721 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-665)) (n:=336) (r₀:=(-329)) (m:=336) (j:=672)
      (stitch (l:=(-665)) (n:=168) (r₀:=(-497)) (m:=168) (j:=336)
      (stitch (l:=(-665)) (n:=56) (r₀:=(-609)) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-665)) (by decide) tested16n2 survey16n2atn665 v)
      (stitch (l:=(-609)) (n:=56) (r₀:=(-553)) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-609)) (by decide) tested16n2 survey16n2atn609 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-553)) (by decide) tested16n2 survey16n2atn553 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-497)) (n:=56) (r₀:=(-441)) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-497)) (by decide) tested16n2 survey16n2atn497 v)
      (stitch (l:=(-441)) (n:=56) (r₀:=(-385)) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-441)) (by decide) tested16n2 survey16n2atn441 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-385)) (by decide) tested16n2 survey16n2atn385 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-329)) (n:=168) (r₀:=(-161)) (m:=168) (j:=336)
      (stitch (l:=(-329)) (n:=56) (r₀:=(-273)) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-329)) (by decide) tested16n2 survey16n2atn329 v)
      (stitch (l:=(-273)) (n:=56) (r₀:=(-217)) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-273)) (by decide) tested16n2 survey16n2atn273 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-217)) (by decide) tested16n2 survey16n2atn217 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-161)) (n:=56) (r₀:=(-105)) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-161)) (by decide) tested16n2 survey16n2atn161 v)
      (stitch (l:=(-105)) (n:=56) (r₀:=(-49)) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-105)) (by decide) tested16n2 survey16n2atn105 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=(-49)) (by decide) tested16n2 survey16n2atn49 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=7) (n:=616) (r₀:=623) (m:=2014) (j:=2630)
      (stitch (l:=7) (n:=280) (r₀:=287) (m:=336) (j:=616)
      (stitch (l:=7) (n:=112) (r₀:=119) (m:=168) (j:=280)
      (stitch (l:=7) (n:=56) (r₀:=63) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=7) (by decide) tested16n2 survey16n2atp7 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=63) (by decide) tested16n2 survey16n2atp63 v) (by decide) (by decide))
      (stitch (l:=119) (n:=56) (r₀:=175) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=119) (by decide) tested16n2 survey16n2atp119 v)
      (stitch (l:=175) (n:=56) (r₀:=231) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=175) (by decide) tested16n2 survey16n2atp175 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=231) (by decide) tested16n2 survey16n2atp231 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=287) (n:=168) (r₀:=455) (m:=168) (j:=336)
      (stitch (l:=287) (n:=56) (r₀:=343) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=287) (by decide) tested16n2 survey16n2atp287 v)
      (stitch (l:=343) (n:=56) (r₀:=399) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=343) (by decide) tested16n2 survey16n2atp343 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=399) (by decide) tested16n2 survey16n2atp399 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=455) (n:=56) (r₀:=511) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=455) (by decide) tested16n2 survey16n2atp455 v)
      (stitch (l:=511) (n:=56) (r₀:=567) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=511) (by decide) tested16n2 survey16n2atp511 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=567) (by decide) tested16n2 survey16n2atp567 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=623) (n:=336) (r₀:=959) (m:=1678) (j:=2014)
      (stitch (l:=623) (n:=168) (r₀:=791) (m:=168) (j:=336)
      (stitch (l:=623) (n:=56) (r₀:=679) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=623) (by decide) tested16n2 survey16n2atp623 v)
      (stitch (l:=679) (n:=56) (r₀:=735) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=679) (by decide) tested16n2 survey16n2atp679 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=735) (by decide) tested16n2 survey16n2atp735 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=791) (n:=56) (r₀:=847) (m:=112) (j:=168)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=791) (by decide) tested16n2 survey16n2atp791 v)
      (stitch (l:=847) (n:=56) (r₀:=903) (m:=56) (j:=112)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=847) (by decide) tested16n2 survey16n2atp847 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=903) (by decide) tested16n2 survey16n2atp903 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=959) (n:=532) (r₀:=1491) (m:=1146) (j:=1678)
      (stitch (l:=959) (n:=56) (r₀:=1015) (m:=476) (j:=532)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=959) (by decide) tested16n2 survey16n2atp959 v)
      (stitch (l:=1015) (n:=56) (r₀:=1071) (m:=420) (j:=476)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=56) (b:=1015) (by decide) tested16n2 survey16n2atp1015 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=420) (b:=1071) (by decide) tested16n2 survey16n2atp1071 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1491) (n:=420) (r₀:=1911) (m:=726) (j:=1146)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=420) (b:=1491) (by decide) tested16n2 survey16n2atp1491 v)
      (stitch (l:=1911) (n:=420) (r₀:=2331) (m:=306) (j:=726)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=420) (b:=1911) (by decide) tested16n2 survey16n2atp1911 v)
      (apply_pane (h:=31620000) (g:=16) (k:=(-2)) (n:=306) (b:=2331) (by decide) tested16n2 survey16n2atp2331 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset16n2 (X : Verdict) (v : ∀ y ∈ hit16n2, X y.1 y.2.1 y.2.2) : Strip 31620000 16 (-2) 1 X :=
  of_pane (span16n2j0 X v)

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset16n2
