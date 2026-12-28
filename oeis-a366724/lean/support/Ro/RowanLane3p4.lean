import RowanSieve
namespace A366724.Rowan

def stored3p4 : List Ark.Mod := [
 ⟨5,1,0x19ede6f⟩,
 ⟨7,3,0x1b6c64fafdb79⟩,
 ⟨11,7,0x18b7c5ee2b707ba2df36baade56e0b7⟩,
 ⟨13,8,0x11e9ed97cdda7e309d3f30286d7e328aa2f46e7287c⟩,
 ⟨17,14,0x103d7fd9f36bff2d3e2762ff157de0e74970aa35de93bef8efbeea7763e334c6e5ced1fea⟩,
 ⟨19,1,0x125eb5cd44e253a6d6196dfaeb9c4d095316ebdf7baa34c1df3e5eaf727d5ca74792bcdab79b76266d9ac2014fc⟩,
 ⟨23,6,0x16d60f2089c6d30352a7fb9b791d0762b3b463841c6b27dce98d41f32fdbe6cd775fe4a5864d7dec784de992c72dc42c8ded2f27cb1cb8155449cde2d26a58655f117⟩,
 ⟨29,13,0x15bbd3131c44c62a58db1560fd19a715a1e9c41e9039ebd8118eb7f8e12ebe662d7856ff8dfcbdd1edabb8ed82c0a1d33b8361b903a58dab72e7ff4f7d41f8f285c3dfddc2fd1a2f393b33c64c7e4a664441db14c07d7c1e02bab5fcbce8710af123bfb0e36ff7d8e85⟩,
 ⟨31,21,0x1bf5a47c1e0ca97e228359623d548b619a02baeab126fccf40cb3ec2f222aba6dc7db55d0d923b6e3899cc1f9348431f4a328451f368d49dbc570fe45d0af614d90bfba1bf237caafd7c79618fb6dfd72d728ef29617915697e9448292dddadce3a79b6d7edad7c4ed0b7e19f93d96bdf104627c09665df7a⟩,
 ⟨37,32,0x8d682dfd9e85ecfcd99b7855d4452e6eee5987541e1a6b4d908c92cae69e8930bda95e8d1aee43e9d45a9726e6e5a02b3035c6cbabd71fd8e906664759a446c6279b26c799519daf23ca5b1cf07c06dc02c4e40a8ff07afe6b617495f1bff5990f1b1b704083274ae9d9ef829695a2a45b8be00b5c0f42c79eeca573ebd9ed57de046348b079ca6f459b8d6addfd68ed1980bb323444aa4d9f37a31d01f1711f68a3d18e80fcdc53d91eee⟩,
 ⟨41,3,0x1458672959a39c4b3bbbf62d30bfffd6ab8ef5baf138a0a876544aee2f622468786b09c3befcc6b37d94fb5b4653c1f8a512f5acb704c96e3d9419baf2a0f3b35438f99ff27fce85cb84026c3f03326618b4677af717cfad6cfa2bade5aaccf616b9f52be324982fddfa0f17233c6d6edb60a896a93af3decff0ceaafda9bfa31ee90e8eda5c6ba9946c0f7b9973af0bd539a4f82f1a36f220f4bb0ff119ebf2eaf9f4bd17a8e3cc1608fa7c6febd653ca7dada1924c7d4af83f45307a759e8e64aca6cb7be90b954eaa3d76bdd924c7d4af8⟩,
 ⟨43,13,0x113a60217a0ffebbca605bedc2b9e4e2f6d620e8fb94fa09553bad7f1945fb9fc5e66fdb57d1f7881d8dddd57b1e03e4bbd665e0d42f38e3f51a7beacfb07dc18e30ff58b61d0947bbafbcf79279cd6f3299ef67c39c53b16d5593d89f9669108f02726067ae607bbe110fcdf542e2f5e75a07361529325ad7f58664832387b3342de72ded5ee6e9a4a71893c22c87e49c41eb929fa7e9c35c4c7ed558680f46f4063d940c7ca9e94c9dceeddfb8643074e6523404a76aba29f2d1e8247c4a36fee3b0219ea7e20b957d64366d4d5d0907614559160e4645460c7a50f130aa27a07f4fd939053ff⟩,
 ⟨47,24,0x4fd4fb1d40a4bda7112ffb9600d79b111f204f78ffa636ed684f005381960b3f192fbddf0a3c893867d84870c99e6b23c318450e93b948d709312e64bec8061d878c27b52a8ade674a8c86b44003de8d8e0b4d08c7dd622fcfc5337adf262d0a9bbee5657b1a3f500ab882fbb1c6e39766e482998a35f80bc8569aee69a66c2e53eb450f6f06eddfd53317ec142d4d9d3f65dd9b5a9fc3f739ef84351b27568ecef2cd5570a5f4859c63bd1e95e6ccf874fc86fb9a59efe26f602ed9cc884415d8eab5e7bcf2e25258a179dac78a0fc77478216ab7dc2b98ebe81326a688e550e8aefab6d3cc27288deba4638cc4b531b3b1af59a7b5e9c6f67f9bf527b94df79f749e693165319078ddc53bbd59ee10629bd26a⟩,
 ⟨53,37,0x1acefffb600e62158393db20c45e5111343198cb3a975da39604851699aa9bfd88b1551300174a6a87a12e1a25d0b113896618994fe7c496a15bba436565b1bbb8cefd9e5e3ebb39362ff655665a3a223571cc1c57b58fab6147bc61fe59530596e4ab8d65a7908616c00925734052e4ff5ed7eb6717b58378865eada61afea0fb2c497a8fb71f1bf17c5071e4e21018b1c1b6d58970a5e391e71605ea36f07877556c8f12112829d8aaeb006cdf72263c43b2bcfe3f6f6654024c679fe1ce9b7b263a56328df4dadbb3029b6b335309c4236f42b0276807f0784a020189ceeaf0c6234836936ce2cbe9f827e4efa2072c3e6efdc5c9a78c4ee73767e8f15a69eb0a97a1be5a01ae7f16fc0d3dadb3baeba6e0d011c4bb4f0c3ad35693da9f7045dd4de059eea9e3d657c454d1f4ec1fb7b7ccbf848065022f2f3dd5e8c1ff8f79217f0b970b134905664b3e2197ab6986b6da2e1997bdb1f730417aa790775⟩,
 ⟨59,8,0x5ef5e7af76bda06c26eb8cbf1690cc289c25ced68ffbd34f96471e3b2c1bf6f2b04e6bed29c747f7055ec6da660969087f41e533d69d50d234e4a7407a7b65c5d3849ff5c49ef0776ea8c351a64492182f30a1e6667b3cfafd6428c27905e626b98f58e96a8d0708da8b752779f0624ce88398d4c59863a49b418097370eb69512a4d31dbe430432fddfb699714f4aa444572fe1f01cf0ce350b94a1f9e187b82097cc0635a8d16d63ebcc8741b90ca19b9e26b96b6128b3ab7ccc5d7cf69e30589111fd57ac9c55c017ffa6fce4b53e3c1b723bbb7778def1c07f8f8dab95be7cff5965451e4a3d3442b7604e93f2eca9bcd02d8916a5225b820bd386975bd38ceebf149bea88c97ae159c46fb2078934859d1c6d1221e87798bc0e1558221a0bd96a8791e3b23fea9e0dad356d3b2e711bf71057ffa59f7cc6b8445b7b0857b4acf0d6deb2e34d8fb15ed94f93c98155184bdd8ad0ef482719014fbe05dc2f17b1e9969a61011fed87cfc2aacc6e29bbdfc0815d3f87f311133defa3d55b75bac0e5b7b2bf77a3a7e37265aee3b50b1607822667a5da94f8815be10cd11494d214d73b6d71d4daffeba9a32845a4ccc93db6⟩,
 ⟨61,7,0x616427a4a47e4c1ee36ae16b7c8e4aa9df2c4e93bad9fc3c3942c074d3f7f15f27fa13319af8a61c1fae26304372a4eaae9cd35ee802d5936ce02d8deef10b5c78614a86c4f427c858858897347dd6e3ab9b99f9b9d20e088f2bea0e1f40ba0367473915033dca815e4a1bdc5df60046333489d6e8798e5be3cf696d26ac7dfdbd1d0be6e0e3534bc6cc9e314e7bd39b61b3a7311ed7e587d33b0fd829240dc6e02e3ee97e9bd33f625f4d90c435146bd0526f9002ea8c1af6c0314a69f2d13e606506410e8f05dace9d491b30f6761370f14f103fede4779eee4c794587b50579467ed3229af1953eade7b5ec17244d0d13eb2af4f8b2e9ffe0422a2f0decfe472bb5eb123520cca43cf1227481b3f1525551ddf67f19a077a56b39eb45399e7d68e1af52f7e7f4635bef0f5205f18b856dce642158453a820c4d1991d274a097d25f4e7e925f9dbbe1ca78b12f75c64766f45296db677d89d6328b3cfe632ac7d048e7eab441dcde5598c7c64fb25e8b12d0936e3c0aae71580ff784f7b32fcaa82daa5dd31e3b7c143fefda73f2bc0e873fd60dc54760cb5fad363aa17bcabdaa563559254e72ea010b8a4d74318446bc9ddf25ac1f3de797014f7498a97f7fcab8c137f824d2061a8031e849bfbf06⟩,
 ⟨67,37,0x113572e8c0f85a933eb4feb093752cfd166e9ad5395f4f6834b7ac5d94ae2e9a37ca34cc1c48419078da706a92e0193a8b7319d7d33619240ece9d88cea233d210a581788d016d6ead59ab5d3d9dd00cf7b9c3f9567aafc15432ae1e4739caf8d63ef082fe673628e30f4ae470a15ef17dae66c9f489664c654597302c9ffdc453b43c83895a0c3963223456797f454a1d9d40b5215155cf0e4efd40d19c6ac368fbed32e51691abf9eeeeca2a640f7ba10c877fbf327fd702c276629dc4044f8cb7f6176d1e1f0bf1b65b41f07a40135519ed599644aa791357ba2809dce7e1266efba0d4e4fe87643d1e9c07f13ac9ed80b7779d15831d548f10dd3e839c31f4f059c247a062b6b035f422817fd4a75771ff8c3ec0f6d69cb3fdada38b60b5ad5d797556cf7301996ca4062aa7a2ab1585be7eac121f004e1036bde0096c18b096265799bcab0690adaa77f5b2783c3edeb116f345fcb53f9f75c460e1a004d60b03475b7a408dfd98cb9400bbece029b6145d4c2f8125b581bb8584d94d9b6739d492bd7d5d67cb58c9e779835fd78ade5f9791ee586f57e397e6b67a723e9d57af435e4efe360683a926496bdeb5ec2a60f40fd13f5e329b59c38a66efc9d6b52e9df376b76c4897d2390116d4c475bc7949938e0e9034f95966fb73d74fd86fe1f0ce05cbde6935c1e447a4871bb2a0a5a68f3e8e4669aa68ce49c0898b22a08bcff52817b88953be9ac3a106a1e8bbd91c775673d3a7f5f52093f59f45a405bbec7e4f4ef54c90e99d03fb9f8ff8⟩,
 ⟨71,54,0x1a91d80e7318e414cfab885f25dcc80eec9f7f2195b7677f95b39417ef37b36a563eb5b4cb30dcba1fcd76c86180e1241d6f05292d801fe404f5b762fdcbc77dcb9f7d180a1eb52341a5d76e8f76ed2908d4dadd5ebc9a41beef9a6189f610097954b6dd11f2783bc89cd3562feb2c48e97fcbf41d6a5977e1c2357b17dcf399860702fed0ae9f808c55a1ac65b164052dbc069c9a552ff7d818def0cfc504943bf5fabc8147a27fb12e74e4db51d7dbc6ca2c4f8cdebfa5ed9ba8bf77125b6a27a8aeb9feb2121afacec85e59a8ab17e8be28e301cf34782ba57aee1187bc52e4d27051a8386a0ea60e8391e7754b707f97e24bd98014be36eb848f4c25ae5fefdf6bf5a9c3e359f682485975325a039e80be44e30fef129aa27919098b033757ff8c9188e29490af763b660fe1bfb040fd96b3f662351819ed45636850caf0e28b8f178b9fb145cc4a8b2626f2cd1d48089cbb3393a10b30208d9679736ef4752a27931aeb38ad08db820dad616a51e39cb701e888d4b3ef6c422d97c2535b84079c6f6761bac07eacfe9a745753ae480dbac36d1018a57aeaebdd2c9f34e9b3790bb734c97513288591f42af1d787858e9b7e80ce5aed88cf1fe5cfe84ab484e06b76a667299c297183bfa1d21b170882b2efa8b9baa4b1ade922944484db57fb4ad16de2d9f4de9c9b6a3afb78d94b948a270d7525a5158dbc14b325f7dbc436820fa4ce2e2867a994a93b08cd54f2ab9cfe94587da72916e8c5d7dab219273f3f452d88081c7d59e1cc637d87329a3821af3294980b05daa0db988e490b17c4440d07d860de84b9c4d56c3ce44e235223ab1234ce825e21c6e156e4701856540991a8344adca118015767a106466f7feec779d37⟩,
 ⟨73,54,0xc2297d5a63508ab888db63560347d503e6dc976fd9cfb657252516cdc5676d0eb32bbe4434b383aef493ae98f90c50297f1ee85bc78f7ebef03a771b37467cf42b30fcf0c396ad450838bb25f28c588c2ba7cb379c907122bafd690f851dd81a68f4054a0f08eb9cec6e9866d236deaeb4d250d441e2345a36b6fa74087906dddb4f51fa614495b802f688299e86481d96aa82f8a6ef1a21bed7f7ddbec0126ba1b75d737d8a6583f683519dc8b2e05fc8e1973cd0437377926ed4d85b994890081e41769adf01937c7fdbf16077057f26b2918cc36b62396e9add345be1e9130eb7063e955ccd3b40e4a3a822e378a75cfae884e1cc1d6e6741413bb2633546da5023da40924d510a10d2d957a3b85949b84a9e4b67d32ca3da5fab402cf8e0918b01bbb74af6fd0717113333e003f730d4107ca1cb0de3d33ba0c5feed5c9b582ef6f06f18ffca844649d4501279f9286b021dd3e20070e4f869d9204584b74b597c1801337d8e18cb8889ce02334aa1179d8a301eb0da5af71d2cf2bdd3b99f23e5cf983263bb9fa5a6388f8b7b1b7eabb48a6df91f640fb71cf41a5551c5147328e95c187ffa4df78b50f68e9bf4226288953218e28cee30cff0efe5e0913acfdeba89867cef4979a77c69de66597b4576e105587f90f93ff28f4e528e408ab4874265488a32217ecb8a677c37054b08dee1745650665f1fb501835b725d969f064fb8e5f75ca0705773bea0708ea4438f58b3f0ec7d59a9074b3caf74f61b4b5efe17837ab689d72f7862935fc29edf45fee5aad3dfae2bf2f05d92b619e4d7d438ba0c588b647e3f3dc413f16565f79c30225f6dbfa191a1758b4b77dccf6398f504429bb2b14d60a875482f30b60af893de293ec00a9c2a5c7b58aed892831f9f98a505212c73c23ef0664a1a8b459d9fa1739ecf6c0c⟩,
 ⟨79,14,0xc631a5cdbf6288b18ef2a98b68e0d9ca098fa99e40b432767a5fb0c557387c1d3bc06d7b9bbff5c2f237cfed286d166c7c70fe81cf8b6e3ce7e23ff2dabcefe5b21bdbb0b1ad1a5c5ad7df83fb08efcf450d3fa9b65196553e4c39f5bc2a8bfdd6611f37c21db0fcf16a78f980a1b2f85e1d231c8a92803d8368ef3bd3677a51eea2530ccb1fd82299a778fe78660be2b34a14261aca1ba68b0c404b22d41b1b94bcdda48cebf9522b2dca3dde7a9a43ff283b3daa2a972edd1e2b76607ea98ff00a9742ce36023f1d7bf9ca6c65ed4a4cabbff23f4700db989ecaa6f8db390bd7df497c849b7abb9024c8699008c15ad1af3c28b363448c469888628fbd435fb9851a9f543653b0c92d0fec6a0fecb81c56a2956b810dcc0f317fbf45529c510f591da9570d95deb2aa2308248a527b89676c08e26532743124f3982b0a5668e60d85ee5214ba0f38e1e48e7ad281e8e70e7da780f0a224118a1c7dfe8c6e30cb13fb5cb35030b42c33be70648ab31df5e9ebe8bb85ce7cf6c5dcf98f94bac841afab1c7bd60fb828ecafd7e08c58a62d1b0492a6b6e9bb271b583dd30827e16ed829e67f4e32d879121c4156223377e26ad7d980dbf7abb3cbaa2e841e153e090672d9dd98873f6a2184f425ff9bd68c3203875c5992e344d76445d613d265327c92170c1f3ceb1fc9b36039473c7ebbf7a2b37ee009b083934cdacfe9afcef97e74711dc39aaa0e5132830867ee2c495648513be827625fddaf96614d859efbfc301902dad6ab45a796d6bfbb9ca094c0967ccba6d3d8ee12cc930c6f84be99e373f2ea9a605299c6f99a486ed25089a2273fd3431dae15caef010902b9efcef4cef57eb6e3784f371bbd18aba0cd9be707121c12b8dfa1856940633324d7d7a8d39e2729fe50b40dbbb77ff5ec672308acd7af12ff57c25721cca6adb2f509fdf45fcacca54b0df5e70d7a99dcc386fff88b0a275a1b9e644b890df4c01d999235570d7979528e899644f7b46dd4a5e5e8dd15c01cbd873b791080c957b479b0b993a96a3b13cec64426455c0e37c38c6dd7710fde3a37f18fb5444c00fac7c0f6a4150263a290c205bf⟩,
 ⟨83,32,0x15ca55e31e2fcfcab28095fabb314f9bc2b8adcdbe0f5b7171083512f9ba0d8be7a5e426e431d3890eae004be04bb114f968ec16820d0d65e28034db3b767edfb2bb7fa5dba950292d193723c6035d9637cc18c4aef449df2a8b36d4f95e5d1e6c96b8aa25eefb05a54ff943a2f7d1a637a6554c39e8724032cc25ebb6155a32691085c264c5e59f68109df2e3a148acc7f21237b156f59486f845c78a6441e443ec48fb43839b38f7af6904e1d34f0ca591c532c84920263cccaed435a198a908f610cc6e44238dff4585f31185afed39acc37e7bffc9e56970bae2cef8498628feeab9829f262a13700036f3dcf8dcd0a18d7575b12e5c39f90bf84be38dd9dd10aaf8a346c91c17a66bb29a3c2b9529cd1416afac2ea467b34fb9fb0ed3c1b08352ae3b7dd696ae6fdc13a5c1c84009abb919f37501dd09a70f5ebc3d9be27262cc195651742d898c51baabbeba89b65c4ed73feb5023521b753cd6d0e71ebd7b4d9d99c8166332fea6365b584a50da79d80ef1a5b4d17c68323d6e4a94e27cb087b789e2c48c0214057b082ecd8d54d9df73be27d6f5a7ffb8bb54b4cd8010d1141f34a9d2e2e21f4855dac720531f40329478699b75738382c0cf5b8dd9db18bc35e8f99fc82b24b54fe484feea61433a956ec6e27f5d822ff66ee4397ec7a3c8881688647a8cb5cc63235adb3daf197923384c92c9ba6b1ec7b42fddb32d6237cbb12ba892843f2da38cf0a02319b0a87fa4902c48f6f63b72d641ccacf5c889a3a8b7498563c083a33740eb8789eb1e62bbf975dc9d35501840b78c824fb9f53383bc8bfb3558a543d395c46038b2e9a5f820d8b888bb32f36f785e35d2f65d09e9f18e2ef2d9fd5a0e77927bcc6f7b267d9f48142780baa071e357b118cd1f95eed5c620f7a18d2a3dc691db423a43970073ef4a5774b0338a0ecab49a455ab9c2cb65e315fd3b234047f07a93c53f53b379093791736024f1e94426ff06fdf65979a2c99b8ea73bcfba3215ba726efbc377643ea59bf746c7955aa7c376b056b6180b1aa4e605c54f4af8e7a94760f6f7e5b97dc6d93b0e2c49d7fb2637dd143b6115a797f8e1f7e3f3030fee12f630093909f87b290e4450fed5c936742fdcfdd05eb7a10fad4a05da0d667329f48b3f875027de3132ccf78b6ef886ef301c687219de39f93f7e25b2e272aba7acbec92326b47e9a4ecd380⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p4i0 : (stored3p4.take 14).all (genuine 96 12)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p4i1 : ((stored3p4.drop 14).take 3).all (genuine 96 12)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p4i2 : ((stored3p4.drop 17).take 2).all (genuine 96 12)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p4i3 : (stored3p4.drop 19).all (genuine 96 12)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3p4 : Valid 96 12 stored3p4 :=
  convert ((combine (n:=14) portion3p4i0 (combine (n:=3) portion3p4i1 (combine (n:=2) portion3p4i2 portion3p4i3))))

def hit3p4 : Ark.Hits := [
  (6206081,115,12)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn864 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) (-864) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn444 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) (-444) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn24 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) (-24) 16=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn8 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) (-8) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp6 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 6 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp20 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 20 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp34 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 34 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp48 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 48 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp62 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 62 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp76 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 76 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp90 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 90 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp104 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 104 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp118 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 118 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp132 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 132 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp146 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 146 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp160 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 160 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp174 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 174 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp188 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 188 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp202 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 202 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp216 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 216 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp230 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 230 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp244 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 244 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp258 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 258 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp678 : Ark.batch (row 10360000 3 12 hit3p4 stored3p4) 678 187=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p4j0 (X : Verdict) (v : ∀ y ∈ hit3p4, X y.1 y.2.1 y.2.2) : Pane 10360000 3 4 (-864) 1729 X :=
  (stitch (l:=(-864)) (n:=982) (r₀:=118) (m:=747) (j:=1729)
      (stitch (l:=(-864)) (n:=898) (r₀:=34) (m:=84) (j:=982)
      (stitch (l:=(-864)) (n:=856) (r₀:=(-8)) (m:=42) (j:=898)
      (stitch (l:=(-864)) (n:=420) (r₀:=(-444)) (m:=436) (j:=856)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=420) (b:=(-864)) (by decide) tested3p4 survey3p4atn864 v)
      (stitch (l:=(-444)) (n:=420) (r₀:=(-24)) (m:=16) (j:=436)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=420) (b:=(-444)) (by decide) tested3p4 survey3p4atn444 v)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=16) (b:=(-24)) (by decide) tested3p4 survey3p4atn24 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-8)) (n:=14) (r₀:=6) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=(-8)) (by decide) tested3p4 survey3p4atn8 v)
      (stitch (l:=6) (n:=14) (r₀:=20) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=6) (by decide) tested3p4 survey3p4atp6 v)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=20) (by decide) tested3p4 survey3p4atp20 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=34) (n:=42) (r₀:=76) (m:=42) (j:=84)
      (stitch (l:=34) (n:=14) (r₀:=48) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=34) (by decide) tested3p4 survey3p4atp34 v)
      (stitch (l:=48) (n:=14) (r₀:=62) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=48) (by decide) tested3p4 survey3p4atp48 v)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=62) (by decide) tested3p4 survey3p4atp62 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=76) (n:=14) (r₀:=90) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=76) (by decide) tested3p4 survey3p4atp76 v)
      (stitch (l:=90) (n:=14) (r₀:=104) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=90) (by decide) tested3p4 survey3p4atp90 v)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=104) (by decide) tested3p4 survey3p4atp104 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=118) (n:=84) (r₀:=202) (m:=663) (j:=747)
      (stitch (l:=118) (n:=42) (r₀:=160) (m:=42) (j:=84)
      (stitch (l:=118) (n:=14) (r₀:=132) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=118) (by decide) tested3p4 survey3p4atp118 v)
      (stitch (l:=132) (n:=14) (r₀:=146) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=132) (by decide) tested3p4 survey3p4atp132 v)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=146) (by decide) tested3p4 survey3p4atp146 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=160) (n:=14) (r₀:=174) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=160) (by decide) tested3p4 survey3p4atp160 v)
      (stitch (l:=174) (n:=14) (r₀:=188) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=174) (by decide) tested3p4 survey3p4atp174 v)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=188) (by decide) tested3p4 survey3p4atp188 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=202) (n:=42) (r₀:=244) (m:=621) (j:=663)
      (stitch (l:=202) (n:=14) (r₀:=216) (m:=28) (j:=42)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=202) (by decide) tested3p4 survey3p4atp202 v)
      (stitch (l:=216) (n:=14) (r₀:=230) (m:=14) (j:=28)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=216) (by decide) tested3p4 survey3p4atp216 v)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=230) (by decide) tested3p4 survey3p4atp230 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=244) (n:=14) (r₀:=258) (m:=607) (j:=621)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=14) (b:=244) (by decide) tested3p4 survey3p4atp244 v)
      (stitch (l:=258) (n:=420) (r₀:=678) (m:=187) (j:=607)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=420) (b:=258) (by decide) tested3p4 survey3p4atp258 v)
      (apply_pane (h:=10360000) (g:=3) (k:=4) (n:=187) (b:=678) (by decide) tested3p4 survey3p4atp678 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p4 (X : Verdict) (v : ∀ y ∈ hit3p4, X y.1 y.2.1 y.2.2) : Strip 10360000 3 4 1 X :=
  of_pane (span3p4j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset3p4
