import CedarSieve
namespace A366724.Cedar

def stored3p4 : List Ark.Mod := [
 ⟨5,1,0x779ee7⟩,
 ⟨7,3,0x19a4beefdbdd8⟩,
 ⟨11,7,0x2df97ebdbb93532d1dbdbfe44ef502⟩,
 ⟨13,8,0xc55be3dccc917475953de3ff5b6c15ae2363c9ffae⟩,
 ⟨17,14,0x36d3f7ecdfe2aef487c66f5e062138e155753b3fd534fe4973af9dfd2e736bff783fef9d⟩,
 ⟨19,1,0x2bcdb0cd4f3ed6a2e8cf6fb16a0339ebb6bbff34df393c3dadcf7edcc7deb9ed4ad775790c5fb0af6f3617fab1⟩,
 ⟨23,6,0x17f24d7bb25df41a8fbd82428d9c9d2c4c48cf8eec6f2b27cd06b74936babdb2ed7c291471c9f1f1790348e13a45dadf6cbbc2775e9d6b500e9ddeeb957ef43b54e65⟩,
 ⟨29,13,0x101f5f015e73d1a6d5b973eee3b5b426b7f8e7e8cd38742fdf63c05756b3c649d90fd3df558143b822d75f325687a72a6275bbefcbce87253331f71f1e503b83619ffc5e15a83d20724c628e238857891076c58b85bdfddc81d2c6f747bf91ebd81186d8aa97b7fec38⟩,
 ⟨31,21,0x133b3393e59981c1eecf56d59e31c14375707dd807c6a4f30040feb39b7eb2e9988866f9f4d2dd4a3b1fa25e9f5220b9ab052ce2530142cfa15bc2bc250328e5c784908ee795c59f42b7c77408422e8bcaff6627b7606c469387ebd8f1dae6c3b58d2f67ecaf28a8ff3fc36a7048c8aef81392ff285ffd16b⟩,
 ⟨37,32,0x42db34bef74d0ef70b000eefe27df3a2f238536640d4f1f84c3c6d0295c2dda1db475e70f8a7ae377c2df094f5c6f1b475e70cae16ed0eb0f1b41f09a9e33664084f9d1791c03bbf89f01dee1674d4bef216d9f4f8d5a7b5fbcbcc7ba42e55bfdf4fdee32cf718a4a0be8dfbe2285353404597167c77ded6a77df8b3f5a1dee1655efc59fa9df7b5acf8eae3534045a6fdf1142829282fae3c659e4fdefdf2172add7ef2f31eff1ab4f6f4⟩,
 ⟨41,3,0x1983eb38df2525eee1f7d67da03290d5ff940f4b65fcdeb419f836fff6c5752d75f3b002ca794fb5b4687216de1967ff1627fc98c1a2d66a778e13b22f6eb11efd8f40b475fffe864037c0a81f78b84bbe96d29bff73613b6ba3b773b97aac276a7ff9bde75cc3f462afda9bd75aaccf6163ea57c64936bc4a3cff57c64931f5252c1c4c3af389807961b346ff96955d1b5e5ce5a0105fb9654c59ca1400ee4a512f5a8fd31f52be324b71beb116fcb92db55d7ffd6cba004088bc3ba6891c3a5d109be4ffca07a5a1bfafd7f61f7c3bbd252⟩,
 ⟨43,13,0x3347910996ce5fb75f9529a802b9d01346a83f5a4c1046f01421e5fdcf53c8645550ebdb673615c96bff771ed44f240c71581ef9a279dda4adef3f60fc5561aaff2c10a575749abe3ecee90366b17624289a7fb2019d4f4eea43a33d6d2fbb613e759d0a1dbc3f7de1c60b4faa5536492e4b331b1b6aaa3f6afadd1bb604edb8e0c9dd4b3cf6c40b0a74c6aee139999539ce48a3790b6e93c12a6dac9911e5e5807a5cc8739865df3ea5b1a7375f835f0c62e5a187be30e8855a98f00a167c0253d4e958b9cb4b0a40f052c4a3f87352af745c24f38d7eaa8a1cabcad80aad6fef33990e730de9⟩,
 ⟨47,24,0xd970215c089ab0e97f5bd9a5c3812252d243c7addf97ba385378fe028d5056700eb3c75a68a416611d45f34231f75849bd0c4756a6b691a2e752aba9ef84351b2edbe07fa5877a06b8c4acb50dbefa54bd63fb7250e930edf32a6d09ae7d30a7fcb077f1b7be8537f24a00571daa3e99ee9e5c5cfe7af42a09519c89c7437f831cacb9c854ce7e8daeecc245fd68b7f30b6ae79dbbb440eca1121bb69dc2771705bf5d1ea00c0e787e6d27e0bc3ecbe76d4bebfe88cfb7dc2b98ebd47d8736a13b45ecfe9d02bd7fad60882d6f1da650b9cfc97ce2323ec9dd6610286f5fbc955ee7206fc7ef1770e1f6bd98f5c996302c8128278fcb593183b0f7720e50c81fe8fa72748034177dbc2d0ba0d1259a7380ec4716⟩,
 ⟨53,37,0x7bc3a1465512c0b7cd6542614fe40627a2dfc2556c2aad850c2764605f9edf43878b4f28983e0c6fa7ea63f2a8d06bb4e5bae0660692d71a12fc3f9d2e5fab8e93cdfebbbc3867e55522ff6986cfee017759ed22ec2739661960e1809a55227d7c89549b43abc0f24a5fcfee68a74dcf9dba4ff521e5ac167412de699bef586ba0fde0179c560b60dc0b22b3fed6a00695001c2f08a91b225e2a83f86063c33f122fb9a7f16812ec2df193f67ad7cf45b8e99f272d1b7455abf186e4c3fff03b51f748bc13f89b0a7f3dbbf47ea4d3b610a3116a7abfef31e48fc0d502be1d20e6c19dd30995aa552856bdc7b9fa96c4f436bcdbfce13722e379295524c5207b8e320e4d7ffcd594bad56b52fa059b127323742c026a04c52dcca317cb18626cad1a21f4fcc321cae2abf217eac0e1eede7de5558adbb0f7e60b76173e066d860f4b760ba6c3b3468ddf71346b9bffc1bf50f24e88f69b7a75a77ee7688085⟩,
 ⟨59,8,0x3fb4ebc1559f5cf5e8af23d1bd99517f9bed6ec9745e05fd3b64a03534211185dda21acdcd78a893b83fcbe835e1bff59e3a6ecdd773d02df3ad5e9f409c87c8d2deb675907b8347f84bfa039b8c4df1f59dd9f908653a898edd007b065e68f39ed1848554dc082ede4c749dbf5a5cc0d9611500f4bc046ff196520186eef864b6603f992d72d9febeb456cef0611b516ea4ef2d37ab7969e384e459d1cb5eb8f10e881856375997b678ba679fd6a100b8f5fc8454fe2b4d9bf42282edc7950c13d79317e41a2d1bade1f8790b2e4e223e693a6e72a02461e69a1b525378d60a38aa13fc5c86eead51a8b9759d45c54ae286ab63cafed0681b2c190fae7decd2e77dd40726b3f4901dedcc49c594dacbcff157b43f64eeeab21bbab546a2e5d7d4b00ba26107f3bdb86c36e50fe271e0bf5a95a948bde9f38aac6214e2f7ff971c1c5579bbd74ad793f6bca98f3a1f8e9f7b5dfb6c9fa34fb8b3ed7a8c8449f0520d991d6cda9a4992446d45ba93bcf8377ed2ab0df4a1e80f1c52dc6bf7cd4a149033eebafc24e053bf379fed67bbc08eddbc9dd7cbd477cb76a165a8b61f1aefb64d86bb0c3755e76ffb1cf8308da8bf5277⟩,
 ⟨61,7,0xfa859485f788700119358446cae3272223526a0f1846903959b950dfdc81fc4abc9eb7280d4513ffb372125f7a3392bd5e53eaabce4f366fbde173cc5bf0ff0d478f0db4cb8ed58fe80d9aa187d2641ee7c25248ad60caa3d03ae523c03cfe4bf1051f682060efc427a2f014cd9c7b34fec2aa3a2c9104f920b9c02ae1026ee4fb3ecd76dcaa5f28c1e2e35d0ffb8234a1869abff0e00f29deab160ce524a45f8f39c65e96189808cebcce90cd5fdb368ffb873d9cd52882fc1d70db21e79f9f17fc641cae13532cb765479bcbd12309493a5c81533bec68b4fe755bc2e2b95d1a6de2de83f7926a99cfbd5b3e963ddfa849253d9ba6362765400072e22d15d56c1b30c42868921f40c7c657a006565de750dcfaef2c86e56ec7aed8d8579ab95cfd42d0173be2e63ccaa602bb0ef7911437a29f2fc559bfe5a3fe454b01c1a1ae62f5ffa3cde52d6ec22050ee6aec39b05e40a98aa75c0f3882a3ca7ba3e5221b70e3771fcba6fbde173cc5a79abd3f182f18e7378f3638812f95111a47c0bbc4bf17d4c02df516cda87156297268837a1ebd0ed46c2cf3a12ccffc25342be00e11ef8daf8c5229fb3491cf3477047c31ffd8f9940f3aff41704a8c7365132f31c6591e6b3af8fa0d9149606de0c42505⟩,
 ⟨67,37,0xada149d26cfd19721d266d3368c53a8f708b009522dfff5695618dec93b8c7c733e06043bd114d75869d1d6bdd956c77cfd06fd5013f16273c03a167275c051222a399dcd73f623c966ef37075fdd9ddf63c3215ab9fabe6ea2af1a7321ada9cf0edfafd2a94ae8e7e0313c87eb5b18ca1357848153ea2362ba0981ea740c73c95bf38d2dfd16e51f5efc713567b75f47bdaf4a2687dc7d58cf4db3f2ff3600a06e89faf194dacf2ab579d4ba07fdf5e678dc122ce2f59ac200fe2c14b913e13c7a0f97c6b2b9425faba63da2fd4b725a810765bc5a47e65dcd9664f7867608b57dffcafbb4d46379d6e849ab3926936f0ee2b4832f502f362a0a6778f9b261e7dda062577585c9f915f2fd8971c8e7ff747d566d84866a5bfe34d7bb38e2faf23b5e731a818e792b7e71a5bfa193f5e329b59c281b90066c30ce9edd215121985e67b750f1ee913b8b15ff6b9553578feb85365ed4f6b9aa882adb1e13d47a9c49283a9f2ed2ceafaf77e3cadfc9ce84c6f5c2dfd70251fe1faf194dace140dd14a90df8c872089dfedfdcec751a6edf606d103f0ba963628c2aece56248712ccf5c06062f14faafb8c41bfb0ee23cde89ed0271cd3300fccb763c21b725a1bb8db7d3bc9a68ceac82d97982fe963aba1b4f67e5c0b3f0c2bf129658f50ed5398014e85f3adbab0cb9b6a8fc1790f84be8c4ac4219ca6527dc79f403d02ceee3ba8edfbb96ab0f796655319e755c1bc8ffc0bfe97c966098e75f1aa8a1b6e00ca00f37eda5a506648c12be2bdbbdcb3f5⟩,
 ⟨71,54,0x147fd6210a40279fcee3f6e424c76cf699d5959ada69f75b1678fb24edd93af19b136e8838f8c80b5000f30be2a202a4f3fc64cd7e786664414c1719cef4b2c3dd33d50397b2707d3842d74d1d610c58f0a0fd843ac2015c6897d814c64278c8db4ad484bae3f7356719dd74b6c70569f848eb4d7ae4b9c93f8e104857bb7af8385669855f538213091208ce3d8f40a300a8e7a918c595de74ea03d7de274199a7fdf0c6c2154519f6a659cdd22abc61506267bf63c968bc49014504dd0490e5d7e79684684de841df7b777fad2283fc6acf0925725b4f0be99ab5c37cc5f43918a5991ae5e0920dda91a5340015a46cf5cc586db41acf552c4ab2c6d79512528f149b483a858a4de61d0f249c9e669d6f6f0ae50cb4d791992c1c360353706ac2084e9416a959dce18b36eb26648dbc2a075fcfdc029d726725d506f8ade9922012f2a9be698627da5172f66a50838dd2a047fbb12368b398fa0200b7dcd16653fecbd28b472232b0d716f6fd4f9359dd453ffc4710341f61837a12e622b9b2fccdaa84d9adccf854f5cf12fcf821280f79e3ec4a6c90b787fc520ff2e79f9e82d59974c412ffb859007d7f964ff6330d6d36b4b2282cc4b4c5e9fdf9f2a4d9dfb034bc4be8b13ccb3cf648a603ff2d6a76f0114e1b238decec3754d6e101e2fc813a65ca5a8371f32d35e4664b070d8299465eab1c7bedb85adcdbe9dfe48cfda84f3bade8d0ef042ff6070e71912954b3629d87420b67c80b77233fae117d9d7f99e31bab79edf0e8bfb4377b04647cbad0dcb2edc6c6111b969db32753e73abb8a86ad6f7bd36225fced5ce109fd5abcad1ea702e7e797b877594f23ced520381dda91d185345b1accdc6b9054ee640ca5903f7c8⟩,
 ⟨73,54,0xc34a127ea900c0d1ee3dc1033e8826ddfc5785bf069946fa27731580217174b85f0d76f7298aaa40492e65b433c15c99f3ce73b6d2fc9bf58308b1057f12f018a3ef3d1151970f36f68bb454403778a58526d87e7d47119b8fd1ac9ec2f7ce6c0a377851531ec6c9df4dc29b62e5807a99e3170629c58c9cc837f47ffad39366959cc79080364b5e08790e47c45a304ea2bbbb26a6a551b5794608e64b08fec39e7583b85b0cc62576b2ed388dbdb8116723de6afe2ed587f90f93fe2bb70820c0897db6fe8647ef3b8fd87bf43744ee234f4861ffd1e6fc84816bb6e1ab57bdc1344c9a8320f4d2ae8ece87e032566caa7de3d8d39f3138372ca7187859e09c914fb8058a1d8769ac78a9addfb4d007fce8e1f9e56f440f4ced759f95e839c0275c3c740f1fb16a9f7c3f8a7a5f9c939a1d3bd572d250c8878482f1cfe938a7f3d80ac468622c1238f34cb3bea1b916429ee35cb11bb256c1e82ec861cbd60e2b714e02cfa9c033d29daf16a76e2439000e5a0d947cd7725654937a56d6a78c02d74e4e5c1e43b72215f577094605b5c72cd5a24fc651cf1af4e0821f1435d213749c7b3e0d0f74992859c75f56b54edc9a3005b42a6526bb2cef18d47fffcf3a61c4fe81d3d84130847120ca9764b4d21b52f6495352775f95ae607cdb16f8376ce3e959ce021642ce08f52a1562d99d612f44880df20b26e933fd10ad6cbb48a6df91f640fb71f634fb66aa58276cebfb5f58579a2fd4ee95c0e744424d7a8807b9539f01afd2156ccfbd1ce013ae1e3a67e57a09ee07a9a29a106871a1c11a2686206cdd28edab9bffa4cde78651437379af1c2e537a739b91fcf40ddee3ce5490680fdbb2337f7a7be09473fe4de76f2d95553d4909835c1b6fdbbc15e200e267186d4e441a4da4a9badc8578f92400b323f8d8dc67d4fa⟩,
 ⟨79,14,0x1efe2e1d0a772a15ccffc48c631ed7a194c5a49622b6c9c012e9d47ad913343d4afd12f1a7f83ef8c2818cf63b032a9c369da7583cc33124873f390323fd9bb1dd904416788f8d8c00ebfd439a4a45b29c54e98fbf3c4b3853509fcb666810f13e522c3f31711a335dd1dedf884c3d3929a916e5765b9a12ce7882803275466478ce0843a668df8d126ee7266f8f77a2ad9345b9135538e7230e35eed309dcb4884c4db8335605e7eb477dd157c3512cbde7a6fe019c1f56d508c9429f734a2ec1f0e6e6005cc5b2676ec2e90f0361174662f17000bfb99ec53b0ba6810bcc0c816d05cf0108ed3ce702c536bc7144bc51dd15db84b7ee5cdfe1b48d1b30746b0276c85026b56e3751f89cdc38a714ea22d7da8993b4a7f278516d37df4f77dc90c4388a18dc651c3d0eef4943eb72ad16ab065fa695b9dee0671ac609ba33febeadfd48c9f7be4c61f2bed371794a65d2958bc32caebdd9535dcec27b18e5258aeedfe221cce88694b50cc3095ff50835b8487e9150082a5fff388cf0cf45b6d60be9f217098a9b61ababf2c6bdd9c65e3741e0dc0aeb3a9e0774fd6d6c04cb1a6b69b25e749a5bd1ea0ac971bd446437743d7f4e9e29412925ad314bc59d5f39d78226f081883d8f1733d39ef1bbd587b29000437099aa376e72d9f60b94c26c1c0ddfdf117323a68ede838c2c0751c12d9e91240f5d0f543de48905d414f33a75043a5823a0167349eb611bbcc49d25fda91a624f33d4b5a7ba331eeeb7ba347fac2f2f383fe5add7bab5d768795dd60b948cf187277c92cf723f5712f2963dc35f17b62d179d926442b05fde2796d089905f39714b2730bd57e7596aa816bf097ab166a14e24dcdfb39376fb5cdc4e1e0f5cfdc8d5c325dc1b9c3a3222c1fd71b1767532f7182884376de965f6d880877796ad05debb8094ce5c06333d36603fa4049ac213f37180e7669a611da0e8886729b12cf1deb7ee8d8f160a077063f686cd501e29c03383eadaa11929e9bcfcaff8b82977fc15f3ab90a53053b421d0b775173ffb84bebd9d05205d7e6e893d6583042426432a3b98f5cfb62c8b47abc8cd84045fa1cf901174⟩,
 ⟨83,32,0x1989b3ff5df044a3985356ca62de6dcb954bd85d6c84b03819b5e70554af99ba0f03818fe698680767b61d08d5eb51c06b40b3441a5e56f64faa2aac0af6b08ca696eadaf394d6fbfd6e0a3751b6dd0262c9ea2f788f7c94bc614addc5e8ea802f85ca3dc0a1067090bd2be18b2e23ed867e041902c1e39f939e88865850ceebdbcf847ed65b8a5de9f3cb5d788493772a27cdbf9dbf4a4164ac4eeb0d9d24e9887028ed382737e84a58250766f089e961e76ae75a4a200ca348fc800515fb835f7666fcff91b8893945c2171fe0f490dfea5210add86a8c8448a80fca61478f2be55c54c44cb656db292f2f3e1bb51f9d966ed31df8f1bdf017eb527d04e9b72d78d5c15cad4f75aaefdc49b2d5f4de8b8a1916771ef815b32396271f0c6ba230709d97d466d5595106ee51b76e673e951f7bac56bc9ed42f40fa818378d474459f2d9ba598a2337f59d58ecde39004098ed0c99c340c4cf224195c4e3dc3b50556057c435f334d425c7bc1b5b575e1678f746637161068c7c1a65b7979d677a202d19b5c73fda2326d913daab11dcc9a26974540fc7a7df4ff219231978883ec74a1ffb61837f3e27e269a0308f9257bb6e607ce1414fb3979bcadb4e188383d3f13f86aae7179ee5bf62809ce3390f0d4f683d1f81c119254cf713c44c7956ffed8f17a1f0588e517085c7f83d240dc4488e2ed68276c50b0bbccf284cd8c7c53911b84d00338f29a21a374556dde7b886b68804e430e377878d19e18e17b1011ff3516988c0a3b1a3b9013688fcb8e5d52292d6f97cdfe4cd3a47197d36c1582982179019e483b8b2e782b42f7f308cf6f6cb6072c2b99cb085939b727d16607d5def4161aa17376c24a4b941ff299e44a9319c5d4ed27aeadcc3ff1b041bf339919a11d871819f787ee826618f47e2c2e3efec1874ece3d818e9ddbc49e278e142f3b9b2e72d0138a10398002b5fc7dcd2261d6f4598c1adbfecb35049e1297477dc54f8f68c62ab9fa598d445bc29e2f436eb7cb3afbac42453f27cb955a687db71a70d8c7e3b3e8d0c89ef262a92ea294909267673b73f1562fa5eb734cdfae622b76f9fb973485d6a49b1d8fdf3906ae0ac6e50130dc17be827ce3d82224a9adb32e8541374f3044293236cc2d11d33d176577146863052524a3fd7ac75e8a779e86e389f7ebb9f3f5e63904e94836e2162fe40f197032b1e12⟩]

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
  (-14397690,-357,12),
  (-5504458,-221,12),
  (-4354600,-44,12),
  (-4347148,-56,12),
  (-4340568,-60,12),
  (-4326060,-24,12),
  (-4308540,-72,12),
  (-4284360,-12,12),
  (-4214200,-92,12),
  (-4133020,-104,12),
  (-4101864,-108,12),
  (-3996108,-120,12),
  (-3778888,-140,12),
  (-3623980,-152,12),
  (-3568248,-156,12),
  (-3510268,-56,12),
  (-3388764,-168,12),
  (-3048664,-188,12),
  (-2820028,-200,12),
  (-2739720,-204,12),
  (-2486508,-216,12),
  (-2023528,-236,12),
  (-1721164,-248,12),
  (-1616280,-252,12),
  (-1289340,-264,12),
  (-703480,-284,12),
  (-327388,-296,12),
  (-197928,-300,12),
  (118742,-749,12),
  (202740,-312,12),
  (911480,-332,12),
  (1361300,-344,12),
  (1515336,-348,12),
  (1989732,-360,12),
  (2821352,-380,12),
  (3344900,-392,12),
  (3523512,-396,12),
  (4071636,-408,12),
  (5026136,-428,12),
  (5623412,-440,12),
  (5826600,-444,12),
  (6448452,-456,12),
  (7525832,-476,12),
  (8117572,200,12),
  (8196836,-488,12),
  (8308132,344,12),
  (8424600,-492,12),
  (8787300,408,12),
  (9120180,-504,12),
  (9248292,24,12),
  (9492552,420,12),
  (9731732,424,12),
  (9819972,456,12),
  (9868196,-56,12),
  (10320440,-524,12),
  (10461560,436,12),
  (11065172,-536,12),
  (11116696,-556,12),
  (11317512,-540,12),
  (11700292,-184,12),
  (11718900,456,12),
  (12497880,468,12),
  (12653092,536,12),
  (12761636,472,12),
  (13565192,484,12),
  (14261720,52,12),
  (15473572,-424,12),
  (16401816,276,12)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn1355 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-1355) 275=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn1080 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-1080) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn1020 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-1020) 59=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn961 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-961) 57=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn904 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-904) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn844 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-844) 59=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn785 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-785) 57=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn728 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-728) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn668 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-668) 59=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn609 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-609) 44=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn565 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-565) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn536 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-536) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn505 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-505) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn476 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-476) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn445 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-445) 28=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn417 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-417) 28=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn389 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-389) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn360 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-360) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn329 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-329) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn300 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-300) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn269 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-269) 28=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn241 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-241) 28=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn213 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-213) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn184 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-184) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn153 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-153) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn124 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-124) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn93 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-93) 28=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn65 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-65) 28=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn37 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-37) 32=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atn5 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) (-5) 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp55 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) 55 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp115 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) 115 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp171 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) 171 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp231 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) 231 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp291 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) 291 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp347 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) 347 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp407 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) 407 60=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp467 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) 467 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp523 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) 523 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p4atp943 : Ark.batch (row 32511000 3 12 hit3p4 stored3p4) 943 413=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p4j0 (X : Verdict) (v : ∀ y ∈ hit3p4, X y.1 y.2.1 y.2.2) : Pane 32511000 3 4 (-1355) 2711 X :=
  (stitch (l:=(-1355)) (n:=1086) (r₀:=(-269)) (m:=1625) (j:=2711)
      (stitch (l:=(-1355)) (n:=790) (r₀:=(-565)) (m:=296) (j:=1086)
      (stitch (l:=(-1355)) (n:=511) (r₀:=(-844)) (m:=279) (j:=790)
      (stitch (l:=(-1355)) (n:=335) (r₀:=(-1020)) (m:=176) (j:=511)
      (stitch (l:=(-1355)) (n:=275) (r₀:=(-1080)) (m:=60) (j:=335)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=275) (b:=(-1355)) (by decide) tested3p4 survey3p4atn1355 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=60) (b:=(-1080)) (by decide) tested3p4 survey3p4atn1080 v) (by decide) (by decide))
      (stitch (l:=(-1020)) (n:=59) (r₀:=(-961)) (m:=117) (j:=176)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=59) (b:=(-1020)) (by decide) tested3p4 survey3p4atn1020 v)
      (stitch (l:=(-961)) (n:=57) (r₀:=(-904)) (m:=60) (j:=117)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=57) (b:=(-961)) (by decide) tested3p4 survey3p4atn961 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=60) (b:=(-904)) (by decide) tested3p4 survey3p4atn904 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-844)) (n:=116) (r₀:=(-728)) (m:=163) (j:=279)
      (stitch (l:=(-844)) (n:=59) (r₀:=(-785)) (m:=57) (j:=116)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=59) (b:=(-844)) (by decide) tested3p4 survey3p4atn844 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=57) (b:=(-785)) (by decide) tested3p4 survey3p4atn785 v) (by decide) (by decide))
      (stitch (l:=(-728)) (n:=60) (r₀:=(-668)) (m:=103) (j:=163)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=60) (b:=(-728)) (by decide) tested3p4 survey3p4atn728 v)
      (stitch (l:=(-668)) (n:=59) (r₀:=(-609)) (m:=44) (j:=103)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=59) (b:=(-668)) (by decide) tested3p4 survey3p4atn668 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=44) (b:=(-609)) (by decide) tested3p4 survey3p4atn609 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-565)) (n:=148) (r₀:=(-417)) (m:=148) (j:=296)
      (stitch (l:=(-565)) (n:=60) (r₀:=(-505)) (m:=88) (j:=148)
      (stitch (l:=(-565)) (n:=29) (r₀:=(-536)) (m:=31) (j:=60)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=29) (b:=(-565)) (by decide) tested3p4 survey3p4atn565 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=31) (b:=(-536)) (by decide) tested3p4 survey3p4atn536 v) (by decide) (by decide))
      (stitch (l:=(-505)) (n:=29) (r₀:=(-476)) (m:=59) (j:=88)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=29) (b:=(-505)) (by decide) tested3p4 survey3p4atn505 v)
      (stitch (l:=(-476)) (n:=31) (r₀:=(-445)) (m:=28) (j:=59)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=31) (b:=(-476)) (by decide) tested3p4 survey3p4atn476 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=28) (b:=(-445)) (by decide) tested3p4 survey3p4atn445 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-417)) (n:=57) (r₀:=(-360)) (m:=91) (j:=148)
      (stitch (l:=(-417)) (n:=28) (r₀:=(-389)) (m:=29) (j:=57)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=28) (b:=(-417)) (by decide) tested3p4 survey3p4atn417 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=29) (b:=(-389)) (by decide) tested3p4 survey3p4atn389 v) (by decide) (by decide))
      (stitch (l:=(-360)) (n:=31) (r₀:=(-329)) (m:=60) (j:=91)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=31) (b:=(-360)) (by decide) tested3p4 survey3p4atn360 v)
      (stitch (l:=(-329)) (n:=29) (r₀:=(-300)) (m:=31) (j:=60)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=29) (b:=(-329)) (by decide) tested3p4 survey3p4atn329 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=31) (b:=(-300)) (by decide) tested3p4 survey3p4atn300 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-269)) (n:=324) (r₀:=55) (m:=1301) (j:=1625)
      (stitch (l:=(-269)) (n:=145) (r₀:=(-124)) (m:=179) (j:=324)
      (stitch (l:=(-269)) (n:=56) (r₀:=(-213)) (m:=89) (j:=145)
      (stitch (l:=(-269)) (n:=28) (r₀:=(-241)) (m:=28) (j:=56)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=28) (b:=(-269)) (by decide) tested3p4 survey3p4atn269 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=28) (b:=(-241)) (by decide) tested3p4 survey3p4atn241 v) (by decide) (by decide))
      (stitch (l:=(-213)) (n:=29) (r₀:=(-184)) (m:=60) (j:=89)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=29) (b:=(-213)) (by decide) tested3p4 survey3p4atn213 v)
      (stitch (l:=(-184)) (n:=31) (r₀:=(-153)) (m:=29) (j:=60)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=31) (b:=(-184)) (by decide) tested3p4 survey3p4atn184 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=29) (b:=(-153)) (by decide) tested3p4 survey3p4atn153 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-124)) (n:=59) (r₀:=(-65)) (m:=120) (j:=179)
      (stitch (l:=(-124)) (n:=31) (r₀:=(-93)) (m:=28) (j:=59)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=31) (b:=(-124)) (by decide) tested3p4 survey3p4atn124 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=28) (b:=(-93)) (by decide) tested3p4 survey3p4atn93 v) (by decide) (by decide))
      (stitch (l:=(-65)) (n:=28) (r₀:=(-37)) (m:=92) (j:=120)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=28) (b:=(-65)) (by decide) tested3p4 survey3p4atn65 v)
      (stitch (l:=(-37)) (n:=32) (r₀:=(-5)) (m:=60) (j:=92)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=32) (b:=(-37)) (by decide) tested3p4 survey3p4atn37 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=60) (b:=(-5)) (by decide) tested3p4 survey3p4atn5 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=55) (n:=292) (r₀:=347) (m:=1009) (j:=1301)
      (stitch (l:=55) (n:=116) (r₀:=171) (m:=176) (j:=292)
      (stitch (l:=55) (n:=60) (r₀:=115) (m:=56) (j:=116)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=60) (b:=55) (by decide) tested3p4 survey3p4atp55 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=56) (b:=115) (by decide) tested3p4 survey3p4atp115 v) (by decide) (by decide))
      (stitch (l:=171) (n:=60) (r₀:=231) (m:=116) (j:=176)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=60) (b:=171) (by decide) tested3p4 survey3p4atp171 v)
      (stitch (l:=231) (n:=60) (r₀:=291) (m:=56) (j:=116)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=60) (b:=231) (by decide) tested3p4 survey3p4atp231 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=56) (b:=291) (by decide) tested3p4 survey3p4atp291 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=347) (n:=120) (r₀:=467) (m:=889) (j:=1009)
      (stitch (l:=347) (n:=60) (r₀:=407) (m:=60) (j:=120)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=60) (b:=347) (by decide) tested3p4 survey3p4atp347 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=60) (b:=407) (by decide) tested3p4 survey3p4atp407 v) (by decide) (by decide))
      (stitch (l:=467) (n:=56) (r₀:=523) (m:=833) (j:=889)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=56) (b:=467) (by decide) tested3p4 survey3p4atp467 v)
      (stitch (l:=523) (n:=420) (r₀:=943) (m:=413) (j:=833)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=420) (b:=523) (by decide) tested3p4 survey3p4atp523 v)
      (apply_pane (h:=32511000) (g:=3) (k:=4) (n:=413) (b:=943) (by decide) tested3p4 survey3p4atp943 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p4 (X : Verdict) (v : ∀ y ∈ hit3p4, X y.1 y.2.1 y.2.2) : Strip 32511000 3 4 1 X :=
  of_pane (span3p4j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p4
