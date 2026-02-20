'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {".git/COMMIT_EDITMSG": "11f882ae11b20b0004adc3f772cc5506",
".git/config": "50dc9d078a767240c45b335124dfeb3f",
".git/description": "a0a7c3fff21f2aea3cfa1d0316dd816c",
".git/HEAD": "5ab7a4355e4c959b0c5c008f202f51ec",
".git/hooks/applypatch-msg.sample": "ce562e08d8098926a3862fc6e7905199",
".git/hooks/commit-msg.sample": "579a3c1e12a1e74a98169175fb913012",
".git/hooks/fsmonitor-watchman.sample": "a0b2633a2c8e97501610bd3f73da66fc",
".git/hooks/post-update.sample": "2b7ea5cee3c49ff53d41e00785eb974c",
".git/hooks/pre-applypatch.sample": "054f9ffb8bfe04a599751cc757226dda",
".git/hooks/pre-commit.sample": "5029bfab85b1c39281aa9697379ea444",
".git/hooks/pre-merge-commit.sample": "39cb268e2a85d436b9eb6f47614c3cbc",
".git/hooks/pre-push.sample": "2c642152299a94e05ea26eae11993b13",
".git/hooks/pre-rebase.sample": "56e45f2bcbc8226d2b4200f7c46371bf",
".git/hooks/pre-receive.sample": "2ad18ec82c20af7b5926ed9cea6aeedd",
".git/hooks/prepare-commit-msg.sample": "2b5c047bdb474555e1787db32b2d2fc5",
".git/hooks/push-to-checkout.sample": "c7ab00c7784efeadad3ae9b228d4b4db",
".git/hooks/sendemail-validate.sample": "4d67df3a8d5c98cb8565c07e42be0b04",
".git/hooks/update.sample": "647ae13c682f7827c22f5fc08a03674e",
".git/index": "9a2741194f25510877d3723a2ff31ab6",
".git/info/exclude": "036208b4a1ab4a235d75c181e685e5a3",
".git/logs/HEAD": "6f1558098dfd8578f3aec266d345ff28",
".git/logs/refs/heads/gh-pages": "c3d2adad86fa1ea5017f60ee7d692a04",
".git/logs/refs/remotes/origin/gh-pages": "94ba5b282c2229383caabb11a79ef4a0",
".git/objects/08/27c17254fd3959af211aaf91a82d3b9a804c2f": "360dc8df65dabbf4e7f858711c46cc09",
".git/objects/09/b7f224fa27835a95f2f987bf70266c7a98178f": "f32a07a793ae354fcbf06cc8e190714e",
".git/objects/09/d429f565b7eb12ae90c53448494e36d6e0ed26": "a5b4a0999d6f9be228ca12a5f02d54ab",
".git/objects/0b/4cedf82952981fad99c1132a98ca159f7ea526": "02b5019d73b4cf8ad87d94dd89d9f161",
".git/objects/0b/67751ad88c66179cf1079ac08c050980bcaee8": "291405052341ec3833823bfcbc5b4202",
".git/objects/0e/fab29b9eb558cf69891a5882528332985cc031": "b1dfb23bc23388a0c7ce8d766eb6e48f",
".git/objects/1a/d5639713e4efb1a1b7982123dfcb31cb0f11a1": "491c5f45d63279b11d8654d1b4604116",
".git/objects/23/fd4931966861897e8ba76e44e99a74baa2db27": "72e6738802ac7b3466d2a844ff9be42d",
".git/objects/24/ba19ddaca46babe7c8711b9344c9964ee1b1bc": "3363420b4ea272b9a371cd21a76fb582",
".git/objects/2b/952c34573319535c10a330029f0cc89cba0c4c": "f49cdda4c3f5cc5578871871d09d1a3f",
".git/objects/2e/0188b51692f3cafde50cdf84f68edcaead32de": "62e887baae463b4b9ca1db31aaa723b2",
".git/objects/31/f71edf25ea604d252d1de1fc13030d942abb47": "d3cca3b04e9cef1c3c21ee05be05fcdb",
".git/objects/36/f8f67b1b3d21d2d1d1d7b30c97fa087775d403": "e7b3a1ef100eb22daa01f227272886e4",
".git/objects/3a/543830f8b09497f9322f0f069a6eb7a755a7ce": "2915d7819b0498a969a84b1dc496e734",
".git/objects/3a/8cda5335b4b2a108123194b84df133bac91b23": "1636ee51263ed072c69e4e3b8d14f339",
".git/objects/3c/2654b9a95276caac205e30ae471cbdbda110bb": "6b22f7e469fef8462bf107681211ca08",
".git/objects/3d/e5a31f197af18ca35fe0f64cc4cdc92784adb9": "dd01e87497d2ee2b3556da988baed0e8",
".git/objects/43/d36df0cd936657f63f211a3e080c602443b335": "63e1180ae0d4e4e3f3aeaf6d5abb8c0d",
".git/objects/45/779df98d814bc661b0b961be6c6520ce58d326": "28c4a038a4d3929d0269efcd2080eeba",
".git/objects/46/442ca132a4a1799547c10148eebb885e2f3a50": "179e13b92f5b6ea96fb2ffebd25a6305",
".git/objects/46/4ab5882a2234c39b1a4dbad5feba0954478155": "2e52a767dc04391de7b4d0beb32e7fc4",
".git/objects/47/21871fb9bf7f0682d9982b5072d0c71c6172d6": "c7e6737c765e923c3540be68af9edfd0",
".git/objects/51/03e757c71f2abfd2269054a790f775ec61ffa4": "d437b77e41df8fcc0c0e99f143adc093",
".git/objects/59/23f061262cffa2eeec1ecfbbbe7293bfa349ec": "f92e8ffaa20bbe1466c2bd60abaa656a",
".git/objects/5f/fa4a44d30f18cc0699a7589adbe4e87cc2ee8c": "43115127a1a8475291241f8efc2cfab8",
".git/objects/68/43fddc6aef172d5576ecce56160b1c73bc0f85": "2a91c358adf65703ab820ee54e7aff37",
".git/objects/6b/9862a1351012dc0f337c9ee5067ed3dbfbb439": "85896cd5fba127825eb58df13dfac82b",
".git/objects/6f/7661bc79baa113f478e9a717e0c4959a3f3d27": "985be3a6935e9d31febd5205a9e04c4e",
".git/objects/79/ae2d680fec5ff7e5d9c54abf591d269f76ae32": "39dbe66a9d3865ea2c7dfe4ac7ca8a3f",
".git/objects/7b/7b998256fe2d5a98512e837e2671cd8218883e": "32b13dc0025ca29425c5e61c3875ccce",
".git/objects/7c/3463b788d022128d17b29072564326f1fd8819": "37fee507a59e935fc85169a822943ba2",
".git/objects/85/63aed2175379d2e75ec05ec0373a302730b6ad": "997f96db42b2dde7c208b10d023a5a8e",
".git/objects/88/cfd48dff1169879ba46840804b412fe02fefd6": "e42aaae6a4cbfbc9f6326f1fa9e3380c",
".git/objects/89/2af91b23f2b2bb2bd8978eccc597c4a2a3cf23": "e9d2cba15673a3555cf5fa8b5fb67539",
".git/objects/8a/aa46ac1ae21512746f852a42ba87e4165dfdd1": "1d8820d345e38b30de033aa4b5a23e7b",
".git/objects/8e/21753cdb204192a414b235db41da6a8446c8b4": "1e467e19cabb5d3d38b8fe200c37479e",
".git/objects/93/b363f37b4951e6c5b9e1932ed169c9928b1e90": "c8d74fb3083c0dc39be8cff78a1d4dd5",
".git/objects/95/f8154303d114e3764614a59fa95f9e68f9ad19": "8454f5a516a53d782dbc50d1003648a5",
".git/objects/9c/ef668eb708c157b7174371b9a9be077de90112": "1039e90002a01f7a1b480d8d514fdca0",
".git/objects/9f/a562f9129a9c195c351121bb55c6707f806b83": "d85d480c2c30a0ca6ae98003a5cfe089",
".git/objects/a0/e757546622656a740e2bbd413c19a50caf8c6f": "ae3e8d91320ff354a4db506ae41e4f5a",
".git/objects/a7/3f4b23dde68ce5a05ce4c658ccd690c7f707ec": "ee275830276a88bac752feff80ed6470",
".git/objects/ad/ced61befd6b9d30829511317b07b72e66918a1": "37e7fcca73f0b6930673b256fac467ae",
".git/objects/b7/49bfef07473333cf1dd31e9eed89862a5d52aa": "36b4020dca303986cad10924774fb5dc",
".git/objects/b7/d939572a7b5bb0e255faecabbb9fa29d655e24": "130480caab76fabe5b132679427918fb",
".git/objects/b8/74430af225b56664a1f95c145bac142ce70342": "74be912f19f4860ed1aff66b3aca340d",
".git/objects/b9/2a0d854da9a8f73216c4a0ef07a0f0a44e4373": "f62d1eb7f51165e2a6d2ef1921f976f3",
".git/objects/b9/3e39bd49dfaf9e225bb598cd9644f833badd9a": "666b0d595ebbcc37f0c7b61220c18864",
".git/objects/b9/c8ff5d935db664348009c801f9e44de5242654": "34af2e9edd16f5e6ceee96b38a2b3ea3",
".git/objects/c8/3af99da428c63c1f82efdcd11c8d5297bddb04": "144ef6d9a8ff9a753d6e3b9573d5242f",
".git/objects/c8/ad50911bda07c20d406176b85ad0a98fd6974b": "959c75fa064b8c6ff8f8126ca5eb838b",
".git/objects/cc/8e31824c95859ced8543b8af74d9cb8c19741e": "be18bd02e46959f524f642743511858b",
".git/objects/d4/3532a2348cc9c26053ddb5802f0e5d4b8abc05": "3dad9b209346b1723bb2cc68e7e42a44",
".git/objects/d6/9c56691fbdb0b7efa65097c7cc1edac12a6d3e": "868ce37a3a78b0606713733248a2f579",
".git/objects/d7/7cfefdbe249b8bf90ce8244ed8fc1732fe8f73": "9c0876641083076714600718b0dab097",
".git/objects/d9/5b1d3499b3b3d3989fa2a461151ba2abd92a07": "a072a09ac2efe43c8d49b7356317e52e",
".git/objects/e4/b45fc1f3067035addda29106b45335a22cf6d5": "b2f6c472bfd72b0d48ceffa97b6e137c",
".git/objects/e9/94225c71c957162e2dcc06abe8295e482f93a2": "2eed33506ed70a5848a0b06f5b754f2c",
".git/objects/eb/9b4d76e525556d5d89141648c724331630325d": "37c0954235cbe27c4d93e74fe9a578ef",
".git/objects/ef/cbf0ee523d769b37d2577063556860de9f6075": "66b0db5aab6836639bab0c134f6f4fee",
".git/objects/f3/3e0726c3581f96c51f862cf61120af36599a32": "afcaefd94c5f13d3da610e0defa27e50",
".git/objects/f5/72b90ef57ee79b82dd846c6871359a7cb10404": "e68f5265f0bb82d792ff536dcb99d803",
".git/objects/f6/e6c75d6f1151eeb165a90f04b4d99effa41e83": "95ea83d65d44e4c524c6d51286406ac8",
".git/objects/fd/05cfbc927a4fedcbe4d6d4b62e2c1ed8918f26": "5675c69555d005a1a244cc8ba90a402c",
".git/objects/ff/e921ff6e19f3d5c09c5ca8fe57d8844f3931b4": "c54c6ca07a6a4d0044cc5db63ae8997a",
".git/refs/heads/gh-pages": "bdfcf3c5053ce01ee2f776d624806dc7",
".git/refs/remotes/origin/gh-pages": "bdfcf3c5053ce01ee2f776d624806dc7",
"assets/AssetManifest.bin": "d3a111c2f54b6870fc1371490fdddc1b",
"assets/AssetManifest.bin.json": "eb1dbc223ade2334eb31814dce02e93a",
"assets/assets/audios/audio.mp3": "73fdfa1920f97df4cb26903f45d5f0cd",
"assets/assets/images/1.gif": "4cd7b05830bdcaf1e7228aaf0e5934b5",
"assets/assets/images/2.gif": "ad8db43bd2421c1195bcd9ea444eb45a",
"assets/assets/images/3.gif": "052d70554635fcaa8e2214a003d9f327",
"assets/assets/images/4.gif": "b760f90d50bdd616ff19914a7d170e8e",
"assets/assets/images/5.gif": "f4a5760274931dccb0ae17005ddbdb5e",
"assets/assets/images/6.gif": "cf405d238af79afa8f6a56ce1b9ec32c",
"assets/assets/images/7.gif": "d2fb1e9a2755d188dfc59050471b5c3b",
"assets/assets/images/jawa.jpg": "a0378985b4c1b63e8ded8c845654eca4",
"assets/assets/images/jawa2.jpg": "3e9fe8f2a39b34bff7264f971d296d5f",
"assets/assets/images/jawa3.jpg": "8300ba83ca99e10765f2afcd396956b1",
"assets/assets/images/jawa4.jpg": "f458ab6e2ec98765bf7d999073cb8a0d",
"assets/assets/images/jawa5.jpg": "bb0d74f55c25b9c292a282816fb38f79",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "5cb54a95c5fa5fe986c7d9606ca742f1",
"assets/NOTICES": "24e9cdacf225c043bb77fb6e52f06439",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/shaders/stretch_effect.frag": "40d68efbbf360632f614c731219e95f0",
"canvaskit/canvaskit.js": "8331fe38e66b3a898c4f37648aaf7ee2",
"canvaskit/canvaskit.js.symbols": "a3c9f77715b642d0437d9c275caba91e",
"canvaskit/canvaskit.wasm": "9b6a7830bf26959b200594729d73538e",
"canvaskit/chromium/canvaskit.js": "a80c765aaa8af8645c9fb1aae53f9abf",
"canvaskit/chromium/canvaskit.js.symbols": "e2d09f0e434bc118bf67dae526737d07",
"canvaskit/chromium/canvaskit.wasm": "a726e3f75a84fcdf495a15817c63a35d",
"canvaskit/skwasm.js": "8060d46e9a4901ca9991edd3a26be4f0",
"canvaskit/skwasm.js.symbols": "3a4aadf4e8141f284bd524976b1d6bdc",
"canvaskit/skwasm.wasm": "7e5f3afdd3b0747a1fd4517cea239898",
"canvaskit/skwasm_heavy.js": "740d43a6b8240ef9e23eed8c48840da4",
"canvaskit/skwasm_heavy.js.symbols": "0755b4fb399918388d71b59ad390b055",
"canvaskit/skwasm_heavy.wasm": "b0be7910760d205ea4e011458df6ee01",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "24bc71911b75b5f8135c949e27a2984e",
"flutter_bootstrap.js": "5e6fe068237550cd8f6ed668f2209139",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "3443b093f0bb56c9dfbb10ebd6ead79b",
"/": "3443b093f0bb56c9dfbb10ebd6ead79b",
"main.dart.js": "62031f58a3cf9b9d76f14a274f8f531c",
"manifest.json": "c889979f97fdb951fcefa066e8d98136",
"version.json": "ed4e9137579ad4b3f3de7678e0d88e48"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
