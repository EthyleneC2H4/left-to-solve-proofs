import RowanSieve
namespace A366724.Rowan

def stored3p2 : List Ark.Mod := [
 ⟨5,1,0x9b6a5c⟩,
 ⟨7,3,0xb37d6d72bbed⟩,
 ⟨11,7,0x5ba2df1eb8adcd6ecb7c5ae2f715f8⟩,
 ⟨13,8,0x90b62410c68cdfa1a456298a116ee72f946c7c4cf1⟩,
 ⟨17,14,0x1efd69bb3fbf81ce93f25c5b7fccae9d65c331fbf67aa8e367e27b01ff5b7aa3e4daa7f78⟩,
 ⟨19,1,0x145af91b3ee962e9e703965bdc21544d739a124b7a3ec2e62e9cbb010dde398804bc9c24dd40615e6ea8f57e791⟩,
 ⟨23,6,0x6a54cf56fde15aeea4f3ac74c6bffea9e7eb3732cecb4ccf3adfa001232b9264db8c4474718875c960a49ba9a4ef6b6af248ca8ba2e51aa88ecba592b66e30c1fd7⟩,
 ⟨29,13,0x1aabefb4e1598e9b375e3db06d10bc621cf429d68888d5cd5359c68a510678c93b179cf44a2fac656e23bcce36e088d1ec819470dc28aba9fcca1e62a39b0be98ef015365f222e0708ce6bff83c6afb3193e90188ad801d14faa95fedd58a1c867ee3974bcba6a380dc⟩,
 ⟨31,21,0x188799739f86305a14bae2f53004eaffcd1514b9d621c90b76306b4ebc3e11f45c7e7ab64db25e8b19dec8681304ccd6fadb3c7971b974a3802b1f3197cb964940762c7fd01242dee25a69b0bbdfdaaa9168cd65e10ab849dbc428f9b47bf9b83fae593fcf6067d79eaeb7f3a4e63b3eada7b5d9f14b76bfc⟩,
 ⟨37,32,0xe2890e22a6aa97101aa5edbaeac870e5238b9c6aa0d446b704080d896aafa7cd54673ea1488faacbce7b30c1176e551bf997ee7cc70cce50e3a1b9cc1200ca3c9ba25691e8a57d53ae144747145be16f88e8e2acc8bc7c0a4fbfa30157e64419b6122db59eb870bf56611c5dbfeb848f5736d542532cad4a669cf2931e21c0fc33181ae280ac560aac7621e21fd2e7e09d095c27d69cd67b2c28c870075f86b95f49de492287ef2e012295⟩,
 ⟨41,3,0xb4aaed1bfe097a6fde7e451c11fbaa3752fbf4eb4e1a78760e7b2a60417ee3e7d1debdc4a5234aa963d609d37bf6f8c9263ea50b5d6ab33daf5e52dde5f49167f1dd9eae98bd2f9a36071aea6646f3aff670675cf7b3fca57c64931f315115da76d03f3dfb2f412b17b2c74b27fc8d1ffb67285003bb3394e324647988db76b66853b9ca69ee837357935c0b3a4829cbe8def3dec7d68fc2b993d7988ff0de74f3e01853f77e83c5c53f431a45a8c3673fd4b0f9e17d4f566f6d09c26988db76b63cc3823a1ed33dbf1c27645f24c7d4af8c⟩,
 ⟨43,13,0x1a7728025e31f729b58838a4284ef8230f8c01aeaaa1471c3d9bc74b06c29cba64ac92f8009a446928d32f896bca3cfa729ac5c0fe2bc98ea75fcdeeca9b5395d6dcba099eb26b8c783290b7c51ece79f658540eaa8b39dc775f9c117917ce5096805963cddc429d57ef67ebfcf0d851cf8bb8cadf8fd613211e95c4df81cf82b1684e715080bcce300a796963c82d82c9b4d2dec0e626d58a2c912e3df64a9028eafa0bcdd353e63281dc10c676bcc0355295c31310569675df71656ddc798544097dd16274781bbf22d6c509275af8c9f3b426afa71fdddef103b1bed8f7174ccc59f850ab20⟩,
 ⟨47,24,0x7353d5da0ff0bcf2686dfabe1753726e4fdc8c96944956f58f153c5248f23700b4b8f701e321037566bb5cf370af6bd47c04e6e07faa0502b9356a92a2dedace3ff57a770a3c15c79f56773ae2acbfb77b40f67aacc71b5cb8b82dfae8f47b6c8f9bdba03bec1e728c885220bc2bb58a303934ad5f953d37b9e5b9f5bf7e3c5b694fb57dd50fc538f20cbed78309b0360f557263018b8b0d1336a65f0614b592039194b254fa12aa6827353a9c6b8226a29a57b0bf8363bfc43056ba9fc9d80d5a94e3a1bfc18e4f0371e9b3b2b62a74a3b77bef84351b2753ccc8a5c3e3694e9fb2ee2d4daa00afa0a7c92c6b98c1dcb3da7af87e1498effd9c82c6d5a8c4c92a7549d7bc5aef5f364448695b54f05b97a485c8⟩,
 ⟨53,37,0x11d45ea7b325be701d3b836937bc15f0efff7f6415cb748f2d6ae089556a5d980a0820a77c17d6451cc92c205f0d84997b2fd93b73e20c911e30571b3e5ac78184ec24af774d997e9b8938f26977851dfc7edecca807c2308a3c84457f5b6378254752985cbc8f76bd471fdcae6f7aa01bcc78a9e08d18159aa90892e1551d27da11867846dae74b011bfb8706808e25fae9a242b11fb98e139900ec444b8b9d4d8ad676fd647b5114246b0990801794d409f5dff76a94aa6adbca082a26be83ec7196e73b6f0ecec781d1678ada9901352466aa776bbc6e096423bdec6088b257b375fc61b09cd412d82588f4736c59873f222884c4eb664e438f1ab5f29dec0172ea9553c440f65afb486895521968885c914cabe9af53c738f1f0cdd5b4d2479e695dd3102ef365411279218dc8d9be43b224047232ad9b0dcc936c869a024dcc9798414a0ef7e1637d3893718c30b83a16c12c47a39b657f04f5ad8f2c0⟩,
 ⟨59,8,0x175b626db40a1ce892536b6d8dd9139303054edc5f8c9860ce574cbed6e40164c1786f87502f954a4f66551206b0ddf3029a30bdddfac52da2caeeb662f4a284fc6fa091f543179c7fd0789b2fea626c36c971bb7a8ade3a69a54046612bb24941e03457efc04a60c49c331296f08a25e25e3f9937c573a77cbf2bc758daa69fd8c1e80ab072252f9eebb3f63f89f29a98f0ce44b4a82c811785fc0bc374c51bc626cb29b82db8caffb89270722f81eb9c711fd57ac9c0b122aa13829fd204f93b1cd35844556048e4f89b68e2f87b084c1bb36e820270c8284f144c18f656d1981f9c51c2089f206213b564eb6763ce5e6f064fe22dd9c7324c2ddbcbdb6372d5bbc6e5a7ea85f72c5d516ea4ff3e0c2368d3ddab6da6f89bbe850956db209acf4d2f1e79358e97ac5ee85d8f24652962e489da66faf5fc78573aa00dde272a02899abaa01c2436ff8910247188465f5a35e9399db19422d822d5f5e0b96e254bcf89473f6b0b9f83fa01346e7c79cc848d258ff0c815b5209b50f11b64ca1351c36b70f347cec592ff0469bee8491df618b07e08c2c1cca828b748b80f7b9aa88e9cfd4dfddbda3299391a27cd564af4f5689⟩,
 ⟨61,7,0xb3b30ebc5071298cdbb890333cf6c46cc6edb05b81d7d7852be72ced272a0ae39e7c674baead51efe73e2dba901c743f4bdfd28f99b0b96932ac32984c72bb132b8c65d8c565582624578c6cbecb0d14710309d319a5fbe2fd0fc0b4be6b6e7177df898d1925c15d67df06461289ec7f3d0d6d6a65373d7bbc11e628a7411a31d0678f5138356e47dff5325483121f2931261e17681dde68fea5598fdbbaed665339d602069271e870df48b3ad4921708a5a2aea9eacd8fe91e06b817ba4e14d0cc26d913f00e2a3b065efd698341629bf77b79c1f8066c4342963924dfb41e9ec2f436ddddd19c6f65edd158a4e3428e0d5ab21e5075a0a0c3aab71802b60fdfd92179e6dde332e1367d5cb102289016eba26787574f87be44a2ed7f55a101f5a9ccd0c88e64dd408aa5e432d59a522a7562cdeb2ac3edc5566bbdfc705b589613de693b17a7633a22ee59c3586ab29d206cfc549552421bc891bb289c48189081f513b607fc75da9c97b8f5d93a9669d1a010af0c987111d76c306164a5defc6455e34bf3e6436283051b09751f3255451b924433e911ef43747936273b44b1eb3a591420c860ae7fcf0510e7433239dc8141c20875be278f5a6ddbf0afc1ad59be5b8c42e41be0063d8e8073fa7698d⟩,
 ⟨67,37,0x646e83520606d723e342776e043ae109ccdedeafa970c7b0953d7e8ef3aa854de7e220f429cb2afa42c129cc64fdd282d06e78483558e787214a6014a67b882fc72cbd1e21e389f9abe77fd9c92d26ad20347cebb7022c027ad0150de0612638a45d3998690a57ca8e3ade13ddbc54716206e60d738223a072dcbedbe9ef3de6e07dc74476745c4668331e4ca42254ba9777e95eb27d063d6e61f9bf9f427bbef3c02c9ce21465222015dbf7496f667c3da7e95e2a8fe0273ab349292e8eeba95db0b803c2a52d8c88164ce603c55150bc35d8617dd5b0863163d5186360960ac70aa4d4249afcef633ac810d18d74dcb0669f2bff3726d8466490bbff903e294e8873c9eaa4048e20bb5d4d729451417e131987beec5c71ba837733aa11e7326d5b2a04792d7f7de5795976b3359ab6f11a02dadd5a57f607423ce45c2e7a01fe83213ce1bd92aa6b30e949f6c7536b6fdae5e55548bdb66aefa63da6f912053307dd604d5272970401a2f262557f5c39aa95ff1f717c5d4cb3cf3fbe926337a0827548ea0bfe1c6d5178e345c99c2b64f96196ccf509e9b1325e1cbec17e01c020d92cc766fae78c2201883dca07cfe8c91da74dab9445bb9d4a9e610f9bc5991a9241db3bb23d51ee42b7c4bf763ece9905cec85d867693a1b80146319c3678908a53406bb302b98461519feef5e329b59c281ba26a8a759a72185787ad31ec7782ddb922525126dcf8c616865cd3a42537d556f7567e578118f8be29b6fdc8ced8d7cc00fa084dc5781105b68e28e3⟩,
 ⟨71,54,0x43cfa0a9fd1a551f59edd6399d8faeb8be64249ecc4c462138334fe5fd019cb5db119e23b3f9925945d1f587dbd73161b6d06b3d549e37e61f51392e4a389c0bc4ad7dc5067263f13b2ec9ad15e5c040bab77f6a3a6584dcd9fd360c097a89baf7f405e18247778f7b685b2b3341230e4a0733bde274199bce9d407ae7c667782be74e96c9a4ed1035469f8deb10190f968e6c47aba9e516ee632311702b05e2048b2de01daaed111db76bbc0d4b2be23ace63659c632386d6877748daee509c0d3aa7a0d26d10f917cb016345da7d40d1ea520b4582b2c2defc59f559e6c58745c72b5324fe4894e41a8be6772c045996137365d5bbfb51d994ff698306a6dc2c942fb05b9b9506fd7c114ddecc0e92bb83511104d1904db27ac518a8cf23894010d25c7451a8386a78a5c9a4e1a38507ec21d6100aee28d4b02f170b529add2355e363c5defdd5ad2bce96925391efa20f03357ae1e8bde3e64325ed79864fe8fac5ed2b40982d247907785fd8b9ef78e4a27e7eb6a447e3fb548c3b001b86ac1e8cd8993cff3fa075f17f186c3d58eaff3af8acb9ced43f44fee8c791132a3bd19f1fc26db04f294cf4e6350d088856fe73e2c93cfea48e8cbef8914c6e3c37d30581aac547ea2a445ffc943f03a77551d23d97a1f6ec6ef02a04dc5d6eabd670d121955445004fdb8ae4b5250c340ca37d85a64396ea0de21fbed047a38b93bf4ffe9ad3b5227c9da5731f2662ed7837ccc96f8f231d76e218a2788c4a77fbb95c012c1547ce1b6b27f636e37b2d491302b80cfccdccf2dd97a38ca882c5849b587a26b3cc5a2ff098b295a51bf66a7cd2f2eac8c6f0350a45e219b0d456be9aa8704710840a3fab13b854045dfe5a54aafeaf77⟩,
 ⟨73,54,0x1b3c37e35d6a22303b577764a2d450ac7afe0d83ed1b67c0ce7c736c29d92c760e9d933c052ec9a09f36b508bfcc612d5495865f5cf4b2d8cd9c1a586bbe84c35c02c50ec3b4d72453fed0922ffb5f02f9a4a91f12ed93b87592d0280d3c9e2b8460b7612ca5330b49f152eacf74fd6b14201054e19bcbf5732a92f4ea00faa8099be29b2e1343bc45e30590a22be0dd9161f03e9c9c3383a900d96b85d969f064fb8e5f720fb019596253a099cc2be4920340ad657556999ee58fb967a4dbd3e64863abc79ad76e6fdc9fb6da15860100adc4bc100e8b778ab50a4a97c825d70f77f52de7d279e9af0b804f1cf970083d212856a8f76995eee23ba0a678126a19fac1845882bf897872c7dcb3d26de9a6678bf0df7d63273761f9cb5fc885825930de457ec81f6e2bb48a6df91e50a8b7018037b849cad00c1db84f074e4e5e5b0d95080cb2f8a6772cc6a17d481fc9c0402f57a28837bdb6f3369b3f93f5c6512e524d3f8ea6a2da6c4f57aeede9b454fa453c2c21370546d806337c48e3837f92101aee26cce985661e811c3dbdc9a7413dbe69f3a0c2b416ffd693b2155f0b1e1d782b2f147455f4aecd584f788a0ebafdd8f3f24879c27a2f6d9952726ada5fd1949c3ec829a360b612402cc1c84bd0766b2db64869bd21cfa7bc220ab78ef375555b2f91fc539d50bebe025002dccaa9ec4dd094811a64c5d0b279de42a7835686058177046d6b974abf571bb4495796dc687a160bd7a37444fe5b619e4fcbf1cfb5e979f9882a4bcbb84dacd6a4e9d3e9eaddb6636179243ac28063aca0657883e7390e9ee53627d9a4f672b4bfe365b9cc5c93c5cafd1632fb52ece71c61f3cb37efb8538df21ccf468eed03889ae77a5dbb8966b56b51f19feb9484e9a7d36f83460c5e353277580ac417743301578b76c5b771d6ba2⟩,
 ⟨79,14,0x1188d81317d6d95657d4e758bd57fcc4f0cf7f94e1b1a6b879f176edbaf34ecff1d0bc647373e5ea5f601fe964d9cf7d28414ce7160419bc64a57320d297c053fa25674b5a485212890e767b6406b01387ec49f2ed6d6f63ee8e13c078a28fd7872368a17c7b0d465ffae2175e25c542894d16ff094d02a408379f54354b7c27fa83a46e07fce7dc43b0ed3d71f37e40645c2517a08b4e52d4c5a8a889b44349a2cc19e6d996f31c6fe2a495de4df4e963e057f99853a7a59dfdf16316de340a3fe4f27cdde69535c7d03bdea64d249469e05f88c2402aabaf267612cdf4060e42b5552413ed49af4a32453a13276979585a46de75a8c015acb93ad932577df7c90ba29e8d524bec4240f6de450ce1b7fc84373e0e92dca4a52d7b35e3524c5ad48acc0353d64f2131105baeafe043df79780b5b34644f957a2243d6d631ec635536ade185f8ff8f1a234be32295bdbfb3c5e92fc9a4f5533fde87547f3dd90552824cdb8f786735d9d4105d2ed855aaa2be4ee3720a047d37aa0cb8b978041f3194caf5acbca53b78052d0c5573c816864ecf4bf5d5be661660c7bb0b6aedbefcd3bcccc6bb45d45b027ed0907bb3716d6f7592cec76eb7874ed8cd0696f795708718b5dbcdef653dd305ceca185862338eacafe05566f229dc76f797a374570072f61d1727eb64e6077dd8abbbbdeb639b2682cd51ff92838f66d5009cd36059a83b051ca61347e6d493382a347f01913a35f7bc5f524b17a5401020cd1b7316d28f1010e8a33ac6d36d8cd408b2f30c0252d04c65f44e5c46256ca6d8aeb8fa0eebed364899ca2d6309df82c235243c7a6d735a79ac1afa4cda8bdfdbf7fd0df1590217748c4fb937812e3f5e4091945691abe5cb4e4767fddd7c2f6e5f05e8174429bf305eed79402d46553af9428838ff369b3d99ffac88936e756068678fad5dfb6b2659dc84ad57912f0b9037d97278fdd6353e2fe69cb75741c86055499f1398952ff17ce552e9f3ffab102f342ec3bac32f1fef8a393b3533b43a2103c56a9131ba90dc68dc216af6be208a1c6ce9d409f6d455359a6943b72792bfd3e45c015d890fe270904837⟩,
 ⟨83,32,0x3aa5a7bc49805e2308a864c5d5a2edc119d1db2e0fcc47f92a136ed93fa454a8e5e0985b6dd376b52eb0959bfc72c6e4b08580785a7b7b5c69ec8d7d2d8107b836e7d424fa911e8b5f56565726ea5f9f1e8732a4b76fd95dbfd2edd4a81ec04c2bcc5d287b97b80b7576df17ac120eb4800b13ec00ad1a2b9add9c6e9e5698d6bb9972ef94124ca4a2d26be336086339b7677eeaaa0e3afe80e95fa5a321ced2baef7dcaaf81e3a0913498d765cb3970d2373323d2d66e7e4ae199bc8e75df9d9b1293af7fc10c0be194d31900879aa7134f287b96fa35f67d3c22b987287eaa68d88aac055700fc157c3166b4141d856e328caa9ad562486dc0ac7a6aefc294d521c0bf8dbd711a38c1bce91456c67ee876cebd3b157c32b78df4a0aeef93b609d31bb6c3f3bfec9098da8a862dd3303d0a9a4128e6537ff260ab48b81d971eae3a27b68f2473a74737f067a774680ae70b2d978c57ca27d265d2d3d5d98fd074bb8bb5260605785403553b19bebd5c51f16e6197aa052add6028cb2c65eb06062ec5b1bf915760715ee91c10319eed5c28be11e8c3c5ab50e437d25d2925281cb73ecd8c45915010b4f2c8442761c1a719efe4cbbdbe10d70a8be2caf3fc3c3f199e7d9daa49d66420a341f9942e830b8fb303d484a71d74583fa4493c1e2272a2f109bc4b634fca9f76b7361edaf1d512ea3e3765f6ee284274d109219f36cd2ac31b589377b351d2f58c63afbc6d5d916880539b2b584a1918e4a8ebfa251eb7e8fe484dc1c2557f00b8d9b082fc879dfe0183ba39267377508966085e3768067506f1d2cc1942aa3b307629cdc0052dc680fe6fa4542188d555eba0289229e5ac7637d9a98c72a485ee15e5d8d855f54a00bf530482a7f7fcb1622deca6a78dde194ba6674c6da80bbdd0bb3c3708be83611745d9af9a6255e5b868539fe7d4da9d6508c62bad6dadb5267892533ad2f637b4ffaa6f51355213c59741fbbe10ca01f55bf9a5e880620d50bd3e677a78a0f18a15a289cb62dd2c90c60cc398588a94dfa4952b421e73076b23589e1417c3b3e16b3a4e434fc06ebf5e6d0eb8678e29d90ce920a8ba12d92544284048bdaf7298342e67c2667381520f1bcc121eb26311cd391c412a5f9bf261360269a320ddd189cff072b8cbb54c401cf4daa93431f0f16b878160bd9ad494fd2e5ce8685aa384c79e5bb646d52f⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p2i0 : (stored3p2.take 14).all (genuine 96 6)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p2i1 : ((stored3p2.drop 14).take 3).all (genuine 96 6)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p2i2 : ((stored3p2.drop 17).take 2).all (genuine 96 6)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p2i3 : (stored3p2.drop 19).all (genuine 96 6)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3p2 : Valid 96 6 stored3p2 :=
  convert ((combine (n:=14) portion3p2i0 (combine (n:=3) portion3p2i1 (combine (n:=2) portion3p2i2 portion3p2i3))))

def hit3p2 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn864 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-864) 279=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn585 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-585) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn529 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-529) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn473 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-473) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn417 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-417) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn361 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-361) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn305 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-305) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn249 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-249) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn193 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-193) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn137 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-137) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn81 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-81) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atn25 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) (-25) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp31 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 31 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp87 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 87 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp143 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 143 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp199 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 199 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp255 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 255 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp311 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 311 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp367 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 367 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp423 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 423 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp479 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 479 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp535 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 535 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p2atp591 : Ark.batch (row 10360000 3 6 hit3p2 stored3p2) 591 274=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p2j0 (X : Verdict) (v : ∀ y ∈ hit3p2, X y.1 y.2.1 y.2.2) : Pane 10360000 3 2 (-864) 1729 X :=
  (stitch (l:=(-864)) (n:=839) (r₀:=(-25)) (m:=890) (j:=1729)
      (stitch (l:=(-864)) (n:=503) (r₀:=(-361)) (m:=336) (j:=839)
      (stitch (l:=(-864)) (n:=335) (r₀:=(-529)) (m:=168) (j:=503)
      (stitch (l:=(-864)) (n:=279) (r₀:=(-585)) (m:=56) (j:=335)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=279) (b:=(-864)) (by decide) tested3p2 survey3p2atn864 v)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-585)) (by decide) tested3p2 survey3p2atn585 v) (by decide) (by decide))
      (stitch (l:=(-529)) (n:=56) (r₀:=(-473)) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-529)) (by decide) tested3p2 survey3p2atn529 v)
      (stitch (l:=(-473)) (n:=56) (r₀:=(-417)) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-473)) (by decide) tested3p2 survey3p2atn473 v)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-417)) (by decide) tested3p2 survey3p2atn417 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-361)) (n:=168) (r₀:=(-193)) (m:=168) (j:=336)
      (stitch (l:=(-361)) (n:=56) (r₀:=(-305)) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-361)) (by decide) tested3p2 survey3p2atn361 v)
      (stitch (l:=(-305)) (n:=56) (r₀:=(-249)) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-305)) (by decide) tested3p2 survey3p2atn305 v)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-249)) (by decide) tested3p2 survey3p2atn249 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-193)) (n:=56) (r₀:=(-137)) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-193)) (by decide) tested3p2 survey3p2atn193 v)
      (stitch (l:=(-137)) (n:=56) (r₀:=(-81)) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-137)) (by decide) tested3p2 survey3p2atn137 v)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-81)) (by decide) tested3p2 survey3p2atn81 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-25)) (n:=336) (r₀:=311) (m:=554) (j:=890)
      (stitch (l:=(-25)) (n:=168) (r₀:=143) (m:=168) (j:=336)
      (stitch (l:=(-25)) (n:=56) (r₀:=31) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=(-25)) (by decide) tested3p2 survey3p2atn25 v)
      (stitch (l:=31) (n:=56) (r₀:=87) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=31) (by decide) tested3p2 survey3p2atp31 v)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=87) (by decide) tested3p2 survey3p2atp87 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=143) (n:=56) (r₀:=199) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=143) (by decide) tested3p2 survey3p2atp143 v)
      (stitch (l:=199) (n:=56) (r₀:=255) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=199) (by decide) tested3p2 survey3p2atp199 v)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=255) (by decide) tested3p2 survey3p2atp255 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=311) (n:=168) (r₀:=479) (m:=386) (j:=554)
      (stitch (l:=311) (n:=56) (r₀:=367) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=311) (by decide) tested3p2 survey3p2atp311 v)
      (stitch (l:=367) (n:=56) (r₀:=423) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=367) (by decide) tested3p2 survey3p2atp367 v)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=423) (by decide) tested3p2 survey3p2atp423 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=479) (n:=56) (r₀:=535) (m:=330) (j:=386)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=479) (by decide) tested3p2 survey3p2atp479 v)
      (stitch (l:=535) (n:=56) (r₀:=591) (m:=274) (j:=330)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=56) (b:=535) (by decide) tested3p2 survey3p2atp535 v)
      (apply_pane (h:=10360000) (g:=3) (k:=2) (n:=274) (b:=591) (by decide) tested3p2 survey3p2atp591 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p2 (X : Verdict) (v : ∀ y ∈ hit3p2, X y.1 y.2.1 y.2.2) : Strip 10360000 3 2 1 X :=
  of_pane (span3p2j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset3p2
