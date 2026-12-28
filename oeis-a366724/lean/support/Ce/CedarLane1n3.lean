import CedarSieve
namespace A366724.Cedar

def stored1n3 : List Ark.Mod := [
 ⟨5,3,0xbdadeb⟩,
 ⟨7,2,0x194a3e1a6c4e7⟩,
 ⟨11,10,0x1a601b6a18f262aab6e5dcd08643ddf⟩,
 ⟨13,11,0x181da3ad494b5ca79d5eb41b5776d999fe7ef407bfa⟩,
 ⟨17,8,0x1fd9d6d97ace6aa2b71cbedda76b1e3d8fff7d5e7aa8d2d372dc75aff462e4c3317d5ecef⟩,
 ⟨19,3,0x4697b8e616e5228e617cf50c793f554eb7fdd7f26f8367a989752b7aa740f6df50d6ef63e8c3b08a2fd65ab174⟩,
 ⟨23,18,0x168f00bb9767e48c8bbe52226c6378f40d27a420b2cb184686ecaea2dfc346c82504758217167daa5c63ec769a7b163c2c1ebda3bf33d185335f8255f2c7fd81fd06a⟩,
 ⟨29,10,0x33ba514c960b03554b3e2bae938a1c880f3fc79597e434b0e4dffb2bb97a0d888e922c6cfeb2d44f1f9bce9f1fcc08e2edd0d05a8f9687eca805d3b7d5854eedaec41a1638fa73f68aa17fbf478067dcf9ed7d8ea886472f32965f614df2dc56cc37e659af9e475bfa⟩,
 ⟨31,1,0x11d2415982e7bfc5e2f29d084231794fe089f197eecb93422a1b49072546d98a7298340b4cd340fdd44c4827bff38e310720bd78d560ff862df74929476dbab8050d6585c7826ba45e39629bcaac0527fdf925f0830b65f24100a0f954ec7222147d366e5707575bbe03ca9be606caa05ab7566e33116c50a⟩,
 ⟨37,22,0x839a5c31bfab7b82efd34405958f9bccc95ef2a6a77b85158748e718af8d76d73c2200debb0ef6ad1d37cafd0f59fbcbcc7bad7ef2f31ee7acdf2bf4b568e9c3be11006f5dd7057c6bb68e718ac3a6a77b859579bccc95eeb1d344059705dffab7734b86368431d5ddfce038c6f6cf3de5c457398d1fc58cb4e93a4e4fc77b7c4f7f2463364e877b8595349df246336f89efc77bd2749c9b4331a3f8b195ce7bcb8b1bdb3c070c75777f38⟩,
 ⟨41,9,0x120b774a323d41cdf67056a238c9f3c9bece0ad41df76144dfad22fbdb5d4dcb2954fc27af0c1d50de0df9e51d9aea6772afd133b138f3082cac8f7a37f7409594973ebe38e598844c5df44a9fba49e7f5d3fafb6acbf9cefa9b13b7eedbee4e4ef8ebbbe2477ce1d1dafa667cf1c4deec96a34082de546189a0f9839bece0ad4b9f9c42bb2f0262f4640f8b4a11875bb450d6559bf845353560fe67edaaad8647ca0b5b563dc8de5505274ef0fbf761f58dfce32d7eebf03ff37c6a3cb03ff6e51438eabf08bc3d7b5f4cce1d1f775c7dc48⟩,
 ⟨43,39,0x18dd0193e0a275f06cfe89959726748f1d9052265eec2594844f3c224d81156bd97649fce2edc1c7d842041885bf4029a359b5eda9db39b74011279e3b6abc7bb9c239e32c6a6eb2c6d2be78faf4c1fed60618fd97dc14f1a19c40410d3148456ddf109613a9cb46262899666895e0d5402cf452fd5820b1d3b8d2a94c0fd654c6056ae86765190d4888e9747eb1919d882e6861441f5fa2479865ec954e4c97f1f6fc3eb4ec7accf7f6b55018dc0c2ecc3b515ad73ce7c63c015e1921da10b1e7f52873b52585c714cf86458f6425a16b9b02cbcc233fca68197c40a09df4a83ba7d9726748f12⟩,
 ⟨47,25,0xf25f2f306b6f82dcbd242e40baface21e9664912922c2e9da5d487059fb7be3a13200b9dfc9853fe58e7425b037ce0364ea7be30d54e637dfc4f9756773aeb8f3f5c3f1cf6a8556d1d9de59a969639697d685c3999288494e20b5428e62b322c84a2feb437877ec5607533960628b98a73e46030b81ad2b8e1e6c2aeea1ecf70cc8407c70b1c4fd3d56f41ac6f5915a1bbc5f12f376c8960c637f07500fe4cf2e2556bcf63e3589ec31131e3f6f6214be40d131669e57d15394fdba362c839fa73f21676aacf62e1b76edaf385f0bc55ba5263b946380d4146df94abe061a159a90bd0d0234fbc290638550b06ac9fd8240279d7063284c8df82a928784c18a9560f5f670103f326e20f53211cb061fb6f1a8357⟩,
 ⟨53,5,0xe2ed5c9153998d925f740ae6a29fd0e0d4dc4e8ff68e70ecaf35dc0d7d8ee7bb7af8d7c6491bf0bdbe32f2aff41e274ba46029cc60d7c749179ff674b4cc37cf817af62878f71ce5175df865c434b86197158713bcc8caf6d6c6549d373d785d121ecefad88104990ea59c6b159087ed286022d5a385e9be46bde0e44ba5786769fd09aa093d370491c3dc2f5911e3be63f755391801a8326b47dee871f3368a22d2aa379473b4d30351d5aabb31bd4dfe5eca24547fbf687e7c819921ff815490e0466e8379134a8091e85ddcfd3f6a3bca7bad91cbbffd0f47911090229e9cb1dc337f23fc260cf53d2f2bc0921dd764f263d2ef9e6977c782b46996d81ee1d8455d29950ae6677f0fa8bb8be426f858445bc2e74ad5348cbd9e7bfe9d4c46ede676cc63742680c56d764c6adfd2c3aa77145c7580667c46317f40df1588ef0f78e0c536e8b93eedd95823f33f144b5a479c120eb0e11b790d0887a6d7d7⟩,
 ⟨59,24,0x194ce6949e051c95ca40a8b87e2acfa852b8807e990f1751acf7b0722be6ff6ca8c24e521ee73d16af208e004b519e67641d7f96277b70d86dca1fd724f6be15fec151b445cd70401476d906c7566b75500db0eea05984a7acfd0cc5106a538273119e9c0158496dd817a9341050dc2f040d939e174c0d45ba93bcf830ce58d4ca1d50594507507a743eabf1c89e2c12296392e967175eb798cae61d773bae7dd98c69f2ed3a36e5f41c5dac131bc8ef1adf457f73bb1188093dab708bb6fecfbc0f2853bb3fc075105f72325dbec650c2eed69b8f82714355b9d45c54a953f8ad367afe4264935e4317fbcbce181f88cc38491f8944152b473f2f3eab551796cb258acda2c414ffedd57e5cdb05be584cd0b72625197caaba14e2bd3e71558c9fbe97f3c5e19d9ac5a7219d73d99dba18d53e33f95ce88bef4f4feb748d21cb87b344234dbaa1c4723753a1795307c5ec78a0598dcfeba76f9b9530f34d0da929824a7ba447e7f798b9bfcc38216fd1f34a8c24e521edfed825e9cf2a874ecf99303d7292d7ebd6ea4ef3e0c236b47e9afa64d72edf266e3b31b66fa6adea3c640ccc02d3c2be2c6ffdb0ce6ea4ef3e0c236a2⟩,
 ⟨61,21,0x1e9b0c8faec5efc51cc789994f519e93ae23e6e5de8cc2bf4031366b9340ac5baf5c4a56e7fdcd17996cf66bef7088018526a5bf6d147f5e39a9a3ebbd0f50cee7c6a02ae5a12942cbbc1d5bcf204da1d264f7a0fb1df018f158e25abd1c3c5771973bc856cda2bed08d518e15672762212579018bb1c8ed6bee54d6a74de7232db93a486e9fc108ca515683478de698d9a5dd67063c5034324af79dabb6be7815beaa5c0ed66001b767628719de7e0a2efe88bc1bb279c8fe91aa1a295345d4af9b7e02f8f81f5d4c4d4966884c01eee6ed0dd322572ce22d23ef4d3fe5933c4052695d2c701a50b85a452f7cdc9cd50e1ea4845d9a9c3c09dfd854dd8fe7c5059bc4366d9c9ff55f1c6b5e6e588c1e121f6ecb05c501c0dce2116eee2df6ff158d707677fb984d5c5052c9da9f9fd6791ba00769d9e1e9d4cdd305b09aa7dca35e1eca347a111c3f1a1defb108773fab48e4f3822440051f07b75e09fc8e697d0ea1191baa68a953d8c0658bfe33fc13e2ee79fc5907d2641ee7c252480bda09b2961bad90e443bcd6ce899543db1e1722faf3c71208f0a42572c2fda24ecee8ed7a3a5eb546b78e851c947540407e4be016ccd82f2054c553ae09f1773cfe2ccff459e4b5d174d42eaac0070238f5125⟩,
 ⟨67,44,0x11a898aa4ec492fef04bab7226e709aad31ca47cbedf61a6eb33ce56d61325fafdb807fca6ca9636d5e5ede0f99f6e1622aba996cc973bc5728c5be20f00baaefd23e436b8079c8d1f90157d0a3d2ad42db9716760f68ae76af7bcd6b322636ccf780e1282bd875a0d479df6cde8969ae8712a9228b4ec06f633ef1cd7859e4dfbb9162da67c05de615b7e2b479f2c80d2932da15acfc22b9c9ef5099bdcd3ef41c34071be5ea0d02acf969bfc65d06cfe45d81639ad94c7aabe3f9a528f879e68ade996ccaedf8ead7959fec99a475008e487f973fa6b949b7b8c8f8596137c8aa3fdb30c6afe9bda540e95568620dcaa722ded1d3378c9ef86bdfd34d3245106e82dafe84b7ba024552a35bd216a5ed0f99b330d912fbd939666be9c2747b1fcb6716c4ceec6f5ce71c59f01780c4f645bf1d9d5fc5ba471ff2df6a31afe565e14c74837909fb96400339c1cc98eb5b298f5f9176050e760942361d1055b4f351e8c9afbec625792e5562c4bf1b3856e80d4ff0380db9c609b12b09450e02af796f1df66147c4c6a762164732158932c6f477f267f3bbda1587a8ee44acaa9d6ffa8dd0b57454accde0596e87f1774f77e2f30f649aaa888e71450498d8af8f9c92d81b168812917760cf92c73962cba2120940aa09bd24dee932384df0957c86cc42eb571f535ac52494abe8814090f564298c6d6ab9aae21b831ed42b8d8f7f9176050e6b653571e12af90d9885d294fcaed7a60a3181f4d2176f854eff7eca4f521733be3531609b89266e14cd4a76⟩,
 ⟨71,20,0x14cb04945621f887250f0067947da940ae09fa17fd721bc4286010cb528fdc854ef1e0455abac4067c8827a8c3b2008ec04eaa1cd50167e6b71f4e8ed16dd788199066917fe43f6b9e31195a6ccd94499dc5193d61cad00624ffc477a9f26b3ba8a7026904dddc4b700517a087635b6968c2b4b429d561a21a43505db54a9f3da6c7961d52da2d9a6245ed97bacdcaa710837f1e034207266964a826b5e4c7ab967993ea87000c5b58e8264249e099a15895acc908d4034107bc0c72d59fba049119617e12796710c745d97d49e5cb86b588cbc2b1a78489220664287f24e51b55c87d3be9ba30f6fa9484e449a24b9cbb9d9cc44bb85f2bf1d30e66850be75aff553dd7c558688d9f05dc0c9fb715c96a4a186a89a86b90d76ab93afae3eb12f587d79a97ac605b259413e47937782592f46d961500b8774e59f961ca55481fec840a4cf09ad0e537c7d894d9216f003de31dc056bcc19181c4af7894d513c8c84e30fac80da8650883170acbbc28ee0a0d563da88c3e96d67e1491557618a6f0b7f06fa256e78ca15ff5dd5567b74feaf3e38513f5560170c1109f353b138546644d4bf4f78aad4da2998cdbfb3ec9bc3c66931e5c62fa2bb4622a758d8be5875f8c1aacdef1c944fcf17f62e7a43adc5dbb04a4d239e442b0610cd1bc33a8b0bcb765e8e32a20bf5a9b5ad5ac0f28bd53b29a715c735bd33cca5685f6ee7857a0f456ed490bcd9cf4c996375258d6f4914a224218c985eda912a59b37b5d3119ee2401676a4d6f4cf39d94d38ae39cc6390533ed48ec0711ccab3553edc549d45bf14a07effa5447c2ff4f7cbfe68c40ef1358c6411004dfa7ea3e443e2e897ca2197aac83eed01491e52337d825c0bbfd647fc45d⟩,
 ⟨73,16,0x17d3f54c113ff18db779da0f34b3bcb576cb592624ccec547bf99afeb3923fd6a60ead89db7617ef0df8ecb11dc867af3f9016b75adf95e22fd4e8f24e8ce76998e6470047ac11395b0a67cbc2b707f2d0343633e2fe353e9d1ee6a1dc1f958998d8768448a5a9ccb3c15b9bdcd817af46ef96dc687a168a12cba561133fc9bc1142cd91e8ea54752835840b4a59cf500958d58640dd65a4453d23005e52540a6879a9873225b30cbb1b9ceb887af53cd2e3bd696c3797a855032ae561dadd97bccdaa6727c24e57dea8d82760822cc619d3c4ff38cdde0319857842bc1454498c9d5f0b18e5cba1d65b455e76de265813a973a5f17c4e142131cff5fccdc5f5dd59116b7cff29adc1555adba410d05556b946d05e98ca7d5d3b6cd98f6363fcee074306d934d9bb55bd77f48743656dbda2bace7c15cd2d31c47c5bd8dbf57f025d90ff100ccee9fe896ff01f1c4058898859db43accaef9109b88c538b05807a99e3171ef7da34ef736350f5b82b4c5e8541334c127d583ca8620ee81a0613a47d00fde73a11e196c45867935f50e2e830b94503895454fca07e89137512cab1c739681b7b28fbcf445465c3da1d71f9dbbfc6f1a0156aff21dc512247efd692bf4b5ce6a4429d523657041192b8aacabb50dc49d65f1de821b6a19ad6225822f647aa6b5a316c07ba72237b58e7500e651f221f5fb7fcf6f9a7ce830ad04450258dcffa196009c0d88295080bd8bfba035d097d0dfa999980f82e9d38edb9ea8b69afc388178668172c9ded23149ed8d17076cbc8bbbf91c74446a6b172cc8690d6620be90e0db61dadd97d42a8195720d4052af3e571c625378164f911f970fb8c34b77df8fef68d789110cf311216a98de5980de7e620a92f2ee36bd2f7fafb450566b155a0db2c27b5945c46ae362d3695855a1b4b7f384⟩,
 ⟨79,42,0x1a2976be6554b56bf45c80b3fba3081710708f4a86d642b3c7d1c60d5ba1856c805e53c82dec24303d5a0c2c571d50f4613a13621d0235c04796538651bab3c3ef0067f73ddc3097448640e5ede83c1159c10707ab999a2aec3309eb4576011122a07ac8a447fe1a28391875f0240ef033a3b973288b8946007695b73bc5f61733af3ff68f09e0ad5d0fb4e5acf00643e3e0da5d780881932429d3b94fcb595832081190923b2eeff35edca493601c2d03ffe077cb906c6c7b4b397a5a9407a06e20c5232cfd087c6b538801b6b028c39016a95fd4afe3ab6cdf24e143a2db6b7aa44da3a34f4b548e1bbc15222e73746276dca00c3702ed46658d938033acb9beb5b8c20b292f9d3d7290f2ca6cb11df232067334c14e6a5b4930a3bec7347fc89f512b5dec6fc83d1e325e58c35398d60099ff8938813be9bb53b0f41fe9d423bc8a3b1b4c4a4a089bf6af7f30f482c421248e7c1cb19845e59fbd125faa454b57e030ebdf8f43b44d0b3d3901585ebe9e2396c4a603b872ea3ae91fe26b723956b5dc3a4617bd9777966f836975e72d6780321f3833f70b4f186c99b39ba58aa4f3732405fb9ae31db9ce70942f359d2db4cf090e28d257c0b03621e73a0cfed8f511e257f64551bc97f03eab25e143f30cd38f144d11e707c8ef01914e03c3c98ae4bde35961dfc53bf47b93030891796635b64848780b60d0e387159494462d1785e056eb59bc90cb02c667798c2467045b7f5e9462cdc2075792eb5fe5b450f27f296e6f2fbed8d301dc1f0207f365c5739fd25dc03aca73d8a7ed873c6b630d09f00998aca3eb722ac25968090527b5dd464ae9d3b51f368003ed336f1b77e3351534b3a9161559b4c98e09724656a72157e49d14a8e98a822780e268c61ce01bf34b34e2b9db97816c30efa5eb3d29645dbe20663d69cff349bda5c9b2687c79cc4a33349ab8781361cb60865216d2b1856ba722fd034d4a44eed50c2d8912cb59fcc5a84bc159ab29fd1df18addd02f3d9b74b5d39406b1f6b331323b987f29251d6793388f0aef96849b41453ba62fb2e5da8a7d47a4f072b1388531781650acf7dbb2737ecec91⟩,
 ⟨83,13,0xb4091afce83b5ece26ffa840001a56da72bdf00c984a75e24497c2f92a683923ecfbc54f9224f3706d159ff75b4a315230b03b4dad83660d764906f03caa67c88701e515808a2fa0edba0f03818fe69868076661d0803e3a7c21b4f71861e31234d04b0aae9dd79b5f4ffa6f0d89023f682b9087458a65ce4ce687e9fa333c2374f8ad160d7e79272c11e12bcfe2a1264f00381550e6aaeae9cbc9801c7d8925db20d92135b47d74994b9164838043418a657ccbc65cc2a1c8addc41c68423de1d249d1434d93e35860dbee390ea47d4ab012995435a417569d2f24f52fd228dfbba09e75a01019747a897584ac215f2fd8b8542b290e01ab839a276d37be538ab7cca0ecc80ff5e6f3240690604132f1d7f62ae88c2207d4204bb666f3aebe6beec8db4f0fd5bbadb582f86e7aad8c6b44cb174efc34f975190fa26e6a45a7df1a499e4207efa54495995faed8d2baaf2fb40f8ad2cf40012223ad8bd2a70c1995e66845b13285ac8423415c7c4b05b7e9ac6518bf24b6237c78f5b9565629bcacb5d231a0d003df148d2fd1d4bb7d0bd079daf6974732a32ad36ac04127b18314a64d3c1fc86cc74017e023e06a0a19ae08cf15337acf0726e5b4695382ea7ee6db144745b2afbf51a58950b264069f6c239c60a68702a7eaf8fc991662602565f4b3bc2e52338b385982b35912bb1eaf25eba8dcbe455da2107cb54cffe721195b115c520fe5a10e9f91fcc1d660cabce741d32815e80155c60832dc7142f701c168b733de219df47dafcf4b77e0d6fe090ddc40925bfa1b0898152aff0721552e0a962e260fdf26cddf4da722647dfd830e9d863d1f8b0b9fd20822879721c7123e8932151c9aab0e56c2e506277635c1ce4cdea7fe9bc5959a874804dd6edb5262dd74ea4c3aa3dbcb6716a10e76ebb20d0ad35344cd4186ee918a471c2827e68b89354e36a2f665f53022b9ab2087c15cfa4157174a79cf22cd6e0d1f1f3d71cdc26f43e377068b5ff99c213c70dec65fe7ae5f3fb61ee3366e275ca0399c71a2864f9356500c6356eac06c40510a1d69d59dac15408cf59e79e50648076dbb2921a40ed41e4a9fd1cb0c7cf82fa48dc3cfd1943468a34a48ed81686b94073cfed87b8cd9b89cdc59c3c6bdf57cb5ed08f3bb9c7bec4ca4b2b3273b32a66eecde01896c6ba94c8b96e8bfe3eb870a3643a3d520ab7b9d7ea3e59⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n3i0 : (stored1n3.take 14).all (genuine 32 (-3))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n3i1 : ((stored1n3.drop 14).take 3).all (genuine 32 (-3))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n3i2 : ((stored1n3.drop 17).take 2).all (genuine 32 (-3))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n3i3 : (stored1n3.drop 19).all (genuine 32 (-3))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n3 : Valid 32 (-3) stored1n3 :=
  convert ((combine (n:=14) portion1n3i0 (combine (n:=3) portion1n3i1 (combine (n:=2) portion1n3i2 portion1n3i3))))

def hit1n3 : Ark.Hits := [
  (3100492,-50,-3),
  (4020787,-50,-3)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn652 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-652) 213=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn439 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-439) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn402 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-402) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn362 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-362) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn323 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-323) 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn282 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-282) 24=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn258 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-258) 17=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn241 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-241) 23=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn218 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-218) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn199 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-199) 18=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn181 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-181) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn162 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-162) 17=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn145 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-145) 23=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn122 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-122) 19=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn103 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-103) 29=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn74 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-74) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atn35 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) (-35) 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atp6 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) 6 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atp43 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) 43 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atp81 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) 81 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atp122 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) 122 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atp159 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) 159 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atp201 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) 201 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n3atp238 : Ark.batch (row 15630000 1 (-3) hit1n3 stored1n3) 238 415=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n3j0 (X : Verdict) (v : ∀ y ∈ hit1n3, X y.1 y.2.1 y.2.2) : Pane 15630000 1 (-3) (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=507) (r₀:=(-145)) (m:=798) (j:=1305)
      (stitch (l:=(-652)) (n:=394) (r₀:=(-258)) (m:=113) (j:=507)
      (stitch (l:=(-652)) (n:=290) (r₀:=(-362)) (m:=104) (j:=394)
      (stitch (l:=(-652)) (n:=213) (r₀:=(-439)) (m:=77) (j:=290)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=213) (b:=(-652)) (by decide) tested1n3 survey1n3atn652 v)
      (stitch (l:=(-439)) (n:=37) (r₀:=(-402)) (m:=40) (j:=77)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=37) (b:=(-439)) (by decide) tested1n3 survey1n3atn439 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=40) (b:=(-402)) (by decide) tested1n3 survey1n3atn402 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-362)) (n:=39) (r₀:=(-323)) (m:=65) (j:=104)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=39) (b:=(-362)) (by decide) tested1n3 survey1n3atn362 v)
      (stitch (l:=(-323)) (n:=41) (r₀:=(-282)) (m:=24) (j:=65)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=41) (b:=(-323)) (by decide) tested1n3 survey1n3atn323 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=24) (b:=(-282)) (by decide) tested1n3 survey1n3atn282 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-258)) (n:=59) (r₀:=(-199)) (m:=54) (j:=113)
      (stitch (l:=(-258)) (n:=17) (r₀:=(-241)) (m:=42) (j:=59)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=17) (b:=(-258)) (by decide) tested1n3 survey1n3atn258 v)
      (stitch (l:=(-241)) (n:=23) (r₀:=(-218)) (m:=19) (j:=42)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=23) (b:=(-241)) (by decide) tested1n3 survey1n3atn241 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=19) (b:=(-218)) (by decide) tested1n3 survey1n3atn218 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-199)) (n:=18) (r₀:=(-181)) (m:=36) (j:=54)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=18) (b:=(-199)) (by decide) tested1n3 survey1n3atn199 v)
      (stitch (l:=(-181)) (n:=19) (r₀:=(-162)) (m:=17) (j:=36)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=19) (b:=(-181)) (by decide) tested1n3 survey1n3atn181 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=17) (b:=(-162)) (by decide) tested1n3 survey1n3atn162 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-145)) (n:=188) (r₀:=43) (m:=610) (j:=798)
      (stitch (l:=(-145)) (n:=71) (r₀:=(-74)) (m:=117) (j:=188)
      (stitch (l:=(-145)) (n:=23) (r₀:=(-122)) (m:=48) (j:=71)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=23) (b:=(-145)) (by decide) tested1n3 survey1n3atn145 v)
      (stitch (l:=(-122)) (n:=19) (r₀:=(-103)) (m:=29) (j:=48)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=19) (b:=(-122)) (by decide) tested1n3 survey1n3atn122 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=29) (b:=(-103)) (by decide) tested1n3 survey1n3atn103 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-74)) (n:=39) (r₀:=(-35)) (m:=78) (j:=117)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=39) (b:=(-74)) (by decide) tested1n3 survey1n3atn74 v)
      (stitch (l:=(-35)) (n:=41) (r₀:=6) (m:=37) (j:=78)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=41) (b:=(-35)) (by decide) tested1n3 survey1n3atn35 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=37) (b:=6) (by decide) tested1n3 survey1n3atp6 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=43) (n:=116) (r₀:=159) (m:=494) (j:=610)
      (stitch (l:=43) (n:=38) (r₀:=81) (m:=78) (j:=116)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=38) (b:=43) (by decide) tested1n3 survey1n3atp43 v)
      (stitch (l:=81) (n:=41) (r₀:=122) (m:=37) (j:=78)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=41) (b:=81) (by decide) tested1n3 survey1n3atp81 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=37) (b:=122) (by decide) tested1n3 survey1n3atp122 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=159) (n:=42) (r₀:=201) (m:=452) (j:=494)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=42) (b:=159) (by decide) tested1n3 survey1n3atp159 v)
      (stitch (l:=201) (n:=37) (r₀:=238) (m:=415) (j:=452)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=37) (b:=201) (by decide) tested1n3 survey1n3atp201 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-3)) (n:=415) (b:=238) (by decide) tested1n3 survey1n3atp238 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n3 (X : Verdict) (v : ∀ y ∈ hit1n3, X y.1 y.2.1 y.2.2) : Strip 15630000 1 (-3) 1 X :=
  of_pane (span1n3j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1n3
