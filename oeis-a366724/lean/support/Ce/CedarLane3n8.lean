import CedarSieve
namespace A366724.Cedar

def stored3n8 : List Ark.Mod := [
 ⟨5,1,0x1ce779e⟩,
 ⟨7,3,0x7647a178c1bd⟩,
 ⟨11,7,0x1633f45ec2ba6ffdeaf7ed2e2f1e244⟩,
 ⟨13,8,0x1cf2a157661eda7bed26ea49d720bc4197730274423⟩,
 ⟨17,14,0x8dc87f8aae0d37df3117e749f3d7817ef765ce9d25f753a1df75b7feee571ca59f8f7b5f⟩,
 ⟨19,1,0x3be3b0af37eef915e6fdadcf5183ec510db99e79fe8e6b9ec0cedeed5f63db6bf91623df63dbe6c2b483f95f77⟩,
 ⟨23,6,0x3934959546234caca4d031435aadeafb2bab27683985604343f6a42d1fcb96d1658c30e3d388cf6ffaca7a1bfb6e57ee222e5424919a23e27ebca28e1335f0f79384⟩,
 ⟨29,13,0x595a730b974c6e5f92cc56559d56aa4e11733e20248eed5d4ec3faef13661035509a2a90fc7429e2743bf2ecd7760a3ede85ba9356606d6b5e6ebd9a20f741ffcd61b851563b1540a3583259be95e1a10e5638351be037ce7a2452b72da56aaf5569de405c0a02ba61⟩,
 ⟨31,21,0x19021c9bf3c0a2bb6cdbfa978a1a9b3f338dab91ea5110eaa7b28cda88b51983a3511ef418a25a1c4827890c6909d735a5af3a05c815286387214f2b4d3af675556bb8e86920d428f7758a991ca9484c40ef74753f57e9daad0043937e489c30988c4f8af20fad0efa167d0adf438b43c1eb55ccf08823b74⟩,
 ⟨37,32,0x16834837ed9e81d052670b2a6877ab8e447858b1139fd5743922a7b542f2e167f6fc9e698efebf2c7b34ce7511d3de9afd83fe1b371ff5bb8cdfb319ce674817044fe53a562163ec44814c7b56615a9d343bdc2dab30ad31d12052c7d8c44fe53a5733a40b8237ecc6731bfeb75b371fe34d7ec1f39d4474f7e58f669ea698ef7e4f3fb0bcb854872454f69139fd575a23c2cae381dee1654dc9e81d05241a41bf6db0e91ce3158c561d239⟩,
 ⟨41,3,0x151f4f8dfd7a36fff6c572bc666df9274ebbfe0839e2e5ecf9e7d963a04ac5f5d56da4e9e10bb613536e38876ea7e20e288abbf0bfd1422217de65c6e65b7d137abbee7fb6c0e8f3d45dab03cea498fa95f18f69aa7425ff7581996654e867283c8c95370a828ed30bfffd71a7aecc14c17982c17a8e083bccb785dc19a7d8e6b7eeee691ce3751151b6e451429643f5ddfddc5b685f915a258c46ff96955d924c7d4af8c839a75dff065d5fa778b08a459770f4c9263ea57cdefdbac13a6236ddad8f64ffca07a5b361394dffb9720d76fde⟩,
 ⟨43,13,0x19930c64f7c5e37675547927d955b57e0c46356666363bda7b158d35d314adc1dfc611e79bdf5bd46eeb1367c5cb95619ab014c3300bff5f0450c2c439cc37a5cc946585b6a23fc3984220160dfcec78ea89d42526e502b223e635dd427dc7f2073989df40a7303ea9df9b4aeb86f9fb78f2ef0bedb8cff080db1abd70a5adc37a81291165d2bea80d187d3032e3fbba8dbc45be5866e2c7e0b39b3bd3642187f1e935e1597fd22d6b1907a7a0bf45812216645a3411d0d42864cf23a4d9fcbd61e6c600026e5ae0d407cf3e7596775baf63239fbe477678f70b1c16044e5b4f21c7c37a8e14b5b⟩,
 ⟨47,24,0x1515a5293c99e4dbe74cbf51695ec2fe0d14aeaacb657ce3793b5ec89b2efb8a1fb2280cf0053819ad05d1eae2e0b7ef6446f777592ceb9ca2bf8b7db28100e38c9b57655ac7848080d1bfc36ea13062a5583c10f1334f6a907c08927773dd747bc2cb203e89aaa6e83c53a09803ac9ceca4bdbc1a009f83387779accfb6283c8780d5fa09b6100fcaba6619d51fc21a8d93a9c2cc011b5d567327cd92e13274e16bc75138bf648985bcf8ccab1215278b5cc1c04ed6f09c1d9f32081d5b9fb0f18eaa508bbc1069d5e852ce756f6c1bfa0affaabd2a63eef501922fe426e826a61301de0140d1f6aca7b2dde7dd23dca6f194909757d4a24f18374991f01530cb9d61db7f6aed0c9e080c5cd37e9d77e07e3e495⟩,
 ⟨53,37,0x93541b396f553bce8b0e3ce10a023f5147c8294d1982849d7a20baa15f93bbd2ac3f21a090ba5d6f9fca197e2fdda40efd6b870c7bba66388aabeb9175cabd2915615acb3dfae474ae77662c12447c1dd32bbad5244118c84037e8f55c914d7c68d2d52ce4ef4a447a34e08836d16b8e3a1d6decbf92e43d10f130a2168a520bb72f4e7af42799a3de41ae6c61edf5f06dfca27379ece453dda634997767086daff87ac7abc40451361f385a128fa4c8cacf73eda77a5e2ca36f90e000b1d3ed19fce534a3ad4bf623810392a830aa241a7a0c6b31a00e7891fc064488362ea9f2f9054ae451cf3bb1e6469396be43aed396eb81d841caffe7321fe3fe71b888db0038085451c8952f97b1ea944bbda6e93595a74f7d07a80ef75274d240a1512c8ea4a6139bb9fe32ec9ede302517f22322fbf05574daae4f7d082a82a4d0e63e82cbb76086e619b179a965db2b762392f6341e40762c915cae2aba7e6190⟩,
 ⟨59,8,0x10cd87f4aca48fc189cfdf54f15a7ff5f887d9465ef006f22d1eb853cf743c90df1174baa34e65badb80ccfb7402660ea13f7cf9bdf3b53504bf6f1b2922c9d5fbbd635afb3e5dd507f1dfd8550704dce26a4a155c65cc5677b4a79ba25a0a62f9b61dd1fd4ef011bc4352b95ad9ab0e77224cb3ff9e90fd344ed5be19e76a2dd49de7c18413bcf8308da8b758e1a78cb84d2c6eed7df271669dbb948061b0237f8cb5964b0faad545e5576bec25e7de3bd8f01f55458320a53fb9477b5fa47cba8d32f94003634eccb764dbddeb2d358b63afdb6f4c6d0fd93bbabf8ab849007a3967727462743b0ae872bcd6fd08a0bb71e5436c8ebb2447b90eca185ddad371f04a40f7d42b38fe7a76fa56aa2c757c6b75500b20d8eacc750abaf137851f9f327e6a6c521b28eb78c2291d7ae244de7edc985bffaa337c9f97bb79dc95ec34c5b4b9a73dfdf4da85fb1e1f37820b8411ddec5cbac86eead51abdfbd2f66bb41c797b7928da10908d08b6ebe720ae528536d633d5518831ccc4f884c8fc6fbb6576f25d7db899f327e6a6c521b6261f4e6acf533e3a17754388e46ea97e67eb1e7776056392e913c582453cf8308daab7527⟩,
 ⟨61,7,0x1adc424cf8131d294b0dd6c02f6826c9ee11d32761281077835a52a4f8d9f0b4f366fbde173ccf50bbf7382804e8e7048e11c3943e67aa0203f25f00b505e2a80cde02fa29db67b0f8408964fe846857e8a1975b800c8bf35e27dff68df2320a03d304ba00a58fa4d3f66071834142330b4bf60ff9a8c68b5668aaef87cad2bc23d8f4933b721564cba1437f2cde39b32837a51908bbf002e60288b11afbad5afe6bf9f95b934a04a9de60ecbf819505cab87a140f6158b3ea4b8ca4436988436a94611d0582d5f4d50b391d5d6880ef02097a9a9a76d4dbe9b7901f3bbe88dee8e81e45aa8dea58414b64f5d5abb29466ef496c6109fd857dbf7b0577ae8eceb484877502a36ab7f5409f045136018f82d4c9b33949d5aee311e376e3d5015fd8670a7de72dbe402d5c8a0069cb99170aa2a9d8c6c30bfa981959dbea928c8dff4e61d60aa15e804f027ebe24dea260c23a0b05a436a94227a931e864c1c86d0a44c8999c50b0b58e04919c04b554ac94300228b6fd27d3babe8903369b2a734abb99e5609f28bd87fd9aa3f446fa9a5244521fe5727a61df8e919b338d3e6e97b51fbe9fd75fd7991c38056df0ec1cda5c7f0071345bc73dc44ffbe47acfd1300378c9938a6807014a9ae9df6b9ed3bf0⟩,
 ⟨67,37,0x1df5a7626bf037b2ecb2fada0bb0451265da6bf982fb37171ba622285ef9cf82e42e85a414da7f6af5bf2eaa7051aebff124f4a09915cc94a2c3bc4f089d9393d87f8fad84b8fc16ecf2c308a3e4667b2f47e7f799e9b67e5fe6c1f56c3ec0a9bfc20893d7af2af737c90d05b2c4b527aa60903ee41e792b7e71a5bfa0312d7b20b55e266e79f54c8e71d6a78c766845697f188cf6b108cfab7590774a8cd79b7605b05bae4b21573a8344afd7420a8c173a777a53dc33efa42c9a0b73e8d5ad2ce227a5f1279668248b33fa7fbbb444ce9f6d433dd34f9e2d47fd78ca6d670a06e890154a5b59e4bc1fd451e397ebe8d3bbd7aa0316f7a40e7fbe3d6e7bf45da195d936a0981ea747d446c577cff1b7729307e53c3593569c96e1a3f2567bba69d63d0bc2a66a340eea514859a476e48dbe040e4d54988ad1f7b4fcfaedaa264148701ef336c675f53faca40863709fa5486fc6439044ef29b59c281ba27ebc437aecdbee78ac16bafdf701b8caa3d1b5a5de46fdd8d4ccf9f0ae56bf8e9ff73ee350d3d17fd1b7aa3e667e14631c74c1fd0687bdfcb5b3497bd66df23315612277298a0bd19d849587122f4cd17e33bef53ad89fd4102a93b1d5e739c91b312f6e595d71127bf97ee7b178b2d6d7a9d42939534d5a19f45e23a22d2205b10a41b796d5045c7e92c3e57be0780f9d670a06e89faf196c2619b262aabeea68eacf774d3ac7a17857b6bc19cf87243958064fa36bf257b16f4493f24b122ef96ce36dc773969160d57d5dbba1f71b8ea2f29⟩,
 ⟨71,54,0xc4a77fbb95c012c1525833a74a63e96b307bda5f0b6862524c792e7330c0e05fda15f73749bb8df6069ee6bf5046848ffa128cd02ffe582ec1ee9369f4e5eb3bc0b13264c0a0510727a85348534d94a4c7359d86bcc8b80c02edd1ba1f51c69a73eb18342d823c4c2f3e38ac43a7699e39b9cdb525eb25c849a116b392698dd847c360ee89054dfc90ae0435c43a964f9a74d9baeaebdc0413303874172a7ad278e7bb50de5235ecbbb8a016971cae8eb350dad380197e81cc322778ca7b3d2e1691ee1b2d488a3df3bd16c385ff24a88135cd5c087545590849655905c681457138c00961f16bf659e55e4049c5de513a4dd8906382b22d4ed9eabda68a9027a71397f2c1760f749b4fbf1ee8c9ea5ac5273222d68c1f7bb8e511c94905e1fc8ac888af3f025ff4d5a18461ec4ce0b5ff990b6e0580459612dd8364de55542589f19bd7f4bdb3751f5da5b15b6f0ca9c01c56f1d43e5797f2bf316d60b3cc9f543801d815d88bb0a61a188ae0a0dba8cfcb4cb344dbe2dab9ef03b004730414e3866954163526cd7607e38eb144a60f7ff6f0e7523828230095a1b81b4dd96c49cb1551aada22f00501678d61c6f7d2e00e7ff0841bd4794305bbeab74fd0c8abff3bd62b14f53750a362a914e3e48ec3bdef5894e88960e1b050cb4d7919cee81e3c6048b56bbcbd3f87013ef71aae3f63cc5747c5a5ad0df8256d620a2814e764481e014d9397df1f910b0e8b8e56a649fc9b0e1177f96952abfabdea31e120021cefaf8ea3b2165868e921e5bd5f9a2b58581413f3ae2053a51a49b870cc5b9996c241da177b76cdc9c5b5e70906821d08688d9f05da7baf8ab356d515a44a2aafce3e727122cb13d28b0778f553414aea7933dd⟩,
 ⟨73,54,0x1034c40a25356957785e32e3d7235c668b0d6206b0877aae0e94ab31e82c243f0445342bc920cf25e98c9fa7f59a4a8df153c7559659ca26ec7303eff50bfcaab86ece4c6befb0fd1cfdad4aa45f99ad750501a035f3f69bfe555671fcdb3a5f0dff005c0e8acb044cbf0ffa95977f1fbeed04448f58b7714bd0fe33d6f8e4bdb2822ded569b8126179a0c62eebea3d6b767b2443ec3d942ad4381e53d0338656785940a95fac6e49e52dbb06bca3162d623bc006a3bc0446bbc137e0a6b422e2a917e66b5d4143b5ae7d31b4c4da0d45bcfa0cffb778505bec6e0b72995575d025aae397e49715c0809a93b544219f5657a2f1d5cade7c6e99d178cefddb2baf1ef3ff90c2c023eab733d2db6fe18a16cbbe10754a9a7f7702fbb82fedb7d22061cf7e26a6b707bab222d6f9fe5966f3920e24575fad3db1242f09e3e21e7398a83838e247d98c03616f7f40689ec3ad2f438c475012a1f87988693106c58c6f8c9e7c5bdd0b78f1efc50297f12b235723a5c01a57291ccc35d6cfe7498e6de012fd8b61d2db104521a4524d1ac1c5641b039f5d3e08e36bfaebcea0c0bc57867e0ab1f42dd0f86657800ad90bf5f75f6a66d21c87d3f352cb6d2345f8b49b31a8e7b4c88a27899ecd0dc17f9fce036550f4cfcaf41ce013ae1e30b72919ffa57f28795dca54984fed0601245e8209813983347ecacbd0eff1960778dca4e19ab29b5eb54fdc2c49254adecd9ee8894246b8144ae21c0afb9dd425c7b58ac9f60054e14d61feb758f2cb7b1a9d6199c6d9c64b9fcda8eb0a018e6cc6c2f24855404c3e508316e3d85ecbb79a9db00ea881eb1b4405f9367eb1a6a9985a4f8a97567ba28289fa64ad479121f28acdd4bea8b8a3d3543b28195e20f9ce43a7bee7fd0cb004e1140962bb2a4b64a49f1ea13adabd772ba5a53a280a⟩,
 ⟨79,14,0x149d358348a8802c7b91411b02744b979491f8c97f2baec9df9f6440aa2dc37c7251f6dbdc5d69579a7f97b83c3e8dd379d8cc04df7bc4d54405a420150d6120737e18b68ca5c4e26ae1b76c8ff3d4d9c3dc8b1d0c4731662c19abc08ec554088a404f21b3688f50de94d28921830d9805bbc5a5effb10811a282b69d9010d37713150ad7fe4643eb8dfbda9264f90f1aaa4705d484742b50e1db2b082c9a376659ec8323295c62122f87d979d3835790eafbd0bdcf4bd4d3e0ea26b8f6aeb688145fbfc3926d528d14800d39c618bcb4e23cbebd0d5dc0652321e6f6259158976a6b63fce931865026862dd176b3a515fccd596b060d9b048e1f6753d3177a5c23f9661add0aa86960ed9c0ee0285d6bb535369f22405c67cab165c4dcad95eac46bd1e2e021e06640364929dbd67ffc0b43b021a68e94f23e9882c09bfcd759afb293fe9292fc99988679760291067dde8654a1b5250566aef6681b5436af3c39ecfe09ab0c2fad16b8e7436ac98ef2a7978a68206d56cbabbf1b461e06a851bff4611f86388e548a6e14dde2d2f7fd88830d980446029f16ac2b41b4f9ee44d462c22cadcc3b801cd213752648c84c52254b45cbef59d96c3be060819ae5880017f21e891cb7bc2d835214cc6e16fd06992309a2741e1f10b0a4248bd829a587362f23352db2f4f118482a6f9f071a3dedd3f501c3f20c1b8af9669c0fa6ff771b9f5b5a8d894b3c7fbaaf38bcb681645fe6624530719e581cca1749edf37c60ce2bf56f3656fba2b510d65484fc94809d6f9d4bda1f532a6b0171032f2d8e1168a853fceea26849ffc25569259f43c9daf12966cfc07914304ba6aebfbb38da5956ac1b8b77df61f06bd881514e4a123a54a9205abce8f41a18faca8abdb495d47d5b5423253d37f00ce4b569403d5ae68f38e8767c9ec138c5b6511675570c2bc1f277793fe9705d6e062cb5cdafcdc46a56402bb1444a35ec163c4838c718d3cc2f08e5b4fdf5c2714b8c91b7172bffc12cc90e4881ccaeace38a749f87c9f1ef6012e17d20754c86b58a451156c2d589bf2229085f39ba133adf0438d119fa22137b7ffb7c10f07ed9⟩,
 ⟨83,32,0x1ef5d5fa86ebb7814f54a6d3e88ebb0efc3a2b27ea9d5d4bb75b5784d70b55cbd72427e8ded0a67f8dfb41737032b64ce4d1de181562c4984b9ac9928bc85f0b79b4d2d091ce2aae869f434b1d230194c01e1eefa6f0a37f0be24fa29a2239f36922319206564169a712a7d1b5b136f3bc5ab5e8f41f58400cd7e7d1a23fdbb42b21d533282793a428fc4e78218763ddbddb7112728b842e3fc1e9208e33435387e77fadf4f1c85062812a0a187c0779ed4bfb4edf3a4fd6cad3932cac4a727b0e76faf3c6832603861ba6e86474e10caa5a206477e0233d4ea3f40ed7694fca7dfa9427973dfa193acdf6352d8fcec5931185e63f7ae37f4b12f39b1365ada9b15712743751ee7cd1c099f4687dea1d52b5068590de8cb42ae57fa5ccc4e8fa9e84da9a72044afcea47f3e1b771a6ebaa7da63801b1696e6679979f49316e6bf9b9b8bbd4fbbd8a72404114256b22395fa63996e7df1b0fc2a30a6c2f6b0aa3149413ef6f8f12f95aff7a09a8fc27f068552cba17e6669edb45bb87bcc3e98356f611f207aa94dff47d407d23302f2661ffc882ec7850680ed47df80d537d194c60300c390ccdf55b6b290fafeb41f5eda232a3835923b854baea42f6508f586334d493bd38370fa91eaafc7ff9b0b1a2a2aa5f8a1b8d46326c12c814dc6bac593785cc6d1505d1fed71f9b3d7a0878d12120b30caa590c43a8e5f7b3ce35a78fe6cab4e1700a02e0d04fc32cb958d142b35f717e6a1164c2ad7854c9bdfc7178dd74f34175c1a7db08ea8d2c4a85932591d996e3f6975865595ae39cb61877571c9df987f5c95edb74e76debe0310c2f6e177c0e2e536100a1da74a558094caa1ad20ba40d0e7b8913e17d57a92814eaf0a55e6cbbd4c0b88196a5d0057173ca76816443f1a0574488006e6fc18f477857173c731bb03b5ceb306b7f3dc86255b56b4880ab94b02de5a18127459cfa193d94a4c0076f33de961567cca3e603b0347beecfedb26d264bc2e8eeba90bd94201ac91dc2a6dde3ad9d45398dd984d82ca7baabf788cd7b81f4903136c7d91162c8b15028381d41a9517ebc19ba4127dfe0f2a05408b54a0cf6f1fc311423568baf69c1db1e5af88876223443a0feff0d5bab58fe446e502c69f36f255b6e8d26634f8d2a5e3be59c449d47a5d773d3355f5e94d86070557aa0705e51476d739243a5d02ac1f771a144a983c⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n8i0 : (stored3n8.take 14).all (genuine 96 (-24))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n8i1 : ((stored3n8.drop 14).take 3).all (genuine 96 (-24))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n8i2 : ((stored3n8.drop 17).take 2).all (genuine 96 (-24))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n8i3 : (stored3n8.drop 19).all (genuine 96 (-24))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3n8 : Valid 96 (-24) stored3n8 :=
  convert ((combine (n:=14) portion3n8i0 (combine (n:=3) portion3n8i1 (combine (n:=2) portion3n8i2 portion3n8i3))))

def hit3n8 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn1355 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-1355) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn935 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-935) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn515 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-515) 287=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn228 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-228) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn214 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-214) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn200 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-200) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn186 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-186) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn172 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-172) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn158 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-158) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn144 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-144) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn130 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-130) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn116 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-116) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn102 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-102) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn88 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-88) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn74 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-74) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn60 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-60) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn46 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-46) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn32 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-32) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn18 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-18) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atn4 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) (-4) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp10 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 10 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp24 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 24 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp38 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 38 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp52 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 52 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp66 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 66 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp80 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 80 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp94 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 94 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp108 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 108 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp122 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 122 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp136 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 136 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp150 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 150 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp164 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 164 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp178 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 178 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp192 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 192 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp206 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 206 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp220 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 220 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp234 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 234 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp654 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 654 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n8atp1074 : Ark.batch (row 32511000 3 (-24) hit3n8 stored3n8) 1074 282=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n8j0 (X : Verdict) (v : ∀ y ∈ hit3n8, X y.1 y.2.1 y.2.2) : Pane 32511000 3 (-8) (-1355) 2711 X :=
  (stitch (l:=(-1355)) (n:=1351) (r₀:=(-4)) (m:=1360) (j:=2711)
      (stitch (l:=(-1355)) (n:=1211) (r₀:=(-144)) (m:=140) (j:=1351)
      (stitch (l:=(-1355)) (n:=1141) (r₀:=(-214)) (m:=70) (j:=1211)
      (stitch (l:=(-1355)) (n:=840) (r₀:=(-515)) (m:=301) (j:=1141)
      (stitch (l:=(-1355)) (n:=420) (r₀:=(-935)) (m:=420) (j:=840)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=420) (b:=(-1355)) (by decide) tested3n8 survey3n8atn1355 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=420) (b:=(-935)) (by decide) tested3n8 survey3n8atn935 v) (by decide) (by decide))
      (stitch (l:=(-515)) (n:=287) (r₀:=(-228)) (m:=14) (j:=301)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=287) (b:=(-515)) (by decide) tested3n8 survey3n8atn515 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-228)) (by decide) tested3n8 survey3n8atn228 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-214)) (n:=28) (r₀:=(-186)) (m:=42) (j:=70)
      (stitch (l:=(-214)) (n:=14) (r₀:=(-200)) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-214)) (by decide) tested3n8 survey3n8atn214 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-200)) (by decide) tested3n8 survey3n8atn200 v) (by decide) (by decide))
      (stitch (l:=(-186)) (n:=14) (r₀:=(-172)) (m:=28) (j:=42)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-186)) (by decide) tested3n8 survey3n8atn186 v)
      (stitch (l:=(-172)) (n:=14) (r₀:=(-158)) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-172)) (by decide) tested3n8 survey3n8atn172 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-158)) (by decide) tested3n8 survey3n8atn158 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-144)) (n:=70) (r₀:=(-74)) (m:=70) (j:=140)
      (stitch (l:=(-144)) (n:=28) (r₀:=(-116)) (m:=42) (j:=70)
      (stitch (l:=(-144)) (n:=14) (r₀:=(-130)) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-144)) (by decide) tested3n8 survey3n8atn144 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-130)) (by decide) tested3n8 survey3n8atn130 v) (by decide) (by decide))
      (stitch (l:=(-116)) (n:=14) (r₀:=(-102)) (m:=28) (j:=42)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-116)) (by decide) tested3n8 survey3n8atn116 v)
      (stitch (l:=(-102)) (n:=14) (r₀:=(-88)) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-102)) (by decide) tested3n8 survey3n8atn102 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-88)) (by decide) tested3n8 survey3n8atn88 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-74)) (n:=28) (r₀:=(-46)) (m:=42) (j:=70)
      (stitch (l:=(-74)) (n:=14) (r₀:=(-60)) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-74)) (by decide) tested3n8 survey3n8atn74 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-60)) (by decide) tested3n8 survey3n8atn60 v) (by decide) (by decide))
      (stitch (l:=(-46)) (n:=14) (r₀:=(-32)) (m:=28) (j:=42)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-46)) (by decide) tested3n8 survey3n8atn46 v)
      (stitch (l:=(-32)) (n:=14) (r₀:=(-18)) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-32)) (by decide) tested3n8 survey3n8atn32 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-18)) (by decide) tested3n8 survey3n8atn18 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-4)) (n:=140) (r₀:=136) (m:=1220) (j:=1360)
      (stitch (l:=(-4)) (n:=70) (r₀:=66) (m:=70) (j:=140)
      (stitch (l:=(-4)) (n:=28) (r₀:=24) (m:=42) (j:=70)
      (stitch (l:=(-4)) (n:=14) (r₀:=10) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=(-4)) (by decide) tested3n8 survey3n8atn4 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=10) (by decide) tested3n8 survey3n8atp10 v) (by decide) (by decide))
      (stitch (l:=24) (n:=14) (r₀:=38) (m:=28) (j:=42)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=24) (by decide) tested3n8 survey3n8atp24 v)
      (stitch (l:=38) (n:=14) (r₀:=52) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=38) (by decide) tested3n8 survey3n8atp38 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=52) (by decide) tested3n8 survey3n8atp52 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=66) (n:=28) (r₀:=94) (m:=42) (j:=70)
      (stitch (l:=66) (n:=14) (r₀:=80) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=66) (by decide) tested3n8 survey3n8atp66 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=80) (by decide) tested3n8 survey3n8atp80 v) (by decide) (by decide))
      (stitch (l:=94) (n:=14) (r₀:=108) (m:=28) (j:=42)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=94) (by decide) tested3n8 survey3n8atp94 v)
      (stitch (l:=108) (n:=14) (r₀:=122) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=108) (by decide) tested3n8 survey3n8atp108 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=122) (by decide) tested3n8 survey3n8atp122 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=136) (n:=70) (r₀:=206) (m:=1150) (j:=1220)
      (stitch (l:=136) (n:=28) (r₀:=164) (m:=42) (j:=70)
      (stitch (l:=136) (n:=14) (r₀:=150) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=136) (by decide) tested3n8 survey3n8atp136 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=150) (by decide) tested3n8 survey3n8atp150 v) (by decide) (by decide))
      (stitch (l:=164) (n:=14) (r₀:=178) (m:=28) (j:=42)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=164) (by decide) tested3n8 survey3n8atp164 v)
      (stitch (l:=178) (n:=14) (r₀:=192) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=178) (by decide) tested3n8 survey3n8atp178 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=192) (by decide) tested3n8 survey3n8atp192 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=206) (n:=28) (r₀:=234) (m:=1122) (j:=1150)
      (stitch (l:=206) (n:=14) (r₀:=220) (m:=14) (j:=28)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=206) (by decide) tested3n8 survey3n8atp206 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=14) (b:=220) (by decide) tested3n8 survey3n8atp220 v) (by decide) (by decide))
      (stitch (l:=234) (n:=420) (r₀:=654) (m:=702) (j:=1122)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=420) (b:=234) (by decide) tested3n8 survey3n8atp234 v)
      (stitch (l:=654) (n:=420) (r₀:=1074) (m:=282) (j:=702)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=420) (b:=654) (by decide) tested3n8 survey3n8atp654 v)
      (apply_pane (h:=32511000) (g:=3) (k:=(-8)) (n:=282) (b:=1074) (by decide) tested3n8 survey3n8atp1074 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n8 (X : Verdict) (v : ∀ y ∈ hit3n8, X y.1 y.2.1 y.2.2) : Strip 32511000 3 (-8) 1 X :=
  of_pane (span3n8j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset3n8
