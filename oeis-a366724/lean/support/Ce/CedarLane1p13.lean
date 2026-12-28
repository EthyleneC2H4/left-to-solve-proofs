import CedarSieve
namespace A366724.Cedar

def stored1p13 : List Ark.Mod := [
 ⟨5,3,0x1dadeb5⟩,
 ⟨7,2,0x1fef779ebe46⟩,
 ⟨11,10,0xe4efc722c184442d1cea934c6f8fcf⟩,
 ⟨13,11,0x16c1bae14cdc0f4bef394e7be9581d994bae81b69e5⟩,
 ⟨17,8,0x317dce696afbdee4f99301f8586789f02e77fbf462bcb3e0d2d19be76a2fcba7740f9e20⟩,
 ⟨19,3,0x1ea1b5f7c9fc3f6abfe2eb39a78bffd4eebfe346cf5367a818975fe097f1d7ae5ccf75bf602b47364a0c57efa4f⟩,
 ⟨23,18,0x7a7f6a8f285ceccb534cad8fbbb35753bd5d533fd86e43d4acfdd35679c79bb19816f7c29920b9c649a6dc2c7857f479c9007ded96b76f3dc75c3e597810a6c19e3⟩,
 ⟨29,10,0xcf72d9f6d7d0c9ac42cec41758302dfa8d32452d88cba1ac2ef2fec23e2a6fc209b0e144a7a1cfcafee82dc32197a52964da0d47fab27e44079eaec1fc8d9999b746ab3cfc93e1b1462e8a5fe3333c9b13a284fe765b9b1c07e0888c9640c736cb92f2d11d87641423⟩,
 ⟨31,1,0x264d08ac7047543bd48e84eab463c9ad40a6954ce6f74ab22960a56fae73b063dea9eb1c600434af6b3f3be1061487ab4da0a96b2e7ac94ded675f77dc497d0b056e0f8dc75e6eeadab5e5ecb48608cedaa16176967e86b45f0f8dc75d26761227763cf674e844e97186b90970d7a5fd0edb64a547a15dbf⟩,
 ⟨37,22,0x1c7b3c82473076ea3201654d0ef73ca89384adac7d41d6d17483d7155c16f2dbc4eed9bf0f3e9f1ab4f6bc626e94fbfbe9fca0b730fcbfcfda5b95ad43ec44814b718ded9e011cc808d3c8b18776aeb85b5343bd5c8b1877411a791cc91bdb3c071c7d8890296b53b4b72bf2ff3ee61efa7f28277ef189ba55a7b7a7c6acdf8793bae0b796de3150ba41ebc1d6dd63ea89384ade41654d0ef76403076ea79048fc7b2b0266cc79cac099b31⟩,
 ⟨41,9,0xe0ad41cdf6ed3ad9b1f50db6b673bf1beecd9ea5e39bece0ad498b44a91688767608897e32e35ebff7e7b199776cce0ad41cdf1f3cb511c6444e73e4c68a68d69fdc9fa6f0ddec1b95c72cfa7de74b9e6feda6b18cdfa62fba32fca97426cc301d0cf1c8dda09acab37b45078ff9b8e5f00e867d685d5dd47b524f0e45877afe8fbbae3ee25dbc3fc3db8b78f8b2d84da191f282db3acdc53cfb5fad91f7017dd197e548ded23e69bd2cc422f8e3c93f171e420bfcacf38c2021579a5c5a46ae7af14123c6833f1aaa37dc6fefbcf36ee998⟩,
 ⟨43,39,0x10bd2a928f1c027d7185681f3cf80ac17816af152168aaac4d4cdea995e14078158cb943408aa12f34708a276d578f773a6332d484d16b67857fc3902d7fd878917b3a54c529397df4ece5c44c5e6d8a99368b85c39f4dcd05a91b0cab678c981d0dbbfe89316a6f6a599cd7456b5cf39f971a6e8f248a0cf08501eca0bc19641bbd645383425a870a1c6b9ecd07e37b9b32147e90db12abb9af4104bacc4a594f0c4c0f27c3b62dd11d0a9f9095d86df9cdd3adefb1b303db1773e402a07ec13552a3c8302439316532074062676fd68f0f6672724a9b5f1e1004c583822bdc6f6d1eb3129653c⟩,
 ⟨47,25,0x1137d8fa3cdd228971716ebb65f6bc138f20de3a1c7d8ebbf3de3d87fa250447193229e31ed3037243ad4f7c21b8d9315024f5d8615e3e05134560f9e0cf1d4d8f829b312294d27bd1b1c160009e00a70335a6fb0aa77fc5b31dbdb9539803a53ddd5a3318ad1ab4f33fc622699e34256ca3a4e500c1464e384563f6b0ef55d9dac6029b63e2222e752ad6d2344e3b19be32ad027e52af8186ad674b2fed43ae514af9ee0021ac8451c3eac5bd9ecb22bc81ac6ae8ae8e9e9e310ab82314aac7027efa2d67866ad55bb2bbabce2a5c5d60b903d7dfaaa06956f4198097bc07bd1227c263d74b23e5433c4cebc343afda7402ed7ebe9f0c4015f414f92ae3d90791bc80f87d86efc22bbce8704433879b1b9be59a1⟩,
 ⟨53,5,0x6c1a433d466de3bac52c8421c64e4e4f27273aacf95c8f91a26a78f215c0b04a3dab109e8e30fe6373fb15fc04ba2139724e242991741c38534f9e6450b78f575602e9f783d94053bac35a7311c72990a95adec28781e0ea51bb284107db02edb42cb1eb00313955e4c046ce9f6ddc1f6ed710159a22a0fa37b4dee638bc3e716ad4066159a64639f20d589737fb110ebe90eafbb809b53824c8f50f7fbf9db33874c364e069d707c575f7612f0dc974cca1824775bc6675eb5f9b461c3fb27bbeabef410f8ad3d8a1e3dc73945eb83966afee8236ba87075f9fc0163d89c384a62f1fe408af98cababad571357cee8ba5d05a73a3f81911101aa6882ffa1ae8812661fe9653ca2f814a62a1b0983bdc06c084f3074c8bedc33b0f23eb48a3fb3f144b50e3ddc4d9b48204c7db1a02877f7ff091d55def30472ba0b6b171928e824130675761dd0995ddc4ce963f82cd76cc1e53ec158707dbcded249b3058⟩,
 ⟨59,24,0x12ec19e2a039f79c46d45fa93bcf8355bdee12eabeeb3d7b9ff0d16fb034f3e0c236b2dd49f2acd3e84c125d10451a6b037e9aeeb3ee520545c3f157765437c974fb10cbf2af61aa945849dd9f908653a89b05da29b072437fa30f906fb99a7cc01d3dd5b7345d72baf137851f8ea1bcdb98938b29b586058d649e8fc6cf00ad02d6d484baaafaf2b57175989ad05e4cf783dbd8ee9363cb45c8bfbecd81f9675d161dbe261ada1735fc097ede2f7ced4d579d5466f93f2f77c9e844d2db87d7946fcb5ebf2a26a3214153e49ae0b4cb0994e3a429238fcebb9a5dccaf45ce93616b2634a01ee27165186bb630e30a84deb05454a184df800cbcd8f871a4073145d55fc27675907b8346673973f9de26df4fb37ba37331c4e33f95cb7431aa7c06c9cf0ba602f05366258296f6287c42e570561eb222fd663b6bfa38f6642d921cb99fdff11c73ccc31c7c3791195713d24a1c4d230254e57b9f23cbe5000d8d1d46811eb5a54ef8d53bfa0b0f91c926bce6830d2bb4c8854ae4734bf5b7f753531a0c80d32ef1192f7ca172a19f7a11ec46c4a8bb0561c7cf27e9f489bc750abaf137851cdca0eff63e94f17c1846d45ba93bc⟩,
 ⟨61,21,0x3dabf852ee4c2581364e6b5ae9fba85a1294acbc9de031faa9742e54537d51862cb27b0ca4cceff8b652ace6f3843d60e22178b14dc2ba561e40e3719f1333623a6ba2af5f544521b9803070e6fffe0ebcb22f462c9069de19eb5b5b502c9d66c8c02f49215fbbc697de5535d841b17c11aa4eb967fa4f84f2cf0a2cecae0ae2d1cdddda5d80a8cbeb677e5baf5b518d68cfbf528e5829931b97c996cc0917d56b626c6d1ad328bc7ea2d540b2e06e0945b0c10c73f92dd2d46b5677cd658a64b7b3fcf8fb9077781754813cc3ad2fec1c9ae387b97bb1a035ea7dcbdff9ee8544f3161fb6a6a0ddb7b99e7c68151b55bfaa04f8d697d112fe363ef84805c7f2782f70bbfbc9e8e7236e972b0ae9d01bccc96e1ff32d8ce9c6ec573901e0db71c66a6ee4fb3e01570826a17d16792d745c9ec6032c5ff12a52e77c5cc79d42d06b104b08b1a8c0cd8c20a719346eec5ce26323bad189bd7747704f3920cb75a107a4aa29532de90b8309ffefd684d8063e0b53208a2eb17ce93aa8cde8f90a48a745106dc7dcbdfdd8d01af526d7842a3242c39c1b531a91aa2f913eb8ce3df4fe1c3219945d677c27b62dc61061b452349fcd52515a89109a5c719646ca7f5e37fa2280f5ab5df588dc801a253c8c12c5⟩,
 ⟨67,44,0xd6ca63d7e65d81439d82acd37c45ab9945acebdc6dbef49e9e72f032d8f01a88725a1ac8d19782391cd7e53b79cc9b69b8bbeaca357c33829aa1149fc7e21e9fdbf7181a84efb65697504746fec0b7917b3c4773a912235aa7911c451547e323e16584df31c9e9b3ee5a187fb5af013622a6f8c04e06a7ff8b7ffa49ab4f71add3bd3bfc856807439bb06f9eabd6f784fc37a458f39ccfb39c2eac6fb23f79f0cb2c7a1060c74fed6d0fe9a74c6abd6263de6b34fdb9c11f55163bb83e5d8e2441e4ff5fe48e92afbadba9346ccccf1fcbc3af630ff1481d7f69e2522c2a33f2b6e96597164df75a79719bf18041c3ff9d610bae0a1039eca9c49223371059834435856be67acc54bb826bb403bd93c1da125e26af527eb62f9302f68a1869e6ed07e3a43636fed7457ac02e16ed7a39a241d8f3235ae993163e7044c478ec6e558fd4528b67ebce20cd96fe9e86fd671c0f1bb4cfc03304f62a6f0b539fa02f3057fed7900aa1c4ad94c7afc8bb0287355a612eadc89b9c26ab993ad212787bf59ce85cdfddea48d1aa947ef6e61a3d4d38d6238bec3b9fa97874e6dc2d77bcf66e31cb41bf8bb4d7d4ff7d1859d8bfefeb2573cd7b9909ffaf990916e95568620dcaa7747476ee7fb40c448fc5dd3ddf8bcc37435dfc58ecdfa1f11c82a3800d93ffaeafe21b2b11fb9593dec87f267f3bbda15878e28735b298f5f917622d9fb6372ac7ea29143f330bf832e38c64b3282a367a057a6158ae80c5a87b10934bafd48b057218a8220ce77de7e743ac5d⟩,
 ⟨71,20,0x3874e51fadce0ea073421094a9eae20b7727c3a336e2ee158c316a85bf3e4d018085136636cf653fb92d740c1d1e0fa2a719647c7fc04ddb4e78b05bd2b24c8e417041670863e4feda6cd45a009de8b9a21454513268d306cbeaaf6fea318b74345799abc18dc9ace939a1540aecee51220be64d92d1a3057c2333837482079a046c5c743b80a6c23d0c29fdfd12b69a7dd6c59e3ecacec39bbf62f7e4b88bdcc2c691d51a146430b71467068bdcb832da4441c5e5c439c07682a1777ea710c33222b1b06c9bcaaa856584b79f74b404004c3af11eb0546253bfddcae009d514592f3e9c4cac7f33097fdc4d282a7690d088856fe71e9cc6a3d7da79c08d0279407534fe84ab484e06b73d725ce49fc708242972633817895afb8a0dcaaa21ad58243604db4482c6418e5fb48437d5b5e2f92777c51c7d67823693e9a984050868afaabdbfa8c62dd4ca3a2b1c5a5feb88a80b15f4255727f8d2efa30143d6a5df72e7b4ad16de2d9f4d6afc2361095ee986cf6660c22f9c04854abe612205aa179a0063ad674c0868b032c72a9c1b1b7d137df4b0c0a2c7e0434f9bda3637bfefddee5a324dfb3c8bd53431fdb674e923cdd1880cf9104f51856ae9851c7ca25958510517f31793908bd07d6d573088dcd98d7a15eddfe5540dd78e0c2a0897f2bd4c881047cce229bb88de3c728c69382b9fa16dca90d2eb66175d6211e2eaa39500907419f1e141d04954bbf1c5da4c5e64a0bd295f16ef0ccd2db12d7f86690549206aabf7a57194539a4fbe2449600ddfe2b781b8e602f43dfe7af709ec50d98b1b29ca86fe9a86c6c2e60352507d0bb6379fe4d60f4fc74a8629bc2dfc1be895b9a9f7b85f3aab78c7c50b0e2e771678e5f35b⟩,
 ⟨73,16,0x1c9b3f58d37ac6d1017f1744bc2215898863a0b05970c91493e99507318817cb4e9eb786e79941997c7ed4060d6deb8a9bd343c9b2b8678983258a9dcc3c713cb2fbd67960e8bb39567d7c80237ba88a06e245ab4f7eb8afcbc1764938f0821f1435d213741e06ed08da6ed3a266e5539ce279931484a2aba377ab9c779c2d1eb7625abe104e9b1915fb3e84cdb58e34664bbec1145eaf4b667b6de505623a3d2ed06f4b92c402917f516e9c1abb30358a14c5a39418688dc1b328aa07b758c92d43d2b830fff49bef781bb93ee6c00c9180950dafa78ea625ce8f690558587117942719735a7aa72480ebd047b445844c5e18367a4676a73792cdf23651ff4bcc5d17c3609a443f78dc9a3005b42bab5aa76960024726cd54f3c308aef62009f5c91d8146712859f09c907c78a049ab2bddc477414cf4058d601e8ae81e17900fa43b424ee1d170f1f1d4d45b4d89eaf5dfe1859b6bb81b50d7edee03f95e3f95b717629d404a87e1e621a7189bc51618c4b5c446d3171b8f0b6ad0e5295cca340471f01fed2211920a25943336fc3cfebf4668fac247bf3bdb27928033c38b5d5824e293688df54c1082a02f0f8bf8d4fa747b9a8c706075865ca92e8f85324d71b0f07e7fe77348d507e61ea3d030577fcd4e2ae4ba6fa201f8469d63bd05e0da93763a49103566378c611ab47726bebd0e030c9e03ff8d1bda86290864ba918ff544c909cc9ece26816935c3b936e91868ee4d7d7a1c06193f4e1879f866a0428ad5cdad422ff325d9341371a9f9f0a3e0cb7b3d496242911779b37b52970d95bc426d48b05358e92bc39724adabefff7f335f92624ccec54652e8235bd003069bf44d64fea0ee068fdbfe973d1d216c887800bcd8115649204b78814b756adfbf122451dc27e0dee47ff57d934044407d268ac41ed9b88ef⟩,
 ⟨79,42,0x1305b9ec7fc3b931c19243669b6fc44ab6cce5e848f47eb689f5f0e430e1e52bec2726732947c81eab83e9aa890b2edc492071786952d7f854a32e1b5ab4785b78f7a118a68c25049c8043f98a70762d872d8219485b4ac3c094cee987571d1a3e9bf3c9186c1fae79dbfa637d8a1d2c7eb0f2de9eab2e5f5e938665dc5aac3504e30e559cf5a02f669a3e4ba4292cac3c186b7ef230b236918c54b120cf839958c7e5d7e0366741add41bb0071f604e422910e422fabd56fcad2e41facbe86b17c699c3ac0dee654e2b9c164fa2f1080755bf2242efd7fe54734278ee2cefcdbe60760ebc6c9411bb2ad455b5d2d3319895bb36f154d791cf6a4e529c68a56aedc893c9647265643529c60bc573bfad221f9f90f799d4904c59467fc6c9cbb9de32536b8a9330cb1057c80a9f8b07cd989327139aff809d28b937689cf5a02f669a39c61cab24a79da49317b0028f9c2c3e9e4673a623617ecb01099ccc8fcad5933c40da26e63f59c1c033b396a089e0389a31873474c70c114a517443c6157347434150603c5a33faee0b6a2a17cbce0a6aea84849e704642540b5a90bb5923837446e4ae806d3694549211336292652ef2419102c6d76e69412d70071c0de7d24dbb069cfb9e9e86bfc58bad69ff022f87b94acbe6a6660f6a877ef93d0d0ca13f14b1c35961415891c118efbf282c520728645e923adfdab4833c5d56cc3dcc02e47ac28e0f1c89189223440efa3228896b3dee2aac6ce3bded17633859a14a703d5824ef270841da7962826bd055e40884068941adc7cc736319ea83caed342182971045f43446c68fcc707501ad91d346a9f31d0121b539e5181d48e0c4310cbe1e9768fc242da494732bc759e505b63d5c5e757cdfba2ed185902986325cced89846a0e97f5604d3862b03500747d68803eab4703837f2628e3f17aec0876b425f653271586e2945e835f6d70cb529bc82baf631cfde3ee7b9c5ea0dca3e54abddd987bc3e3af28762ffb73b7607d98ed23aa3c5c53ee37ebe16b3fd5e099d0717419ec229d114d6e3d16b2024d1e4b5eeaf6174e647f759848e9b8df4a6fbba8d2538c6f21b9dffb⟩,
 ⟨83,13,0x1463155cfd3477dc54f8f427b2f4fa95aa3d4bd2ce87372378cdbcedf99f915470ddc8d929f959eaf448fed802467137a6d8fd30557c7459d286597087b9bee1f64c1609982e05525fe83ed8f2d7c443b111a201df4252ce4c5ad221fbbda7635114b0ff32a7ab4cf8112d0c0a41d0467b869d8049cd5231f76e0c178ea51dff3418f16c557af9d2ec5a56900ac6a282e7ed6b5ff9ef2ff2b824363c96878072286fb9fc60425e74853b1f487ba7b85db382e858b902266dea8d9821e004109047d73c3aaadb63b000f9e89299a49c318e180b90ee228df4893318a97b4c57a5870a352f450e876ca9efeaf6653a45748d651ff62d751f419c52a506507c5686d1313e201dcfb440c256a1801db1ac302b9281737f90ea8ce7599f98171e5a644723d3124ac7551f7840ed298369ffc0caa994e6e32e6ba6d85ae268339be1a9d6217889e8fc2c679d1f721f1fd33a4e2f9bfc64ecc144548a203bd627cdc068ae8f4c66c62cd72e8f7b068044e6da7731fe77797072dc0aa50ee86115360dc09a8fc27f068552cba17e70e611ed410e7e52437c90802e57ffe6579833c9fdffc9017cd0392684dc676c70401693af692805d5652f85e4ab9fd95d7cae63078549448b5151e2a978a7cf9faf31c8274a41b7ebb625f4be38cdc983a14aa22ecacaac222e9adc1b8b7239519404ceeb996899371700d98b399c63e729459267e04686fa0164eb4f1be55e7caf756e32e8344c8bbecae19d86cb6b45da3b2c855ecd9eb746d42beb571009da4c6e1a753102e95bb35596ca12cc0aeb4cc7013618c9302b23cd5fea273999212243e0be025a048d7e741daf67137fd30237dce79fa50bb999ea98a65af0c084937bbf1ee1adb35f6a8568fa711483d23c771b62b128c6bc1569e99d8dc7a85930e3e7342fb16b3756fb6428598e51bea7a1cf991b75f490dc62ea911c5aeef16640016dc413808c4c75a85aef6ed662c883fc8defcdaaf0b7a29ad436a0d113e02956d6c83a0b91441c0efe918a471c2827e5a830dda9870b95e7403a5e1811acaa64c7ba4d9e130a11ed2208e8d49534c060c3bc904a093149a41a5eaa5fe6f41a5916e1aa57a309c32dad176e45df6570cec3598a2efe040bb2530922bdbc853d14112f243d0d001135d17fb3db33fbc47b549cb89cce8870cbc28a916836f86e3b7ccd54ec4570bcae7c15c73dc035f9d⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p13i0 : (stored1p13.take 14).all (genuine 32 13)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p13i1 : ((stored1p13.drop 14).take 3).all (genuine 32 13)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p13i2 : ((stored1p13.drop 17).take 2).all (genuine 32 13)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p13i3 : (stored1p13.drop 19).all (genuine 32 13)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p13 : Valid 32 13 stored1p13 :=
  convert ((combine (n:=14) portion1p13i0 (combine (n:=3) portion1p13i1 (combine (n:=2) portion1p13i2 portion1p13i3))))

def hit1p13 : Ark.Hits := [
  (-2261435,-111,13)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn652 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-652) 138=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn514 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-514) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn474 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-474) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn437 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-437) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn398 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-398) 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn357 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-357) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn319 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-319) 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn278 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-278) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn241 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-241) 43=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn198 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-198) 36=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn162 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-162) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn122 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-122) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn85 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-85) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn54 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-54) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn35 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-35) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atn17 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) (-17) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atp22 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) 22 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p13atp442 : Ark.batch (row 15630000 1 13 hit1p13 stored1p13) 442 211=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p13j0 (X : Verdict) (v : ∀ y ∈ hit1p13, X y.1 y.2.1 y.2.2) : Pane 15630000 1 13 (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=454) (r₀:=(-198)) (m:=851) (j:=1305)
      (stitch (l:=(-652)) (n:=254) (r₀:=(-398)) (m:=200) (j:=454)
      (stitch (l:=(-652)) (n:=178) (r₀:=(-474)) (m:=76) (j:=254)
      (stitch (l:=(-652)) (n:=138) (r₀:=(-514)) (m:=40) (j:=178)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=138) (b:=(-652)) (by decide) tested1p13 survey1p13atn652 v)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=40) (b:=(-514)) (by decide) tested1p13 survey1p13atn514 v) (by decide) (by decide))
      (stitch (l:=(-474)) (n:=37) (r₀:=(-437)) (m:=39) (j:=76)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=37) (b:=(-474)) (by decide) tested1p13 survey1p13atn474 v)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=39) (b:=(-437)) (by decide) tested1p13 survey1p13atn437 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-398)) (n:=79) (r₀:=(-319)) (m:=121) (j:=200)
      (stitch (l:=(-398)) (n:=41) (r₀:=(-357)) (m:=38) (j:=79)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=41) (b:=(-398)) (by decide) tested1p13 survey1p13atn398 v)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=38) (b:=(-357)) (by decide) tested1p13 survey1p13atn357 v) (by decide) (by decide))
      (stitch (l:=(-319)) (n:=41) (r₀:=(-278)) (m:=80) (j:=121)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=41) (b:=(-319)) (by decide) tested1p13 survey1p13atn319 v)
      (stitch (l:=(-278)) (n:=37) (r₀:=(-241)) (m:=43) (j:=80)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=37) (b:=(-278)) (by decide) tested1p13 survey1p13atn278 v)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=43) (b:=(-241)) (by decide) tested1p13 survey1p13atn241 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-198)) (n:=144) (r₀:=(-54)) (m:=707) (j:=851)
      (stitch (l:=(-198)) (n:=76) (r₀:=(-122)) (m:=68) (j:=144)
      (stitch (l:=(-198)) (n:=36) (r₀:=(-162)) (m:=40) (j:=76)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=36) (b:=(-198)) (by decide) tested1p13 survey1p13atn198 v)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=40) (b:=(-162)) (by decide) tested1p13 survey1p13atn162 v) (by decide) (by decide))
      (stitch (l:=(-122)) (n:=37) (r₀:=(-85)) (m:=31) (j:=68)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=37) (b:=(-122)) (by decide) tested1p13 survey1p13atn122 v)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=31) (b:=(-85)) (by decide) tested1p13 survey1p13atn85 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-54)) (n:=37) (r₀:=(-17)) (m:=670) (j:=707)
      (stitch (l:=(-54)) (n:=19) (r₀:=(-35)) (m:=18) (j:=37)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=19) (b:=(-54)) (by decide) tested1p13 survey1p13atn54 v)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=18) (b:=(-35)) (by decide) tested1p13 survey1p13atn35 v) (by decide) (by decide))
      (stitch (l:=(-17)) (n:=39) (r₀:=22) (m:=631) (j:=670)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=39) (b:=(-17)) (by decide) tested1p13 survey1p13atn17 v)
      (stitch (l:=22) (n:=420) (r₀:=442) (m:=211) (j:=631)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=420) (b:=22) (by decide) tested1p13 survey1p13atp22 v)
      (apply_pane (h:=15630000) (g:=1) (k:=13) (n:=211) (b:=442) (by decide) tested1p13 survey1p13atp442 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p13 (X : Verdict) (v : ∀ y ∈ hit1p13, X y.1 y.2.1 y.2.2) : Strip 15630000 1 13 1 X :=
  of_pane (span1p13j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1p13
