import BriarSieve
namespace A366724.Briar

def stored1p6 : List Ark.Mod := [
 ⟨5,3,0x1bb7bb5⟩,
 ⟨7,2,0xd7b8e4eb5ed0⟩,
 ⟨11,10,0x1b4ddff2653fb9c077585dae8b2fc5b⟩,
 ⟨13,11,0x773af735c4935ce5098f5f9f2b75cdb337db412f57⟩,
 ⟨17,8,0xc87779d3b77ebae1d7ca257ca43baeefd2ef3a1dd926263f896ba92beac24bab12fe4c4c⟩,
 ⟨19,3,0x1ad15ff5bd62e53ee1b329260dc0e66cb03ed3e0cee5150c5f91726afbdb5d5587a263f47f57569568b3ebc7bb3⟩,
 ⟨23,18,0x1bd5a6a1050e495770fe4eeb72c51d99c49bf4002a65c7d44bf664fb4b89d97b77e457350717a2eb16d5bda4b0524bb82a092aee5a7378941bfd2fefc75ee031d023b⟩,
 ⟨29,10,0x1340b27ccde6e53ea67168debf7b4ca76f4ee357db97296c46534d42640f11f5fd0db32d6792cbe6d33c6918c64bf3b9eb9cddac88a914d563f9ee2875d2d3a95b11a2ca73e7e2eede4e6cb166976e86946e7086e29873d4751b236c19bd3164bfaf11c314b9346acfe⟩,
 ⟨31,1,0x14062a68e3e08945362c883a2309ea3e6d43dafcb48bcbdcdca9096da8637a269a04b4f1bd7e71d42fe47c3905e311f61db1d8cd5dd2b8ac25774e9b1644076692c8040b5f594a426b6139d748bd2772d8ffcb2c6c0ff6cdf4a56d5e6eed4adfb932800e3e87db5ef2fc9cb2c185f70b5e4dab463ce9afdb3⟩,
 ⟨37,22,0x8599077a230da2659d8929d190cea19453ffb92d6a3c1a2b2ff541d0043d6b710be0bceff273bef66e6deaa0eeda3cc6467429c45b1f696a4ccebb7e86f1f6d716491d8a635cb5019422a9d9f7be979325cc29e469f957372ecada6090098aaa8c34ee81bc28e455f956f78b553bb1eb35aff4c1e3b2015c30b57748d9f7d1cd3d588bfdbcce56ab3d26d062e309d32415bde4dd43bdc2cab3753997ba376ed7e30a6cc3eaef6f1cf5ced4⟩,
 ⟨41,9,0x15c82c1d942cf5be4ed3255db6b4a251f10eb4bc7adfd1c134ac85bec7cbc38f3b88794d6568cddc2cbfb006e5abeb2e5d64fd2dc7bc28d95726e4458ceb0fb23900bc2fd48e57900aab97966c80b843a06f7bfd57d6e08a53553ea07365a9d6553f6debf537a9cbeefb86d60bae579f8f5559e182116d41edf670558728bdac322c96b4be40764af912cfbb52ec558f64d7b95e042606934c85f827e4b94b40f03cb9f81f78c5befc245e6a9abe1ec79a9ec37a3dcf0776ff34966009d282383063ccb3f878de99e66d469965651cb96c9eb⟩,
 ⟨43,39,0x5761b7e73876afe4eda03c239f2d26cdfbc645a98c5c2fa44fb2cd2aa73a8b0ee9054b0789dfad3cf2be4a3819ddba897646bbb15ed5cf903f6708f0f9a5a98ec442667d35dbde185a7458956bdc49b0213304b6a7211d4ddc19ca16107898e83fa44fb2cf85126d3dc5a7cb1a8de5bdc3e1f5a763d6d7642c9835f35c97c9210167f80054dbc99d2f619ce11d939ec685422160ac1752310416a95dd5d5fcbe4d73ad9e15ff0e9549478f0bb0d2fcfddab97392e32cf9a06933463c7220198d42744edefc994c383e5cdff7c533e191623e292acd30872df2a05ae86d294e6f8581ff7b6c16c5⟩,
 ⟨47,25,0x1a156cd638453bc089e41e1d0219e36ed3afb7be8537f24afe523bc2fbb782bc41a31575147da59dd2ec22b1fb464e3e464b4a24ab6590d654a3a7d0e8aefab6d3ccf5bbb1a4012d306017f6f7e9169c04bb9765ebe49169fe727adb7a4d994fdba2fa2a4e8a2c551981df9ff1ace05f9370254961c8e802db29c5557509770d0bba8d93a9ef8433d9e7ace9c59f133bb4986ff7a8fcab573e03dfad36879d85e2add2931c084ec790233a78c6c9878fa8623ab5249bda3569b8422d8acb657ce35d5172d6d486eab3d360cefd1be7de36f97b45c2454ef2299e25552e5aaadf997fae9a48ebbfd6a1967b6a5563813f630d12573a0f24cdf84ee4ee72e58ef66e1f77f90204f504a01c04ed6f6b9a9f12b613b00⟩,
 ⟨53,5,0x1db87e81882c892057b62d297c7c4e11488ef65b5a7dfd20f43d349704604f7059edcb57e3b7212a2125dfac97bfe63248c19287c74b66eb4af4ef7bbd7a03d47f87d804ab7961d4adcaf0f3ebce866f300f639a6401b8057c134eda12469436c342525ae4164d9c5a9d42035f0e2a4aebfa3a818f043c3e195611d3d392fc75197509e5896d9295fc8b2310ab09c447aa87b64739e7a3e2f92097c74f8c18bb535cce7427aa862b5964ef4136443eae8d9b64bdc9a6b5185515f81df72a7fe1097c74f8c19c94f6be9ed2e8537099f4d80e5b037b29ffc509d5af920008ca5cc7ebdda60d10180a67b8ace0be67cec0ca4f56eace0fae7de5da2db36806c5afe98ad282150e3d823f3b139ed86f04ca3f0e4692b865a83e8c7f991fbf70cdc2d44fca181b0fd2cb27be5e60c452c3749b9f51c9df36ee1cd51e26edfdc635098ac8d3c574b2f9ab238ab63fc07c3dabf6267d5ec679f64c1afd588d99e445⟩,
 ⟨59,24,0x173d853edb858519cf6dd7a10719c3a5fe667ecf5f426b27f8440a8d9769e384e5a6f56f2ee5d86ce310f035c22696dc3ebfc9ef88ba5d51a3c90db3607e59d74587fcda91767947bfebfa38f66facc76d68cc04ac9c6f70079df8f25a0a95bcb80e8f56ba9496dfd6af58216c841a205d20fca9572d26ce927672b24ab76f3aa8cdf27e5e4eb82a7a98c7e025197caaba16e4d1acf7b0722be6eaf0b1e0004d59638d5040c6ed034be75b36a692649cc92173cd5ac9ad67cbc3e7e77e3791f520e5b53591fbb46b3336929b2ce06e1bab679eb89d9e396bd71e21d16770f6ba193b17f7cf019eb9ab897062b752779f0611b51a5daffdb580148c3b1dacf86fe1ff54e57b9f23a460505fd3b64a0353427bb4fccaa4dfd3de597f3216e7fabf7ffc7b8a58497b77e40889d0290b7ff6eaacda2c414b6b8f7b801be6e936983bb8f5731778308da8b752779ff157b43f64eeeabdbfe93afc485871e7872f5e5b0a1796958ad4f78d952f8981cfedc151d6e0af0c6792104f19c339edbaf420f6a2dd49de7c1a45a39f97b89441529afeabba7d3674e99f327e6a6c521bdf2bc48eaa82d0bad1b341aa2a80a31aebb9dd73eecc⟩,
 ⟨61,21,0x195dd80c5617d4c53454a1954d6683656d803afe63be7d7ab89cd0ab2fa8b4b456400161baafe6c6d5d94a3377a4b43daae7f2d1637da0726cb7483d3eb08e7a66f6f0496030ebeef02ea9027d62666c474d7455d0a5485984353d4f9e7f1667f827c5d09ceab31c76d83c3c23d69aff2afcb96b229e66b99f46aaa0fb68bffb206a64700488ef38f6897194886d3113ea4219c7dda5ec3f4403b5a35681d13a39316cbe6e525543d8f9dcc2bd4ea80ba9d76109a2a4b3499f221dbf9f3b50029daf27aa47a2b677d624291436c3e5f0866463f5d194c83e25d33ecfcf7d5a7733905d1d8f430f1281dac633713500c0a6f15d39a105de76b204cd319264316e282379ef184691111a9350629b38c54c719e98f088ff692d90d39930012c4aa1e6c5066ffeded54ccdb39a3b823e18ffef369e8efc6db64e3ee7ab8a1086f1b158e8bccb67b35f7b96e21267c098e94e1efb21ce934335eb976d230bd3ecca38484b5cdc5d7b9e77e5baf5b518d6b139ecb95acb3b69ef2d853d2a7614a28112e17b0e42dcf57da9a295208393d5fae43089393be635de8cd047f7b10003e6e98d89d952a1779f6fc3467902433c0c009771694ac8caeb86422cd2ddd9645d6e18fded7efff2183a12a0f8e5f3b789eb61c⟩,
 ⟨67,44,0x181d9aa9f27e52db4799fd1f348abfb37ccd086d334b1d52216e282ac706c77d099db32eba9fb2547f00430d46e4b61c8431bbbd65eedcbd62fdc0ca6d1cd9d2d1069a3edcd4d93e830654dad561bb2b7095334dbcc457311b034a109ae7d638f2cce23e1e795dde08d5a4eb8fb3705368cd617a9654de89fb444281750eaca256fbcb870835cfdb5ade895553d3afcf5bee4d7086924f81f88c4b750409707e4f29e589b18d1aae203ca73db158919677f6b905a0ccbbffd177b5bb998e1b3f0ef253e574274e45b64d5728d2a5f8f2f18a1ab4116d82686b7edfb6f7aa34374f586c47e0ee1cedf048c7ce4fb5fa9c7ac2ae763a60adbccdde22af68e08c41a1609797a611fd723d277a9ecf2caeb7411c480954beba87ce271f6783cc6dafdd8dccb2acbe58cd1386d8e4042211cb4a5b2cb573c0f67ccabf9e5ec938b6462ec08c6499f3cfe9f32c5fbcb9ca2c8a16e67d4038581eca8735b298fdf917604cc1adbb38b84c9e353ff669432f48d2fbaea2dcae97754c145227b491662cddc7f5badd6e805cb5a8722f3ecaf7c306d29d89ccac604efaa8496d9968e2cb4480e30338b6244991f8c37203b2e7b4105a4ad26b3065ce5a99d13befeaa1feb40f5802023189e67b4b5219e03d39f3bfe10cbe4e325b868568c12093e4198adc074bad6af1de58ef9c9cedd6c847da56a7ebe0a907708b61a322e5ee023657dff327347dcc663875a036f26b91fc072fa517244971fe6ad9daec602450dad8ad46bdde7fabe55d56609cb174df8d93ad8e0⟩,
 ⟨71,20,0x32cdaf91fe84b38be22356a8593a7c69750358ecbbf8916472971935165acef95dfdb1c8fa0cbfb866409f3994045a7d40fe21453603afe8dbb31cc357db3453a6ff153d641a67042a6328898531bef4176755803549446b6a954edcec51f1cc5919d44db0b5aebec2b55917af76c0cfd58d2e8b57f8fe87bc7cf8a466df2ee02ae51af7fa444c71c9830c0d1b6ff62a487bd3d0c5ea53b1697890d1b01a9929f592b2474eaaa04b15febdb68462dcd607d3469362ace6ff48d548e21cb6775fe8f67f184e92939f604e79138dfa421b9b1015d8fa588575669aa6c7f7cd2bf23f3d0b37537257a65b28e096f19558d7c6c037b25ff0fa6d8dfa7afdc7c87c62d17f9aa41249ecbe7fd50fb3b45f47c1d2f5db05caa712b23a81bc38f737723cd4deb74bd89ba76c8fcb607648d2f7b42b22d7f28b3b5646ad9d99fab6b7d92cf53b174ceecc5e46dd095ea47a200ce92940acb9179458038761f4d52469d230de31b244a61ef71239258b69a5de7efd738f4de44253caf989e99f8d8af24e309f2261821cde42db3e5c5626b46bc45849229ad31ae28a1e5fe91d9cb9b1469d6d0a6d910e11f5a9cf7b287737a9dba8f21c40ebadc160075aa0bcabfb9faee61bc3a2db87ba9077c7fe4e21338dcdaf76bb493cdc44e27db725d78b3001c3bc4a98ddf4505cfbebb44e56c3b3092509da0c4d86027a9fd5d4ab963b13c32eb68635e83384379e736907730a3b7965177ef1839938c2a1331c2f4b38963c5fbfd0b75c98de2dd46480446ab5eafd16b43614a4578ad54733e3832d99d1c8ad6248601375c75994d3ef2781741585a2bae391aa7886a11153b3445514a925e4828bcff8621f03d29376d671aa38d4e3b3f5efa834324c⟩,
 ⟨73,16,0x188577ba84c36abfdfba1ed224a093e8ad24fb598083e66ee0434609ec8d77b93307f9d0cbeed395ca3d0545a1c1334c80c4f4a174eb052bb0ad9fcd9accc663a4a0472a98926d08d8b927e1a0089a67c66d7d87d93adc63b6b9b1f9cf46541b3c7f45412e0de7ee0776b4f472756dd74b59dcb5984c8c99a93300ffe9a1769ef15bbd87781b169d55dc1f91b339bbbf75ad429c5f82b5f0ea4d6f9ea2eb8d1485c93fd93b109bf098b3fd4f4cfdfcc10c9bd2e7c7cb631f1f577d89473ad173e45f95a01c13e8b3bea2e053769b4b65cbfb58039b0235277da9d7775825c471be8f0493a630a74a33eafdb6b0e7ff1078c1972e82d39020f253c3df99579470ecd432bd1cc20952169a3671afe1a61eeaf65e9f40a5e11c9b610360e0f1aa8df94c2cb986b06a05374ccc7e5542d9ce6e1102378497cf7824ee73dd261001d60d69b3a3a740f4fe0109e42e34cd7fd6458efefada37276b19b4489b45f7d035d7faefcc711d24cc2cd38f600607d37171c0fd8be476467aafe27a48016af456eece7e853bf748c9eb497adbb5ceb76d7a4acc3e15e805f0c5eaf9208117ab319444f6b8bef66b05a2fbbf65ca57c7bcdf5d334aab9aa7e4c3a4ff3c7965cdced0e55ffd48d451b7e5c47801d406df5e2fa98eb355a65f59e0050bf4142cc5c263a9c86f347ceeb3392c5dc70c856f8a52d0df31aaa9584a558849762d2cb44701f6a9102ef6767877f9b860450c1ef230c3d2bf06d57ef283d08bdd98e5d3eef1298bdab720b80aae2e706e214980f5f0758e9edf3da2163aab0112274e86837bdbf40b9906417c5636e51bc3b36070951bbf10952f28abb418c8803a0e034a590df1d7e94df41c1a9b3cbef9745adb458c0c346a8d0ed455be9f3635c09514b9d26a5ebbc508e9c38be6bfc757a86ec3b0a5eea41d7c1b386fc⟩,
 ⟨79,42,0xfac0a6257030005df2559dcec7bd3c86a6f72bf82fb9cc14281dd91b927dbb3f09be81f2218fa3c398b25ad273dbfdbe077f9b7df42eece19cf274e3669675bbcf27283cf31fa49754a3363c5b6501a8ffe15dc5ce72dd805d5de5d0e9b3ac75c81874a48a3f192dbc0ebb6b6b84654dded698382afbf37b9d8cdc44705ab4220fc8006d3871f3bd0e581dd47d34d50ade401549c2a61a0e95efe72572b97bf6fb9ec1602d6224e6b88cf8e5be517d769dd851f33fcd91ed6672bcd66338b84941d1431c62c55fef2d081b1cc511391f8373a3ddefd8659adbbfbacbc3cb48dd0e7a1df82882b253684ec839d3ac2a78eff3de89248cb9e5bda18e7b455e69a16fd3b4c8c7e0ecae7b56ae979b970b409e755186e963e8029eda273ced5b92738fc671043914e820fffa136ea31fdd57353c4512537b1055c41f359ed46fde1fc7d25e751c3335bbb3e103dff3ce57598294a7293ede175f99625d332c218cac2aed6acc37e97bb930b409e7551cf1bcb367ce2387c3c4fcc8ce3c36e30afbc79bdfb721bd390e02ffc4c9e60a29fc89bc7c73e059cf1b405994cfb55da74575ea551a58b6931f367077092c921b3fdf94f1d3fa2792342cf5365ad15fd2a99d6c54545d1e3898428f71bded08b5c8b6e068e7d93bd36b657dd77efeadf3f40e6b59b48decdef846760ce6f1a1e719320813c5627ec86bd886e986d32e3b4f74319a8fec9f18a5ff9ad72136f5a5ea588f16b7346f27e478e1d029668c82eba73018586bc3ed145061105ee7a6515288de5e21f8578a26552746d97f0b0f7d8031a9a0911e92e5a9f3ac9c1a209b8d90dbc0a3713c34462d6756cbcdc985a04f3aa8e37ee288f7e417e9fb666b787c8adcd2e155fecdff96b93fda3eff5c39ad443baa06fcaf907bd8f735926a113cf0021a264cdb6ef81850cf5f7e0854dab5d1d95c4030fb50318ee12be8a9d68518dc8d536296ac652c855c8837e584cf2f6ddc770c59d8faac7a3c43fde22bf0a35c960f7d61ee35bddf3b01dce88820e9f967ed21f28f7e383aad035f3ab74227562792be96749fa71f68634649785e16d9d3bdb771dc316763ec2679⟩,
 ⟨83,13,0x134394772b9e5eee97dd8f22e347f7a8cf553f16c66c12ce6c25d151d293d8ec622306366565b59b90434c1f6ec34192b46a60c22df0088f76923033e8a64337e4f4760ebcf827226de57ae9cac596781be9f17f55a98cfc51be3453409612d6a2f4cb7cf4fc35757979fabf9246a4ac81d9840a935048304dd1b69ea20c906b0550233d679e79577c54009a4d56ec30eca464217777cb419a6e2da827c7d8e943ff6c306fe7c3f55c64a11ee4ce8f2ca906eeeb4f0efabd15c739534a2208d8db1117608e69c3470e29750c614bb14b021b5381eb025ee322ccfd64fb7c236bfa041eb6905482eae9a3d5a5dcca3f8f3b56197aedc67e9166fcf42b0f101b875fc755014ec452d06df0dc76f99aef21b96c3f5c07c4a77cb7ef083aa8e56db93e6b486ce24aae5738c11fa91e843c95f393ef5dfd791c0b03fae6ae2ac15870ebcdc4a88560c2ac13dd3e8b2cf2a461c265da06712285f79ef809623e4583f52e3556eab1d12fb84cce0b9beb4eefa3532635a1b81cae3610f80c69839fa63306a0f13e34236d4d339e563eed4718332b1699dd59b02173fb673f0001b12c27b2c9ae52ec0fb9a5313b968334dc5b5119085ddd904a2cbd1ad869f2ba015fd290592b13bafe6dfceddb3a701de92241382f4d6fb199d5765b10ce1ffca1114ffdf1a6716040e116b3b11383454540aeeb40e28e166f907eef3ba2ae40eaf0a55e6cbbd4c0b88281f3d12533493862d8ec0fd54ee551401598aca28eb8ad7961048c5df13a46e7a4b13f444d17617003576d898d6a35e1dcca9601e3367a4737effb1c24fd3825166fe40936299657f3f9aed138f5c3c1bfad7463483b755df736d4fe5ea97283d0586a85cddb0929cd7e4f75b34a3f1165358133e8d0fb0dd47b9f34764902d49a4d29a2dd8b91fb42b8d80bd5efe87ba58a1a36fb2120b35ff2da2935430e76361591f82e03dd35c4dffa39d84890ab3a26a10e76ebb20d0ad3534db5f7235beb56e29754f855dbb436a88818a533fb28d8ae99fe4ff417bbf5db2a7bfabd994e9168743707e90585515a7244cb4884246eec009a2fcd69cb46edc1f3ea128084930ede7993fac1249aa5e18f4ae7e8f03b1aee3cfc5fb29522423e809cc91b7c9f0d27a94d7425e1fe0ddd3eecc26c6dde3ad9d45398c9dd8d70739337a9ffa6f0ae21e0ccb38232525c6f75948bbf14db1016741d0⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p6i0 : (stored1p6.take 14).all (genuine 32 6)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p6i1 : ((stored1p6.drop 14).take 3).all (genuine 32 6)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p6i2 : ((stored1p6.drop 17).take 2).all (genuine 32 6)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p6i3 : (stored1p6.drop 19).all (genuine 32 6)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p6 : Valid 32 6 stored1p6 :=
  convert ((combine (n:=14) portion1p6i0 (combine (n:=3) portion1p6i1 (combine (n:=2) portion1p6i2 portion1p6i3))))

def hit1p6 : Ark.Hits := [
  (-2629606,320,6),
  (-2628942,328,6),
  (-2628222,312,6),
  (-2626230,336,6),
  (-2624790,304,6),
  (-2621470,344,6),
  (-2619310,296,6),
  (-2614662,352,6),
  (-2611782,288,6),
  (-2605806,360,6),
  (-2602206,280,6),
  (-2594902,368,6),
  (-2590582,272,6),
  (-2583876,3,6),
  (-2581950,376,6),
  (-2576910,264,6),
  (-2566950,384,6),
  (-2561190,256,6),
  (-2549902,392,6),
  (-2543422,248,6),
  (-2530806,400,6),
  (-2523606,240,6),
  (-2509662,408,6),
  (-2501742,232,6),
  (-2486470,416,6),
  (-2477830,224,6),
  (-2461230,424,6),
  (-2451870,216,6),
  (-2433942,432,6),
  (-2423862,208,6),
  (-2404606,440,6),
  (-2393806,200,6),
  (-2373222,448,6),
  (-2361702,192,6),
  (-2339790,456,6),
  (-2327550,184,6),
  (-2304310,464,6),
  (-2291350,176,6),
  (-2266782,472,6),
  (-2253102,168,6),
  (-2227206,480,6),
  (-2212806,160,6),
  (-2185582,488,6),
  (-2170462,152,6),
  (-2141910,496,6),
  (-2126070,144,6),
  (-2096190,504,6),
  (-2079630,136,6),
  (-2048422,512,6),
  (-2031142,128,6),
  (-1998606,520,6),
  (-1980606,120,6),
  (-1946742,528,6),
  (-1928022,112,6),
  (-1873390,104,6),
  (-1816710,96,6),
  (-1757982,88,6),
  (-1697206,80,6),
  (-1634382,72,6),
  (-1569510,64,6),
  (-1502590,56,6),
  (-1433622,48,6),
  (-1362606,40,6),
  (-1289542,32,6),
  (-1214430,24,6),
  (-1137270,16,6),
  (-1058062,8,6),
  (-976806,0,6),
  (-893502,-8,6),
  (-808150,-16,6),
  (-720750,-24,6),
  (-631302,-32,6),
  (-539806,-40,6),
  (-446262,-48,6),
  (-350670,-56,6),
  (-253030,-64,6),
  (-153342,-72,6),
  (-51606,-80,6),
  (52178,-88,6),
  (158010,-96,6),
  (265890,-104,6),
  (375818,-112,6),
  (487794,-120,6),
  (601818,-128,6),
  (717890,-136,6),
  (836010,-144,6),
  (956178,-152,6),
  (1078394,-160,6),
  (1202658,-168,6),
  (1328970,-176,6),
  (1457330,-184,6),
  (1587738,-192,6),
  (1720194,-200,6),
  (1854698,-208,6),
  (1991250,-216,6),
  (2129850,-224,6),
  (2270498,-232,6),
  (2413194,-240,6),
  (2557938,-248,6),
  (2704730,-256,6),
  (2853570,-264,6),
  (3004458,-272,6),
  (3157394,-280,6),
  (3312378,-288,6),
  (3469410,-296,6),
  (3628490,-304,6),
  (3789618,-312,6),
  (3952794,-320,6),
  (4118018,-328,6),
  (4285290,-336,6),
  (4454610,-344,6),
  (4625978,-352,6),
  (4799394,-360,6),
  (4974858,-368,6),
  (5152370,-376,6),
  (5331930,-384,6),
  (5513538,-392,6),
  (5697194,-400,6),
  (5882898,-408,6),
  (6070650,-416,6),
  (6260450,-424,6),
  (6452298,-432,6),
  (6646194,-440,6),
  (6842138,-448,6),
  (7040130,-456,6),
  (7240170,-464,6),
  (7442258,-472,6),
  (7646394,-480,6),
  (7852578,-488,6),
  (8060810,-496,6),
  (8271090,-504,6),
  (8483418,-512,6),
  (8697794,-520,6),
  (8914218,-528,6),
  (9132690,-536,6),
  (9353210,-544,6),
  (9575778,-552,6),
  (9800394,-560,6),
  (10027058,-568,6),
  (10255770,-576,6),
  (10486530,-584,6),
  (10719338,-592,6),
  (10954194,-600,6),
  (11191098,-608,6),
  (11430050,-616,6),
  (11671050,-624,6),
  (11914098,-632,6),
  (12159194,-640,6),
  (12406338,-648,6),
  (12655530,-656,6),
  (12906770,-664,6),
  (13160058,-672,6)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn1517 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn1097 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-1097) 180=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn917 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-917) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn861 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-861) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn805 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-805) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn749 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-749) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn693 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-693) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn637 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-637) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn581 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-581) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn525 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-525) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn469 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-469) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn413 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-413) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn357 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-357) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn301 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-301) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn245 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-245) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn189 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-189) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn133 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-133) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn77 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-77) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atn21 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) (-21) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp35 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 35 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp91 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 91 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp147 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 147 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp203 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 203 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp259 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 259 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp315 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 315 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp371 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 371 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp427 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 427 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp483 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 483 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp539 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 539 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp595 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 595 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp651 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 651 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp707 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 707 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp763 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 763 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp819 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 819 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp875 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 875 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp931 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 931 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp987 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 987 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p6atp1407 : Ark.batch (row 8340000 1 6 hit1p6 stored1p6) 1407 111=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p6j0 (X : Verdict) (v : ∀ y ∈ hit1p6, X y.1 y.2.1 y.2.2) : Pane 8340000 1 6 (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1552) (r₀:=35) (m:=1483) (j:=3035)
      (stitch (l:=(-1517)) (n:=992) (r₀:=(-525)) (m:=560) (j:=1552)
      (stitch (l:=(-1517)) (n:=712) (r₀:=(-805)) (m:=280) (j:=992)
      (stitch (l:=(-1517)) (n:=600) (r₀:=(-917)) (m:=112) (j:=712)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=180) (j:=600)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=420) (b:=(-1517)) (by decide) tested1p6 survey1p6atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=180) (b:=(-1097)) (by decide) tested1p6 survey1p6atn1097 v) (by decide) (by decide))
      (stitch (l:=(-917)) (n:=56) (r₀:=(-861)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-917)) (by decide) tested1p6 survey1p6atn917 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-861)) (by decide) tested1p6 survey1p6atn861 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-805)) (n:=112) (r₀:=(-693)) (m:=168) (j:=280)
      (stitch (l:=(-805)) (n:=56) (r₀:=(-749)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-805)) (by decide) tested1p6 survey1p6atn805 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-749)) (by decide) tested1p6 survey1p6atn749 v) (by decide) (by decide))
      (stitch (l:=(-693)) (n:=56) (r₀:=(-637)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-693)) (by decide) tested1p6 survey1p6atn693 v)
      (stitch (l:=(-637)) (n:=56) (r₀:=(-581)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-637)) (by decide) tested1p6 survey1p6atn637 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-581)) (by decide) tested1p6 survey1p6atn581 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-525)) (n:=280) (r₀:=(-245)) (m:=280) (j:=560)
      (stitch (l:=(-525)) (n:=112) (r₀:=(-413)) (m:=168) (j:=280)
      (stitch (l:=(-525)) (n:=56) (r₀:=(-469)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-525)) (by decide) tested1p6 survey1p6atn525 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-469)) (by decide) tested1p6 survey1p6atn469 v) (by decide) (by decide))
      (stitch (l:=(-413)) (n:=56) (r₀:=(-357)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-413)) (by decide) tested1p6 survey1p6atn413 v)
      (stitch (l:=(-357)) (n:=56) (r₀:=(-301)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-357)) (by decide) tested1p6 survey1p6atn357 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-301)) (by decide) tested1p6 survey1p6atn301 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-245)) (n:=112) (r₀:=(-133)) (m:=168) (j:=280)
      (stitch (l:=(-245)) (n:=56) (r₀:=(-189)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-245)) (by decide) tested1p6 survey1p6atn245 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-189)) (by decide) tested1p6 survey1p6atn189 v) (by decide) (by decide))
      (stitch (l:=(-133)) (n:=56) (r₀:=(-77)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-133)) (by decide) tested1p6 survey1p6atn133 v)
      (stitch (l:=(-77)) (n:=56) (r₀:=(-21)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-77)) (by decide) tested1p6 survey1p6atn77 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=(-21)) (by decide) tested1p6 survey1p6atn21 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=35) (n:=504) (r₀:=539) (m:=979) (j:=1483)
      (stitch (l:=35) (n:=224) (r₀:=259) (m:=280) (j:=504)
      (stitch (l:=35) (n:=112) (r₀:=147) (m:=112) (j:=224)
      (stitch (l:=35) (n:=56) (r₀:=91) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=35) (by decide) tested1p6 survey1p6atp35 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=91) (by decide) tested1p6 survey1p6atp91 v) (by decide) (by decide))
      (stitch (l:=147) (n:=56) (r₀:=203) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=147) (by decide) tested1p6 survey1p6atp147 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=203) (by decide) tested1p6 survey1p6atp203 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=259) (n:=112) (r₀:=371) (m:=168) (j:=280)
      (stitch (l:=259) (n:=56) (r₀:=315) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=259) (by decide) tested1p6 survey1p6atp259 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=315) (by decide) tested1p6 survey1p6atp315 v) (by decide) (by decide))
      (stitch (l:=371) (n:=56) (r₀:=427) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=371) (by decide) tested1p6 survey1p6atp371 v)
      (stitch (l:=427) (n:=56) (r₀:=483) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=427) (by decide) tested1p6 survey1p6atp427 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=483) (by decide) tested1p6 survey1p6atp483 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=539) (n:=280) (r₀:=819) (m:=699) (j:=979)
      (stitch (l:=539) (n:=112) (r₀:=651) (m:=168) (j:=280)
      (stitch (l:=539) (n:=56) (r₀:=595) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=539) (by decide) tested1p6 survey1p6atp539 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=595) (by decide) tested1p6 survey1p6atp595 v) (by decide) (by decide))
      (stitch (l:=651) (n:=56) (r₀:=707) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=651) (by decide) tested1p6 survey1p6atp651 v)
      (stitch (l:=707) (n:=56) (r₀:=763) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=707) (by decide) tested1p6 survey1p6atp707 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=763) (by decide) tested1p6 survey1p6atp763 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=819) (n:=112) (r₀:=931) (m:=587) (j:=699)
      (stitch (l:=819) (n:=56) (r₀:=875) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=819) (by decide) tested1p6 survey1p6atp819 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=875) (by decide) tested1p6 survey1p6atp875 v) (by decide) (by decide))
      (stitch (l:=931) (n:=56) (r₀:=987) (m:=531) (j:=587)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=56) (b:=931) (by decide) tested1p6 survey1p6atp931 v)
      (stitch (l:=987) (n:=420) (r₀:=1407) (m:=111) (j:=531)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=420) (b:=987) (by decide) tested1p6 survey1p6atp987 v)
      (apply_pane (h:=8340000) (g:=1) (k:=6) (n:=111) (b:=1407) (by decide) tested1p6 survey1p6atp1407 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p6 (X : Verdict) (v : ∀ y ∈ hit1p6, X y.1 y.2.1 y.2.2) : Strip 8340000 1 6 1 X :=
  of_pane (span1p6j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1p6
