--[[
    NebulaUI  v3.0.0
    واجهة مبنية على أسلوب Redz Library / AHS  (نفس طريقة الاستعمال: MakeWindow / MakeTab / AddButton ...)

    المميزات:
      • ثيم بنفسجي (افتراضي) + أحمر + أزرق مائي، مع ستايل Bubbles / Water / Glass
      • كرات تطلع بالخلفية، بوردر متحرك، شعار يدور
      • Button / Toggle / Slider اسطوري مع هالة / Dropdown / TextBox / Keybind / ColorPicker
      • نظام Notifications + Dialog
      • تاب اغاني (كود اغنية، مدة، تقديم/ترجيع، التالي/السابق، تشغيل/ايقاف)
      • تاب معلومات (اللاعب / الماب / السيرفر مع نسخ)
      • صورة اللاعب دائرية مع اسمه و ID + زر يفتح Avatar Studio (سكن 3D يرقص + ملابس + متجر)
      • Minimize مثل AHS (الواجهة تنكمش لشريط الاسم) + Close مع تأكيد + زر عائم يظهر/يخفي الواجهة
      • حفظ تلقائي: قائمة الاغاني + الصوت + اللون + الستايل + كل الاعدادات
      • سحب ناعم بإصبع واحد فقط

    ضع اكواد الصور (Asset IDs) في جدول  Nebula.Assets  بالاسفل بعد رفعها على روبلوكس.
    الواجهة تشتغل بدون صور ايضا (اشكال بديلة مرسومة بالكود).
]]

local Players            = game:GetService("Players")
local TweenService       = game:GetService("TweenService")
local UserInputService   = game:GetService("UserInputService")
local RunService         = game:GetService("RunService")
local HttpService        = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local TeleportService    = game:GetService("TeleportService")
local SoundService       = game:GetService("SoundService")
local CoreGui            = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

local Nebula = {
	Version = "3.0.0",
	Flags = {},
	Theme = "Purple",
	Style = "Bubbles",
	Language = "en",
	SaveFile = nil,

	-- ///// ضع اكواد الصور هنا (رقم فقط او rbxassetid://...) /////
	Assets = {
		-- الاكواد من نوع Image (وليس Decal)
		Glow = "92431364077340", -- glow.png
		Purple = { Logo = "123615815422035", Orb = "133378396486698", Frame = "131756076266159", Background = "102523729349824" },
		Red    = { Logo = "115982272153815", Orb = "95076784438630",  Frame = "91600520939175",  Background = "100707206977156" },
		Ocean  = { Logo = "89133594417960",  Orb = "89248025842086",  Frame = "101686088988157", Background = "99437625623566" },
	},

	Themes = {
		Purple = {
			Accent     = Color3.fromRGB(160, 90, 255),
			Accent2    = Color3.fromRGB(232, 124, 255),
			Background = Color3.fromRGB(16, 10, 28),
			Panel      = Color3.fromRGB(26, 17, 44),
			Element    = Color3.fromRGB(40, 27, 66),
			Stroke     = Color3.fromRGB(92, 62, 150),
			Text       = Color3.fromRGB(246, 240, 255),
			DimText    = Color3.fromRGB(178, 162, 208),
		},
		Red = {
			Accent     = Color3.fromRGB(206, 24, 50),
			Accent2    = Color3.fromRGB(255, 92, 110),
			Deep       = Color3.fromRGB(104, 8, 26),
			Background = Color3.fromRGB(13, 4, 7),
			Panel      = Color3.fromRGB(25, 8, 13),
			Element    = Color3.fromRGB(42, 13, 21),
			Stroke     = Color3.fromRGB(118, 30, 44),
			Text       = Color3.fromRGB(255, 238, 240),
			DimText    = Color3.fromRGB(198, 150, 158),
		},
		Ocean = {
			Accent     = Color3.fromRGB(60, 160, 255),
			Accent2    = Color3.fromRGB(96, 232, 255),
			Background = Color3.fromRGB(8, 16, 30),
			Panel      = Color3.fromRGB(13, 27, 48),
			Element    = Color3.fromRGB(21, 41, 70),
			Stroke     = Color3.fromRGB(52, 98, 152),
			Text       = Color3.fromRGB(238, 247, 255),
			DimText    = Color3.fromRGB(160, 186, 212),
		},
	},

	Styles = {
		Bubbles = { Count = 16, Min = 8,  Max = 26,  Speed = {18, 40}, Alpha = 0.45 },
		Water   = { Count = 9,  Min = 30, Max = 78,  Speed = {8, 16},  Alpha = 0.68 },
		Glass   = { Count = 5,  Min = 90, Max = 150, Speed = {2, 5},   Alpha = 0.82 },
		Off     = { Count = 0,  Min = 0,  Max = 0,   Speed = {0, 0},   Alpha = 1 },
	},

	Icons = {
		home = "rbxassetid://10723407389", music = "rbxassetid://10734905958", user = "rbxassetid://10747373176",
		info = "rbxassetid://10723415903", settings = "rbxassetid://10734950309", palette = "rbxassetid://10734910430",
		copy = "rbxassetid://10709812159", bell = "rbxassetid://10709775704", shirt = "rbxassetid://10734952036",
		play = "rbxassetid://10734923549", pause = "rbxassetid://10734919336", skipforward = "rbxassetid://10734961809",
		skipback = "rbxassetid://10734961526", x = "rbxassetid://10747384394", minus = "rbxassetid://10734896206",
		plus = "rbxassetid://10734924532", check = "rbxassetid://10709790644", chevrondown = "rbxassetid://10709790948",
		search = "rbxassetid://10734943674", rewind = "rbxassetid://10734934347", fastforward = "rbxassetid://10723354521",
		["repeat"] = "rbxassetid://10734933966", volume = "rbxassetid://10747375679", server = "rbxassetid://10734949856",
		mappin = "rbxassetid://10734886004", shoppingbag = "rbxassetid://10734952273", rotate = "rbxassetid://10734940654",
		trash = "rbxassetid://10747362393", star = "rbxassetid://10734966248", image = "rbxassetid://10723415040",
		sliders = "rbxassetid://10734963400", list = "rbxassetid://10723433811", keyboard = "rbxassetid://10723416765",
		droplet = "rbxassetid://10723344432", power = "rbxassetid://10734930466", eye = "rbxassetid://10723346959",
		refresh = "rbxassetid://10734933222", zoomin = "rbxassetid://10747384552", zoomout = "rbxassetid://10747384679",
		cart = "rbxassetid://10734952479", globe = "rbxassetid://10723404337", users = "rbxassetid://10747373426",
		clock = "rbxassetid://10709805144", wifi = "rbxassetid://10747382504",
	},

	Strings = {
		en = {
			ClearText = "Remove every song from the playlist?", CloseTitle = "Close", CloseText = "Do you really want to close the interface?", Yes = "Yes", No = "No",
			Copied = "Copied", CopyFail = "Your executor does not support the clipboard", Player = "Player",
			Place = "Place", Server = "Server", Name = "Name", Username = "Username", UserId = "User ID",
			AccountAge = "Account age", Days = "days", Membership = "Membership", Device = "Device", Executor = "Executor",
			PlaceId = "Place ID", GameId = "Game ID", Creator = "Creator", Version = "Version", JobId = "Job ID",
			PlayersCount = "Players", Ping = "Ping", FPS = "FPS", Uptime = "Server uptime", CopyJoin = "Copy join script",
			CopyLink = "Copy join link", Rejoin = "Rejoin server", NoSong = "No song", SongId = "Song ID...", Add = "Add",
			Playlist = "Playlist", Empty = "Add a song ID to start", BadId = "Enter a valid ID", Theme = "Theme color",
			Style = "Background style", Avatar = "Avatar Studio", Emotes = "Emotes", Wardrobe = "Wardrobe", Market = "Market",
			TryOn = "Try on", ItemId = "Item ID...", Reset = "Reset", AnimId = "Animation ID...", PlayAnim = "Play",
			Search = "Search the marketplace...", Loading = "Loading...", NoResults = "No results", Unsupported = "Not supported on this item / executor",
			Buy = "Buy", Stop = "Stop", Volume = "Volume", More = "More", Wearing = "Wearing", Spin = "Spin",
			Players = "Players", OnMe = "Play on me", CopyIds = "Copy IDs", Me = "me", Settings = "Settings", Look = "Look", Controls = "Controls",
			Transparency = "Transparency", ToggleKey = "Show / hide key", Watermark = "Watermark", Unload = "Close interface",
		},
		ar = {
			ClearText = "حذف كل الاغاني من القائمة؟", CloseTitle = "اغلاق", CloseText = "هل تريد اغلاق الواجهة؟", Yes = "نعم", No = "لا",
			Copied = "تم النسخ", CopyFail = "المشغل لا يدعم النسخ", Player = "اللاعب", Place = "الماب", Server = "السيرفر",
			Name = "الاسم", Username = "اسم المستخدم", UserId = "ايدي الحساب", AccountAge = "عمر الحساب", Days = "يوم",
			Membership = "العضوية", Device = "الجهاز", Executor = "المشغل", PlaceId = "ايدي الماب", GameId = "ايدي اللعبة",
			Creator = "الصانع", Version = "الاصدار", JobId = "ايدي السيرفر", PlayersCount = "اللاعبين", Ping = "البنق",
			Uptime = "مدة السيرفر", CopyJoin = "نسخ كود الدخول", CopyLink = "نسخ رابط الدخول", Rejoin = "اعادة الدخول",
			NoSong = "لا توجد اغنية", SongId = "كود الاغنية...", Add = "اضافة", Playlist = "قائمة الاغاني",
			Empty = "اضف كود اغنية للبدء", BadId = "اكتب كود صحيح", Theme = "لون الواجهة", Style = "ستايل الخلفية",
			Avatar = "السكن", Emotes = "الرقصات", Wardrobe = "الملابس", Market = "المتجر", TryOn = "تجربة",
			ItemId = "كود القطعة...", Reset = "ارجاع", AnimId = "كود الحركة...", PlayAnim = "تشغيل",
			Search = "ابحث في المتجر...", Loading = "جاري التحميل...", NoResults = "لا توجد نتائج",
			Unsupported = "غير مدعوم لهذه القطعة او المشغل", Buy = "شراء", Stop = "ايقاف", Volume = "الصوت",
			More = "المزيد", Wearing = "الملبوس", Spin = "دوران",
			Players = "اللاعبين", OnMe = "شغلها علي", CopyIds = "نسخ الاكواد", Me = "انا", Settings = "الاعدادات", Look = "الشكل", Controls = "التحكم",
			Transparency = "الشفافية", ToggleKey = "زر اظهار / اخفاء", Watermark = "شريط المعلومات", Unload = "اغلاق الواجهة",
		},
	},
}

-- ///// مكتبة ايقونات Lucide كاملة (نفس اسماء Redz Library) /////
local LucideIcons = {
	["accessibility"] = "rbxassetid://10709751939",
	["activity"] = "rbxassetid://10709752035",
	["airplay"] = "rbxassetid://10709752254",
	["airvent"] = "rbxassetid://10709752131",
	["alarmcheck"] = "rbxassetid://10709752405",
	["alarmclock"] = "rbxassetid://10709752630",
	["alarmclockoff"] = "rbxassetid://10709752508",
	["alarmminus"] = "rbxassetid://10709752732",
	["alarmplus"] = "rbxassetid://10709752825",
	["album"] = "rbxassetid://10709752906",
	["alertcircle"] = "rbxassetid://10709752996",
	["alertoctagon"] = "rbxassetid://10709753064",
	["alerttriangle"] = "rbxassetid://10709753149",
	["aligncenter"] = "rbxassetid://10709753570",
	["aligncenterhorizontal"] = "rbxassetid://10709753272",
	["aligncentervertical"] = "rbxassetid://10709753421",
	["alignendhorizontal"] = "rbxassetid://10709753692",
	["alignendvertical"] = "rbxassetid://10709753808",
	["alignhorizontaldistributecenter"] = "rbxassetid://10747779791",
	["alignhorizontaldistributeend"] = "rbxassetid://10747784534",
	["alignhorizontaldistributestart"] = "rbxassetid://10709754118",
	["alignhorizontaljustifycenter"] = "rbxassetid://10709754204",
	["alignhorizontaljustifyend"] = "rbxassetid://10709754317",
	["alignhorizontaljustifystart"] = "rbxassetid://10709754436",
	["alignhorizontalspacearound"] = "rbxassetid://10709754590",
	["alignhorizontalspacebetween"] = "rbxassetid://10709754749",
	["alignjustify"] = "rbxassetid://10709759610",
	["alignleft"] = "rbxassetid://10709759764",
	["alignright"] = "rbxassetid://10709759895",
	["alignstarthorizontal"] = "rbxassetid://10709760051",
	["alignstartvertical"] = "rbxassetid://10709760244",
	["alignverticaldistributecenter"] = "rbxassetid://10709760351",
	["alignverticaldistributeend"] = "rbxassetid://10709760434",
	["alignverticaldistributestart"] = "rbxassetid://10709760612",
	["alignverticaljustifycenter"] = "rbxassetid://10709760814",
	["alignverticaljustifyend"] = "rbxassetid://10709761003",
	["alignverticaljustifystart"] = "rbxassetid://10709761176",
	["alignverticalspacearound"] = "rbxassetid://10709761324",
	["alignverticalspacebetween"] = "rbxassetid://10709761434",
	["anchor"] = "rbxassetid://10709761530",
	["angry"] = "rbxassetid://10709761629",
	["annoyed"] = "rbxassetid://10709761722",
	["aperture"] = "rbxassetid://10709761813",
	["apple"] = "rbxassetid://10709761889",
	["archive"] = "rbxassetid://10709762233",
	["archiverestore"] = "rbxassetid://10709762058",
	["armchair"] = "rbxassetid://10709762327",
	["arrowbigdown"] = "rbxassetid://10747796644",
	["arrowbigleft"] = "rbxassetid://10709762574",
	["arrowbigright"] = "rbxassetid://10709762727",
	["arrowbigup"] = "rbxassetid://10709762879",
	["arrowdown"] = "rbxassetid://10709767827",
	["arrowdowncircle"] = "rbxassetid://10709763034",
	["arrowdownleft"] = "rbxassetid://10709767656",
	["arrowdownright"] = "rbxassetid://10709767750",
	["arrowleft"] = "rbxassetid://10709768114",
	["arrowleftcircle"] = "rbxassetid://10709767936",
	["arrowleftright"] = "rbxassetid://10709768019",
	["arrowright"] = "rbxassetid://10709768347",
	["arrowrightcircle"] = "rbxassetid://10709768226",
	["arrowup"] = "rbxassetid://10709768939",
	["arrowupcircle"] = "rbxassetid://10709768432",
	["arrowupdown"] = "rbxassetid://10709768538",
	["arrowupleft"] = "rbxassetid://10709768661",
	["arrowupright"] = "rbxassetid://10709768787",
	["asterisk"] = "rbxassetid://10709769095",
	["atsign"] = "rbxassetid://10709769286",
	["award"] = "rbxassetid://10709769406",
	["axe"] = "rbxassetid://10709769508",
	["axis3d"] = "rbxassetid://10709769598",
	["baby"] = "rbxassetid://10709769732",
	["backpack"] = "rbxassetid://10709769841",
	["baggageclaim"] = "rbxassetid://10709769935",
	["banana"] = "rbxassetid://10709770005",
	["banknote"] = "rbxassetid://10709770178",
	["barchart"] = "rbxassetid://10709773755",
	["barchart2"] = "rbxassetid://10709770317",
	["barchart3"] = "rbxassetid://10709770431",
	["barchart4"] = "rbxassetid://10709770560",
	["barcharthorizontal"] = "rbxassetid://10709773669",
	["barcode"] = "rbxassetid://10747360675",
	["baseline"] = "rbxassetid://10709773863",
	["bath"] = "rbxassetid://10709773963",
	["battery"] = "rbxassetid://10709774640",
	["batterycharging"] = "rbxassetid://10709774068",
	["batteryfull"] = "rbxassetid://10709774206",
	["batterylow"] = "rbxassetid://10709774370",
	["batterymedium"] = "rbxassetid://10709774513",
	["beaker"] = "rbxassetid://10709774756",
	["bed"] = "rbxassetid://10709775036",
	["beddouble"] = "rbxassetid://10709774864",
	["bedsingle"] = "rbxassetid://10709774968",
	["beer"] = "rbxassetid://10709775167",
	["bell"] = "rbxassetid://10709775704",
	["bellminus"] = "rbxassetid://10709775241",
	["belloff"] = "rbxassetid://10709775320",
	["bellplus"] = "rbxassetid://10709775448",
	["bellring"] = "rbxassetid://10709775560",
	["bike"] = "rbxassetid://10709775894",
	["binary"] = "rbxassetid://10709776050",
	["bitcoin"] = "rbxassetid://10709776126",
	["bluetooth"] = "rbxassetid://10709776655",
	["bluetoothconnected"] = "rbxassetid://10709776240",
	["bluetoothoff"] = "rbxassetid://10709776344",
	["bluetoothsearching"] = "rbxassetid://10709776501",
	["bold"] = "rbxassetid://10747813908",
	["bomb"] = "rbxassetid://10709781460",
	["bone"] = "rbxassetid://10709781605",
	["book"] = "rbxassetid://10709781824",
	["bookmark"] = "rbxassetid://10709782154",
	["bookmarkminus"] = "rbxassetid://10709781919",
	["bookmarkplus"] = "rbxassetid://10709782044",
	["bookopen"] = "rbxassetid://10709781717",
	["bot"] = "rbxassetid://10709782230",
	["box"] = "rbxassetid://10709782497",
	["boxes"] = "rbxassetid://10709782582",
	["boxselect"] = "rbxassetid://10709782342",
	["briefcase"] = "rbxassetid://10709782662",
	["brush"] = "rbxassetid://10709782758",
	["bug"] = "rbxassetid://10709782845",
	["building"] = "rbxassetid://10709783051",
	["building2"] = "rbxassetid://10709782939",
	["bus"] = "rbxassetid://10709783137",
	["cake"] = "rbxassetid://10709783217",
	["calculator"] = "rbxassetid://10709783311",
	["calendar"] = "rbxassetid://10709789505",
	["calendarcheck"] = "rbxassetid://10709783474",
	["calendarcheck2"] = "rbxassetid://10709783392",
	["calendarclock"] = "rbxassetid://10709783577",
	["calendardays"] = "rbxassetid://10709783673",
	["calendarheart"] = "rbxassetid://10709783835",
	["calendarminus"] = "rbxassetid://10709783959",
	["calendaroff"] = "rbxassetid://10709788784",
	["calendarplus"] = "rbxassetid://10709788937",
	["calendarrange"] = "rbxassetid://10709789053",
	["calendarsearch"] = "rbxassetid://10709789200",
	["calendarx"] = "rbxassetid://10709789407",
	["calendarx2"] = "rbxassetid://10709789329",
	["camera"] = "rbxassetid://10709789686",
	["cameraoff"] = "rbxassetid://10747822677",
	["car"] = "rbxassetid://10709789810",
	["carrot"] = "rbxassetid://10709789960",
	["cast"] = "rbxassetid://10709790097",
	["charge"] = "rbxassetid://10709790202",
	["check"] = "rbxassetid://10709790644",
	["checkcircle"] = "rbxassetid://10709790387",
	["checkcircle2"] = "rbxassetid://10709790298",
	["checksquare"] = "rbxassetid://10709790537",
	["chefhat"] = "rbxassetid://10709790757",
	["cherry"] = "rbxassetid://10709790875",
	["chevrondown"] = "rbxassetid://10709790948",
	["chevronfirst"] = "rbxassetid://10709791015",
	["chevronlast"] = "rbxassetid://10709791130",
	["chevronleft"] = "rbxassetid://10709791281",
	["chevronright"] = "rbxassetid://10709791437",
	["chevronsdown"] = "rbxassetid://10709796864",
	["chevronsdownup"] = "rbxassetid://10709791632",
	["chevronsleft"] = "rbxassetid://10709797151",
	["chevronsleftright"] = "rbxassetid://10709797006",
	["chevronsright"] = "rbxassetid://10709797382",
	["chevronsrightleft"] = "rbxassetid://10709797274",
	["chevronsup"] = "rbxassetid://10709797622",
	["chevronsupdown"] = "rbxassetid://10709797508",
	["chevronup"] = "rbxassetid://10709791523",
	["chrome"] = "rbxassetid://10709797725",
	["circle"] = "rbxassetid://10709798174",
	["circledot"] = "rbxassetid://10709797837",
	["circleellipsis"] = "rbxassetid://10709797985",
	["circleslashed"] = "rbxassetid://10709798100",
	["citrus"] = "rbxassetid://10709798276",
	["clapperboard"] = "rbxassetid://10709798350",
	["clipboard"] = "rbxassetid://10709799288",
	["clipboardcheck"] = "rbxassetid://10709798443",
	["clipboardcopy"] = "rbxassetid://10709798574",
	["clipboardedit"] = "rbxassetid://10709798682",
	["clipboardlist"] = "rbxassetid://10709798792",
	["clipboardsignature"] = "rbxassetid://10709798890",
	["clipboardtype"] = "rbxassetid://10709798999",
	["clipboardx"] = "rbxassetid://10709799124",
	["clock"] = "rbxassetid://10709805144",
	["clock1"] = "rbxassetid://10709799535",
	["clock10"] = "rbxassetid://10709799718",
	["clock11"] = "rbxassetid://10709799818",
	["clock12"] = "rbxassetid://10709799962",
	["clock2"] = "rbxassetid://10709803876",
	["clock3"] = "rbxassetid://10709803989",
	["clock4"] = "rbxassetid://10709804164",
	["clock5"] = "rbxassetid://10709804291",
	["clock6"] = "rbxassetid://10709804435",
	["clock7"] = "rbxassetid://10709804599",
	["clock8"] = "rbxassetid://10709804784",
	["clock9"] = "rbxassetid://10709804996",
	["cloud"] = "rbxassetid://10709806740",
	["cloudcog"] = "rbxassetid://10709805262",
	["clouddrizzle"] = "rbxassetid://10709805371",
	["cloudfog"] = "rbxassetid://10709805477",
	["cloudhail"] = "rbxassetid://10709805596",
	["cloudlightning"] = "rbxassetid://10709805727",
	["cloudmoon"] = "rbxassetid://10709805942",
	["cloudmoonrain"] = "rbxassetid://10709805838",
	["cloudoff"] = "rbxassetid://10709806060",
	["cloudrain"] = "rbxassetid://10709806277",
	["cloudrainwind"] = "rbxassetid://10709806166",
	["cloudsnow"] = "rbxassetid://10709806374",
	["cloudsun"] = "rbxassetid://10709806631",
	["cloudsunrain"] = "rbxassetid://10709806475",
	["cloudy"] = "rbxassetid://10709806859",
	["clover"] = "rbxassetid://10709806995",
	["code"] = "rbxassetid://10709810463",
	["code2"] = "rbxassetid://10709807111",
	["codepen"] = "rbxassetid://10709810534",
	["codesandbox"] = "rbxassetid://10709810676",
	["coffee"] = "rbxassetid://10709810814",
	["cog"] = "rbxassetid://10709810948",
	["coins"] = "rbxassetid://10709811110",
	["columns"] = "rbxassetid://10709811261",
	["command"] = "rbxassetid://10709811365",
	["compass"] = "rbxassetid://10709811445",
	["component"] = "rbxassetid://10709811595",
	["conciergebell"] = "rbxassetid://10709811706",
	["connection"] = "rbxassetid://10747361219",
	["contact"] = "rbxassetid://10709811834",
	["contrast"] = "rbxassetid://10709811939",
	["cookie"] = "rbxassetid://10709812067",
	["copy"] = "rbxassetid://10709812159",
	["copyleft"] = "rbxassetid://10709812251",
	["copyright"] = "rbxassetid://10709812311",
	["cornerdownleft"] = "rbxassetid://10709812396",
	["cornerdownright"] = "rbxassetid://10709812485",
	["cornerleftdown"] = "rbxassetid://10709812632",
	["cornerleftup"] = "rbxassetid://10709812784",
	["cornerrightdown"] = "rbxassetid://10709812939",
	["cornerrightup"] = "rbxassetid://10709813094",
	["cornerupleft"] = "rbxassetid://10709813185",
	["cornerupright"] = "rbxassetid://10709813281",
	["cpu"] = "rbxassetid://10709813383",
	["croissant"] = "rbxassetid://10709818125",
	["crop"] = "rbxassetid://10709818245",
	["cross"] = "rbxassetid://10709818399",
	["crosshair"] = "rbxassetid://10709818534",
	["crown"] = "rbxassetid://10709818626",
	["cupsoda"] = "rbxassetid://10709818763",
	["curlybraces"] = "rbxassetid://10709818847",
	["currency"] = "rbxassetid://10709818931",
	["database"] = "rbxassetid://10709818996",
	["delete"] = "rbxassetid://10709819059",
	["diamond"] = "rbxassetid://10709819149",
	["dice1"] = "rbxassetid://10709819266",
	["dice2"] = "rbxassetid://10709819361",
	["dice3"] = "rbxassetid://10709819508",
	["dice4"] = "rbxassetid://10709819670",
	["dice5"] = "rbxassetid://10709819801",
	["dice6"] = "rbxassetid://10709819896",
	["dices"] = "rbxassetid://10723343321",
	["diff"] = "rbxassetid://10723343416",
	["disc"] = "rbxassetid://10723343537",
	["divide"] = "rbxassetid://10723343805",
	["dividecircle"] = "rbxassetid://10723343636",
	["dividesquare"] = "rbxassetid://10723343737",
	["dollarsign"] = "rbxassetid://10723343958",
	["download"] = "rbxassetid://10723344270",
	["downloadcloud"] = "rbxassetid://10723344088",
	["droplet"] = "rbxassetid://10723344432",
	["droplets"] = "rbxassetid://10734883356",
	["drumstick"] = "rbxassetid://10723344737",
	["edit"] = "rbxassetid://10734883598",
	["edit2"] = "rbxassetid://10723344885",
	["edit3"] = "rbxassetid://10723345088",
	["egg"] = "rbxassetid://10723345518",
	["eggfried"] = "rbxassetid://10723345347",
	["electricity"] = "rbxassetid://10723345749",
	["electricityoff"] = "rbxassetid://10723345643",
	["equal"] = "rbxassetid://10723345990",
	["equalnot"] = "rbxassetid://10723345866",
	["eraser"] = "rbxassetid://10723346158",
	["euro"] = "rbxassetid://10723346372",
	["expand"] = "rbxassetid://10723346553",
	["externallink"] = "rbxassetid://10723346684",
	["eye"] = "rbxassetid://10723346959",
	["eyeoff"] = "rbxassetid://10723346871",
	["factory"] = "rbxassetid://10723347051",
	["fan"] = "rbxassetid://10723354359",
	["fastforward"] = "rbxassetid://10723354521",
	["feather"] = "rbxassetid://10723354671",
	["figma"] = "rbxassetid://10723354801",
	["file"] = "rbxassetid://10723374641",
	["filearchive"] = "rbxassetid://10723354921",
	["fileaudio"] = "rbxassetid://10723355148",
	["fileaudio2"] = "rbxassetid://10723355026",
	["fileaxis3d"] = "rbxassetid://10723355272",
	["filebadge"] = "rbxassetid://10723355622",
	["filebadge2"] = "rbxassetid://10723355451",
	["filebarchart"] = "rbxassetid://10723355887",
	["filebarchart2"] = "rbxassetid://10723355746",
	["filebox"] = "rbxassetid://10723355989",
	["filecheck"] = "rbxassetid://10723356210",
	["filecheck2"] = "rbxassetid://10723356100",
	["fileclock"] = "rbxassetid://10723356329",
	["filecode"] = "rbxassetid://10723356507",
	["filecog"] = "rbxassetid://10723356830",
	["filecog2"] = "rbxassetid://10723356676",
	["filediff"] = "rbxassetid://10723357039",
	["filedigit"] = "rbxassetid://10723357151",
	["filedown"] = "rbxassetid://10723357322",
	["fileedit"] = "rbxassetid://10723357495",
	["fileheart"] = "rbxassetid://10723357637",
	["fileimage"] = "rbxassetid://10723357790",
	["fileinput"] = "rbxassetid://10723357933",
	["filejson"] = "rbxassetid://10723364435",
	["filejson2"] = "rbxassetid://10723364361",
	["filekey"] = "rbxassetid://10723364605",
	["filekey2"] = "rbxassetid://10723364515",
	["filelinechart"] = "rbxassetid://10723364725",
	["filelock"] = "rbxassetid://10723364957",
	["filelock2"] = "rbxassetid://10723364861",
	["fileminus"] = "rbxassetid://10723365254",
	["fileminus2"] = "rbxassetid://10723365086",
	["fileoutput"] = "rbxassetid://10723365457",
	["filepiechart"] = "rbxassetid://10723365598",
	["fileplus"] = "rbxassetid://10723365877",
	["fileplus2"] = "rbxassetid://10723365766",
	["filequestion"] = "rbxassetid://10723365987",
	["files"] = "rbxassetid://10723374759",
	["filescan"] = "rbxassetid://10723366167",
	["filesearch"] = "rbxassetid://10723366550",
	["filesearch2"] = "rbxassetid://10723366340",
	["filesignature"] = "rbxassetid://10723366741",
	["filespreadsheet"] = "rbxassetid://10723366962",
	["filesymlink"] = "rbxassetid://10723367098",
	["fileterminal"] = "rbxassetid://10723367244",
	["filetext"] = "rbxassetid://10723367380",
	["filetype"] = "rbxassetid://10723367606",
	["filetype2"] = "rbxassetid://10723367509",
	["fileup"] = "rbxassetid://10723367734",
	["filevideo"] = "rbxassetid://10723373884",
	["filevideo2"] = "rbxassetid://10723367834",
	["filevolume"] = "rbxassetid://10723374172",
	["filevolume2"] = "rbxassetid://10723374030",
	["filewarning"] = "rbxassetid://10723374276",
	["filex"] = "rbxassetid://10723374544",
	["filex2"] = "rbxassetid://10723374378",
	["film"] = "rbxassetid://10723374981",
	["filter"] = "rbxassetid://10723375128",
	["fingerprint"] = "rbxassetid://10723375250",
	["flag"] = "rbxassetid://10723375890",
	["flagoff"] = "rbxassetid://10723375443",
	["flagtriangleleft"] = "rbxassetid://10723375608",
	["flagtriangleright"] = "rbxassetid://10723375727",
	["flame"] = "rbxassetid://10723376114",
	["flashlight"] = "rbxassetid://10723376471",
	["flashlightoff"] = "rbxassetid://10723376365",
	["flaskconical"] = "rbxassetid://10734883986",
	["flaskround"] = "rbxassetid://10723376614",
	["fliphorizontal"] = "rbxassetid://10723376884",
	["fliphorizontal2"] = "rbxassetid://10723376745",
	["flipvertical"] = "rbxassetid://10723377138",
	["flipvertical2"] = "rbxassetid://10723377026",
	["flower"] = "rbxassetid://10747830374",
	["flower2"] = "rbxassetid://10723377305",
	["focus"] = "rbxassetid://10723377537",
	["folder"] = "rbxassetid://10723387563",
	["folderarchive"] = "rbxassetid://10723384478",
	["foldercheck"] = "rbxassetid://10723384605",
	["folderclock"] = "rbxassetid://10723384731",
	["folderclosed"] = "rbxassetid://10723384893",
	["foldercog"] = "rbxassetid://10723385213",
	["foldercog2"] = "rbxassetid://10723385036",
	["folderdown"] = "rbxassetid://10723385338",
	["folderedit"] = "rbxassetid://10723385445",
	["folderheart"] = "rbxassetid://10723385545",
	["folderinput"] = "rbxassetid://10723385721",
	["folderkey"] = "rbxassetid://10723385848",
	["folderlock"] = "rbxassetid://10723386005",
	["folderminus"] = "rbxassetid://10723386127",
	["folderopen"] = "rbxassetid://10723386277",
	["folderoutput"] = "rbxassetid://10723386386",
	["folderplus"] = "rbxassetid://10723386531",
	["folders"] = "rbxassetid://10723387721",
	["foldersearch"] = "rbxassetid://10723386787",
	["foldersearch2"] = "rbxassetid://10723386674",
	["foldersymlink"] = "rbxassetid://10723386930",
	["foldertree"] = "rbxassetid://10723387085",
	["folderup"] = "rbxassetid://10723387265",
	["folderx"] = "rbxassetid://10723387448",
	["forminput"] = "rbxassetid://10723387841",
	["forward"] = "rbxassetid://10723388016",
	["frame"] = "rbxassetid://10723394389",
	["framer"] = "rbxassetid://10723394565",
	["frown"] = "rbxassetid://10723394681",
	["fuel"] = "rbxassetid://10723394846",
	["functionsquare"] = "rbxassetid://10723395041",
	["gamepad"] = "rbxassetid://10723395457",
	["gamepad2"] = "rbxassetid://10723395215",
	["gauge"] = "rbxassetid://10723395708",
	["gavel"] = "rbxassetid://10723395896",
	["gem"] = "rbxassetid://10723396000",
	["ghost"] = "rbxassetid://10723396107",
	["gift"] = "rbxassetid://10723396402",
	["giftcard"] = "rbxassetid://10723396225",
	["gitbranch"] = "rbxassetid://10723396676",
	["gitbranchplus"] = "rbxassetid://10723396542",
	["gitcommit"] = "rbxassetid://10723396812",
	["gitcompare"] = "rbxassetid://10723396954",
	["gitfork"] = "rbxassetid://10723397049",
	["gitmerge"] = "rbxassetid://10723397165",
	["gitpullrequest"] = "rbxassetid://10723397431",
	["gitpullrequestclosed"] = "rbxassetid://10723397268",
	["gitpullrequestdraft"] = "rbxassetid://10734884302",
	["glass"] = "rbxassetid://10723397788",
	["glass2"] = "rbxassetid://10723397529",
	["glasses"] = "rbxassetid://10723397895",
	["glasswater"] = "rbxassetid://10723397678",
	["globe"] = "rbxassetid://10723404337",
	["globe2"] = "rbxassetid://10723398002",
	["grab"] = "rbxassetid://10723404472",
	["graduationcap"] = "rbxassetid://10723404691",
	["grape"] = "rbxassetid://10723404822",
	["grid"] = "rbxassetid://10723404936",
	["griphorizontal"] = "rbxassetid://10723405089",
	["gripvertical"] = "rbxassetid://10723405236",
	["hammer"] = "rbxassetid://10723405360",
	["hand"] = "rbxassetid://10723405649",
	["handmetal"] = "rbxassetid://10723405508",
	["harddrive"] = "rbxassetid://10723405749",
	["hardhat"] = "rbxassetid://10723405859",
	["hash"] = "rbxassetid://10723405975",
	["haze"] = "rbxassetid://10723406078",
	["headphones"] = "rbxassetid://10723406165",
	["heart"] = "rbxassetid://10723406885",
	["heartcrack"] = "rbxassetid://10723406299",
	["hearthandshake"] = "rbxassetid://10723406480",
	["heartoff"] = "rbxassetid://10723406662",
	["heartpulse"] = "rbxassetid://10723406795",
	["helpcircle"] = "rbxassetid://10723406988",
	["hexagon"] = "rbxassetid://10723407092",
	["highlighter"] = "rbxassetid://10723407192",
	["history"] = "rbxassetid://10723407335",
	["home"] = "rbxassetid://10723407389",
	["hourglass"] = "rbxassetid://10723407498",
	["icecream"] = "rbxassetid://10723414308",
	["image"] = "rbxassetid://10723415040",
	["imageminus"] = "rbxassetid://10723414487",
	["imageoff"] = "rbxassetid://10723414677",
	["imageplus"] = "rbxassetid://10723414827",
	["import"] = "rbxassetid://10723415205",
	["inbox"] = "rbxassetid://10723415335",
	["indent"] = "rbxassetid://10723415494",
	["indianrupee"] = "rbxassetid://10723415642",
	["infinity"] = "rbxassetid://10723415766",
	["info"] = "rbxassetid://10723415903",
	["inspect"] = "rbxassetid://10723416057",
	["italic"] = "rbxassetid://10723416195",
	["japaneseyen"] = "rbxassetid://10723416363",
	["joystick"] = "rbxassetid://10723416527",
	["key"] = "rbxassetid://10723416652",
	["keyboard"] = "rbxassetid://10723416765",
	["lamp"] = "rbxassetid://10723417513",
	["lampceiling"] = "rbxassetid://10723416922",
	["lampdesk"] = "rbxassetid://10723417016",
	["lampfloor"] = "rbxassetid://10723417131",
	["lampwalldown"] = "rbxassetid://10723417240",
	["lampwallup"] = "rbxassetid://10723417356",
	["landmark"] = "rbxassetid://10723417608",
	["languages"] = "rbxassetid://10723417703",
	["laptop"] = "rbxassetid://10723423881",
	["laptop2"] = "rbxassetid://10723417797",
	["lasso"] = "rbxassetid://10723424235",
	["lassoselect"] = "rbxassetid://10723424058",
	["laugh"] = "rbxassetid://10723424372",
	["layers"] = "rbxassetid://10723424505",
	["layout"] = "rbxassetid://10723425376",
	["layoutdashboard"] = "rbxassetid://10723424646",
	["layoutgrid"] = "rbxassetid://10723424838",
	["layoutlist"] = "rbxassetid://10723424963",
	["layouttemplate"] = "rbxassetid://10723425187",
	["leaf"] = "rbxassetid://10723425539",
	["library"] = "rbxassetid://10723425615",
	["lifebuoy"] = "rbxassetid://10723425685",
	["lightbulb"] = "rbxassetid://10723425852",
	["lightbulboff"] = "rbxassetid://10723425762",
	["linechart"] = "rbxassetid://10723426393",
	["link"] = "rbxassetid://10723426722",
	["link2"] = "rbxassetid://10723426595",
	["link2off"] = "rbxassetid://10723426513",
	["list"] = "rbxassetid://10723433811",
	["listchecks"] = "rbxassetid://10734884548",
	["listend"] = "rbxassetid://10723426886",
	["listminus"] = "rbxassetid://10723426986",
	["listmusic"] = "rbxassetid://10723427081",
	["listordered"] = "rbxassetid://10723427199",
	["listplus"] = "rbxassetid://10723427334",
	["liststart"] = "rbxassetid://10723427494",
	["listvideo"] = "rbxassetid://10723427619",
	["listx"] = "rbxassetid://10723433655",
	["loader"] = "rbxassetid://10723434070",
	["loader2"] = "rbxassetid://10723433935",
	["locate"] = "rbxassetid://10723434557",
	["locatefixed"] = "rbxassetid://10723434236",
	["locateoff"] = "rbxassetid://10723434379",
	["lock"] = "rbxassetid://10723434711",
	["login"] = "rbxassetid://10723434830",
	["logout"] = "rbxassetid://10723434906",
	["luggage"] = "rbxassetid://10723434993",
	["magnet"] = "rbxassetid://10723435069",
	["mail"] = "rbxassetid://10734885430",
	["mailcheck"] = "rbxassetid://10723435182",
	["mailminus"] = "rbxassetid://10723435261",
	["mailopen"] = "rbxassetid://10723435342",
	["mailplus"] = "rbxassetid://10723435443",
	["mailquestion"] = "rbxassetid://10723435515",
	["mails"] = "rbxassetid://10734885614",
	["mailsearch"] = "rbxassetid://10734884739",
	["mailwarning"] = "rbxassetid://10734885015",
	["mailx"] = "rbxassetid://10734885247",
	["map"] = "rbxassetid://10734886202",
	["mappin"] = "rbxassetid://10734886004",
	["mappinoff"] = "rbxassetid://10734885803",
	["maximize"] = "rbxassetid://10734886735",
	["maximize2"] = "rbxassetid://10734886496",
	["medal"] = "rbxassetid://10734887072",
	["megaphone"] = "rbxassetid://10734887454",
	["megaphoneoff"] = "rbxassetid://10734887311",
	["meh"] = "rbxassetid://10734887603",
	["menu"] = "rbxassetid://10734887784",
	["messagecircle"] = "rbxassetid://10734888000",
	["messagesquare"] = "rbxassetid://10734888228",
	["mic"] = "rbxassetid://10734888864",
	["mic2"] = "rbxassetid://10734888430",
	["micoff"] = "rbxassetid://10734888646",
	["microscope"] = "rbxassetid://10734889106",
	["microwave"] = "rbxassetid://10734895076",
	["milestone"] = "rbxassetid://10734895310",
	["minimize"] = "rbxassetid://10734895698",
	["minimize2"] = "rbxassetid://10734895530",
	["minus"] = "rbxassetid://10734896206",
	["minuscircle"] = "rbxassetid://10734895856",
	["minussquare"] = "rbxassetid://10734896029",
	["monitor"] = "rbxassetid://10734896881",
	["monitoroff"] = "rbxassetid://10734896360",
	["monitorspeaker"] = "rbxassetid://10734896512",
	["moon"] = "rbxassetid://10734897102",
	["morehorizontal"] = "rbxassetid://10734897250",
	["morevertical"] = "rbxassetid://10734897387",
	["mountain"] = "rbxassetid://10734897956",
	["mountainsnow"] = "rbxassetid://10734897665",
	["mouse"] = "rbxassetid://10734898592",
	["mousepointer"] = "rbxassetid://10734898476",
	["mousepointer2"] = "rbxassetid://10734898194",
	["mousepointerclick"] = "rbxassetid://10734898355",
	["move"] = "rbxassetid://10734900011",
	["move3d"] = "rbxassetid://10734898756",
	["movediagonal"] = "rbxassetid://10734899164",
	["movediagonal2"] = "rbxassetid://10734898934",
	["movehorizontal"] = "rbxassetid://10734899414",
	["movevertical"] = "rbxassetid://10734899821",
	["music"] = "rbxassetid://10734905958",
	["music2"] = "rbxassetid://10734900215",
	["music3"] = "rbxassetid://10734905665",
	["music4"] = "rbxassetid://10734905823",
	["navigation"] = "rbxassetid://10734906744",
	["navigation2"] = "rbxassetid://10734906332",
	["navigation2off"] = "rbxassetid://10734906144",
	["navigationoff"] = "rbxassetid://10734906580",
	["network"] = "rbxassetid://10734906975",
	["newspaper"] = "rbxassetid://10734907168",
	["octagon"] = "rbxassetid://10734907361",
	["option"] = "rbxassetid://10734907649",
	["outdent"] = "rbxassetid://10734907933",
	["package"] = "rbxassetid://10734909540",
	["package2"] = "rbxassetid://10734908151",
	["packagecheck"] = "rbxassetid://10734908384",
	["packageminus"] = "rbxassetid://10734908626",
	["packageopen"] = "rbxassetid://10734908793",
	["packageplus"] = "rbxassetid://10734909016",
	["packagesearch"] = "rbxassetid://10734909196",
	["packagex"] = "rbxassetid://10734909375",
	["paintbrush"] = "rbxassetid://10734910187",
	["paintbrush2"] = "rbxassetid://10734910030",
	["paintbucket"] = "rbxassetid://10734909847",
	["palette"] = "rbxassetid://10734910430",
	["palmtree"] = "rbxassetid://10734910680",
	["paperclip"] = "rbxassetid://10734910927",
	["partypopper"] = "rbxassetid://10734918735",
	["pause"] = "rbxassetid://10734919336",
	["pausecircle"] = "rbxassetid://10735024209",
	["pauseoctagon"] = "rbxassetid://10734919143",
	["pencil"] = "rbxassetid://10734919691",
	["pentool"] = "rbxassetid://10734919503",
	["percent"] = "rbxassetid://10734919919",
	["personstanding"] = "rbxassetid://10734920149",
	["phone"] = "rbxassetid://10734921524",
	["phonecall"] = "rbxassetid://10734920305",
	["phoneforwarded"] = "rbxassetid://10734920508",
	["phoneincoming"] = "rbxassetid://10734920694",
	["phonemissed"] = "rbxassetid://10734920845",
	["phoneoff"] = "rbxassetid://10734921077",
	["phoneoutgoing"] = "rbxassetid://10734921288",
	["piechart"] = "rbxassetid://10734921727",
	["piggybank"] = "rbxassetid://10734921935",
	["pin"] = "rbxassetid://10734922324",
	["pinoff"] = "rbxassetid://10734922180",
	["pipette"] = "rbxassetid://10734922497",
	["pizza"] = "rbxassetid://10734922774",
	["plane"] = "rbxassetid://10734922971",
	["play"] = "rbxassetid://10734923549",
	["playcircle"] = "rbxassetid://10734923214",
	["plus"] = "rbxassetid://10734924532",
	["pluscircle"] = "rbxassetid://10734923868",
	["plussquare"] = "rbxassetid://10734924219",
	["podcast"] = "rbxassetid://10734929553",
	["pointer"] = "rbxassetid://10734929723",
	["poundsterling"] = "rbxassetid://10734929981",
	["power"] = "rbxassetid://10734930466",
	["poweroff"] = "rbxassetid://10734930257",
	["printer"] = "rbxassetid://10734930632",
	["puzzle"] = "rbxassetid://10734930886",
	["quote"] = "rbxassetid://10734931234",
	["radio"] = "rbxassetid://10734931596",
	["radioreceiver"] = "rbxassetid://10734931402",
	["rectanglehorizontal"] = "rbxassetid://10734931777",
	["rectanglevertical"] = "rbxassetid://10734932081",
	["recycle"] = "rbxassetid://10734932295",
	["redo"] = "rbxassetid://10734932822",
	["redo2"] = "rbxassetid://10734932586",
	["refreshccw"] = "rbxassetid://10734933056",
	["refreshcw"] = "rbxassetid://10734933222",
	["refrigerator"] = "rbxassetid://10734933465",
	["regex"] = "rbxassetid://10734933655",
	["repeat"] = "rbxassetid://10734933966",
	["repeat1"] = "rbxassetid://10734933826",
	["reply"] = "rbxassetid://10734934252",
	["replyall"] = "rbxassetid://10734934132",
	["rewind"] = "rbxassetid://10734934347",
	["rocket"] = "rbxassetid://10734934585",
	["rockingchair"] = "rbxassetid://10734939942",
	["rotate3d"] = "rbxassetid://10734940107",
	["rotateccw"] = "rbxassetid://10734940376",
	["rotatecw"] = "rbxassetid://10734940654",
	["rss"] = "rbxassetid://10734940825",
	["ruler"] = "rbxassetid://10734941018",
	["russianruble"] = "rbxassetid://10734941199",
	["sailboat"] = "rbxassetid://10734941354",
	["save"] = "rbxassetid://10734941499",
	["scale"] = "rbxassetid://10734941912",
	["scale3d"] = "rbxassetid://10734941739",
	["scaling"] = "rbxassetid://10734942072",
	["scan"] = "rbxassetid://10734942565",
	["scanface"] = "rbxassetid://10734942198",
	["scanline"] = "rbxassetid://10734942351",
	["scissors"] = "rbxassetid://10734942778",
	["screenshare"] = "rbxassetid://10734943193",
	["screenshareoff"] = "rbxassetid://10734942967",
	["scroll"] = "rbxassetid://10734943448",
	["search"] = "rbxassetid://10734943674",
	["send"] = "rbxassetid://10734943902",
	["separatorhorizontal"] = "rbxassetid://10734944115",
	["separatorvertical"] = "rbxassetid://10734944326",
	["server"] = "rbxassetid://10734949856",
	["servercog"] = "rbxassetid://10734944444",
	["servercrash"] = "rbxassetid://10734944554",
	["serveroff"] = "rbxassetid://10734944668",
	["settings"] = "rbxassetid://10734950309",
	["settings2"] = "rbxassetid://10734950020",
	["share"] = "rbxassetid://10734950813",
	["share2"] = "rbxassetid://10734950553",
	["sheet"] = "rbxassetid://10734951038",
	["shield"] = "rbxassetid://10734951847",
	["shieldalert"] = "rbxassetid://10734951173",
	["shieldcheck"] = "rbxassetid://10734951367",
	["shieldclose"] = "rbxassetid://10734951535",
	["shieldoff"] = "rbxassetid://10734951684",
	["shirt"] = "rbxassetid://10734952036",
	["shoppingbag"] = "rbxassetid://10734952273",
	["shoppingcart"] = "rbxassetid://10734952479",
	["shovel"] = "rbxassetid://10734952773",
	["showerhead"] = "rbxassetid://10734952942",
	["shrink"] = "rbxassetid://10734953073",
	["shrub"] = "rbxassetid://10734953241",
	["shuffle"] = "rbxassetid://10734953451",
	["sidebar"] = "rbxassetid://10734954301",
	["sidebarclose"] = "rbxassetid://10734953715",
	["sidebaropen"] = "rbxassetid://10734954000",
	["sigma"] = "rbxassetid://10734954538",
	["signal"] = "rbxassetid://10734961133",
	["signalhigh"] = "rbxassetid://10734954807",
	["signallow"] = "rbxassetid://10734955080",
	["signalmedium"] = "rbxassetid://10734955336",
	["signalzero"] = "rbxassetid://10734960878",
	["siren"] = "rbxassetid://10734961284",
	["skipback"] = "rbxassetid://10734961526",
	["skipforward"] = "rbxassetid://10734961809",
	["skull"] = "rbxassetid://10734962068",
	["slack"] = "rbxassetid://10734962339",
	["slash"] = "rbxassetid://10734962600",
	["slice"] = "rbxassetid://10734963024",
	["sliders"] = "rbxassetid://10734963400",
	["slidershorizontal"] = "rbxassetid://10734963191",
	["smartphone"] = "rbxassetid://10734963940",
	["smartphonecharging"] = "rbxassetid://10734963671",
	["smile"] = "rbxassetid://10734964441",
	["smileplus"] = "rbxassetid://10734964188",
	["snowflake"] = "rbxassetid://10734964600",
	["sofa"] = "rbxassetid://10734964852",
	["sortasc"] = "rbxassetid://10734965115",
	["sortdesc"] = "rbxassetid://10734965287",
	["speaker"] = "rbxassetid://10734965419",
	["sprout"] = "rbxassetid://10734965572",
	["square"] = "rbxassetid://10734965702",
	["star"] = "rbxassetid://10734966248",
	["starhalf"] = "rbxassetid://10734965897",
	["staroff"] = "rbxassetid://10734966097",
	["stethoscope"] = "rbxassetid://10734966384",
	["sticker"] = "rbxassetid://10734972234",
	["stickynote"] = "rbxassetid://10734972463",
	["stopcircle"] = "rbxassetid://10734972621",
	["stretchhorizontal"] = "rbxassetid://10734972862",
	["stretchvertical"] = "rbxassetid://10734973130",
	["strikethrough"] = "rbxassetid://10734973290",
	["subscript"] = "rbxassetid://10734973457",
	["sun"] = "rbxassetid://10734974297",
	["sundim"] = "rbxassetid://10734973645",
	["sunmedium"] = "rbxassetid://10734973778",
	["sunmoon"] = "rbxassetid://10734973999",
	["sunrise"] = "rbxassetid://10734974522",
	["sunset"] = "rbxassetid://10734974689",
	["sunsnow"] = "rbxassetid://10734974130",
	["superscript"] = "rbxassetid://10734974850",
	["swissfranc"] = "rbxassetid://10734975024",
	["switchcamera"] = "rbxassetid://10734975214",
	["sword"] = "rbxassetid://10734975486",
	["swords"] = "rbxassetid://10734975692",
	["syringe"] = "rbxassetid://10734975932",
	["table"] = "rbxassetid://10734976230",
	["table2"] = "rbxassetid://10734976097",
	["tablet"] = "rbxassetid://10734976394",
	["tag"] = "rbxassetid://10734976528",
	["tags"] = "rbxassetid://10734976739",
	["target"] = "rbxassetid://10734977012",
	["tent"] = "rbxassetid://10734981750",
	["terminal"] = "rbxassetid://10734982144",
	["terminalsquare"] = "rbxassetid://10734981995",
	["textcursor"] = "rbxassetid://10734982395",
	["textcursorinput"] = "rbxassetid://10734982297",
	["thermometer"] = "rbxassetid://10734983134",
	["thermometersnowflake"] = "rbxassetid://10734982571",
	["thermometersun"] = "rbxassetid://10734982771",
	["thumbsdown"] = "rbxassetid://10734983359",
	["thumbsup"] = "rbxassetid://10734983629",
	["ticket"] = "rbxassetid://10734983868",
	["timer"] = "rbxassetid://10734984606",
	["timeroff"] = "rbxassetid://10734984138",
	["timerreset"] = "rbxassetid://10734984355",
	["toggleleft"] = "rbxassetid://10734984834",
	["toggleright"] = "rbxassetid://10734985040",
	["tornado"] = "rbxassetid://10734985247",
	["toybrick"] = "rbxassetid://10747361919",
	["train"] = "rbxassetid://10747362105",
	["trash"] = "rbxassetid://10747362393",
	["trash2"] = "rbxassetid://10747362241",
	["treedeciduous"] = "rbxassetid://10747362534",
	["treepine"] = "rbxassetid://10747362748",
	["trees"] = "rbxassetid://10747363016",
	["trendingdown"] = "rbxassetid://10747363205",
	["trendingup"] = "rbxassetid://10747363465",
	["triangle"] = "rbxassetid://10747363621",
	["trophy"] = "rbxassetid://10747363809",
	["truck"] = "rbxassetid://10747364031",
	["tv"] = "rbxassetid://10747364593",
	["tv2"] = "rbxassetid://10747364302",
	["type"] = "rbxassetid://10747364761",
	["umbrella"] = "rbxassetid://10747364971",
	["underline"] = "rbxassetid://10747365191",
	["undo"] = "rbxassetid://10747365484",
	["undo2"] = "rbxassetid://10747365359",
	["unlink"] = "rbxassetid://10747365771",
	["unlink2"] = "rbxassetid://10747397871",
	["unlock"] = "rbxassetid://10747366027",
	["upload"] = "rbxassetid://10747366434",
	["uploadcloud"] = "rbxassetid://10747366266",
	["usb"] = "rbxassetid://10747366606",
	["user"] = "rbxassetid://10747373176",
	["usercheck"] = "rbxassetid://10747371901",
	["usercog"] = "rbxassetid://10747372167",
	["userminus"] = "rbxassetid://10747372346",
	["userplus"] = "rbxassetid://10747372702",
	["users"] = "rbxassetid://10747373426",
	["userx"] = "rbxassetid://10747372992",
	["utensils"] = "rbxassetid://10747373821",
	["utensilscrossed"] = "rbxassetid://10747373629",
	["venetianmask"] = "rbxassetid://10747374003",
	["verified"] = "rbxassetid://10747374131",
	["vibrate"] = "rbxassetid://10747374489",
	["vibrateoff"] = "rbxassetid://10747374269",
	["video"] = "rbxassetid://10747374938",
	["videooff"] = "rbxassetid://10747374721",
	["view"] = "rbxassetid://10747375132",
	["voicemail"] = "rbxassetid://10747375281",
	["volume"] = "rbxassetid://10747376008",
	["volume1"] = "rbxassetid://10747375450",
	["volume2"] = "rbxassetid://10747375679",
	["volumex"] = "rbxassetid://10747375880",
	["wallet"] = "rbxassetid://10747376205",
	["wand"] = "rbxassetid://10747376565",
	["wand2"] = "rbxassetid://10747376349",
	["watch"] = "rbxassetid://10747376722",
	["waves"] = "rbxassetid://10747376931",
	["webcam"] = "rbxassetid://10747381992",
	["wifi"] = "rbxassetid://10747382504",
	["wifioff"] = "rbxassetid://10747382268",
	["wind"] = "rbxassetid://10747382750",
	["wraptext"] = "rbxassetid://10747383065",
	["wrench"] = "rbxassetid://10747383470",
	["x"] = "rbxassetid://10747384394",
	["xcircle"] = "rbxassetid://10747383819",
	["xoctagon"] = "rbxassetid://10747384037",
	["xsquare"] = "rbxassetid://10747384217",
	["zoomin"] = "rbxassetid://10747384552",
	["zoomout"] = "rbxassetid://10747384679",
}
for name, id in pairs(LucideIcons) do
	if Nebula.Icons[name] == nil then Nebula.Icons[name] = id end
end

-- ///// HELPERS /////
local Connections, Updaters, Themed, AssetBound = {}, {}, {}, {}
local W -- الحالة الداخلية للنافذة

local function L(key)
	local t = Nebula.Strings[Nebula.Language] or Nebula.Strings.en
	return t[key] or Nebula.Strings.en[key] or key
end

local function Theme() return Nebula.Themes[Nebula.Theme] or Nebula.Themes.Purple end

local function Track(conn) Connections[#Connections + 1] = conn return conn end
local function OnUpdate(fn) Updaters[#Updaters + 1] = fn end

local function ThemeValue(key)
	local t = Theme()
	if key == "Gradient" then return ColorSequence.new(t.Accent, t.Deep or t.Accent2) end
	if key == "TextGradient" then return ColorSequence.new(t.Text, t.Accent2) end
	if key == "Outline" then
		-- لون الثيم مع لمعة بيضاء تمشي على الاطار (مثل AHS)
		local dark = t.Deep or t.Accent:Lerp(Color3.new(0, 0, 0), 0.6)
		return ColorSequence.new({
			ColorSequenceKeypoint.new(0, dark), ColorSequenceKeypoint.new(0.45, t.Accent),
			ColorSequenceKeypoint.new(0.78, t.Accent), ColorSequenceKeypoint.new(0.9, Color3.new(1, 1, 1)),
			ColorSequenceKeypoint.new(1, t.Accent2),
		})
	end
	return t[key]
end

local function Bind(obj, prop, key)
	obj[prop] = ThemeValue(key)
	Themed[#Themed + 1] = { obj, prop, key }
end

local function New(class, props, children)
	local obj = Instance.new(class)
	local parent
	if props then
		for k, v in pairs(props) do
			if k == "Parent" then parent = v
			elseif k == "Theme" then for p, key in pairs(v) do Bind(obj, p, key) end
			else obj[k] = v end
		end
	end
	if children then for _, c in ipairs(children) do c.Parent = obj end end
	if parent then obj.Parent = parent end
	return obj
end

local function Tween(obj, time, props, style, dir)
	local tw = TweenService:Create(obj, TweenInfo.new(time, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

local function Corner(parent, r) return New("UICorner", { CornerRadius = r or UDim.new(0, 10), Parent = parent }) end
local function Round(parent) return Corner(parent, UDim.new(1, 0)) end

local function Stroke(parent, key, thickness, transparency)
	return New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = thickness or 1,
		Transparency = transparency or 0, Theme = { Color = key or "Stroke" }, Parent = parent })
end

local function Gradient(parent, rotation)
	return New("UIGradient", { Rotation = rotation or 0, Theme = { Color = "Gradient" }, Parent = parent })
end

local function TextGradient(parent)
	return New("UIGradient", { Theme = { Color = "TextGradient" }, Parent = parent })
end

local function AssetId(v)
	if v == nil or v == "" or v == 0 then return nil end
	v = tostring(v)
	if v:match("^%d+$") then return "rbxassetid://" .. v end
	return v
end

local function ThemeAsset(key)
	local set = Nebula.Assets[Nebula.Theme] or {}
	return AssetId(set[key]) or AssetId((Nebula.Assets.Purple or {})[key])
end

function Nebula:GetIcon(name)
	if not name or name == "" then return "" end
	local key = tostring(name):lower():gsub("[%s%-_]", "")
	return self.Icons[key] or AssetId(name) or ""
end

-- صورة تتبدل مع الثيم، مع شكل بديل اذا ما في كود صورة
local function BindAsset(image, key, fallback)
	local function apply()
		local id = ThemeAsset(key)
		image.Image = id or ""
		image.Visible = id ~= nil
		if fallback then fallback.Visible = id == nil end
	end
	apply()
	AssetBound[#AssetBound + 1] = apply
end

local function Label(props)
	local base = { BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Theme = { TextColor3 = "Text" } }
	for k, v in pairs(props) do
		if k == "Theme" then for p, key in pairs(v) do base.Theme[p] = key end else base[k] = v end
	end
	return New("TextLabel", base)
end

local function IconImage(name, size, key, props)
	local p = { BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size), Image = Nebula:GetIcon(name),
		Theme = { ImageColor3 = key or "Text" } }
	if props then for k, v in pairs(props) do p[k] = v end end
	return New("ImageLabel", p)
end

-- هالة (Glow) خلف عنصر
local function Glow(parent, scale, alpha)
	local holder = New("Frame", { Name = "Glow", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(scale or 2.2, scale or 2.2), ZIndex = 0, Parent = parent })
	local id = AssetId(Nebula.Assets.Glow)
	if id then
		New("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Image = id,
			ImageTransparency = alpha or 0.25, Theme = { ImageColor3 = "Accent" }, Parent = holder })
	else
		for i = 1, 3 do
			local s = 1 - (i - 1) * 0.22
			local ring = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromScale(s, s), BackgroundTransparency = 0.93 - i * 0.05, BorderSizePixel = 0,
				Theme = { BackgroundColor3 = "Accent" }, Parent = holder })
			Round(ring)
		end
	end
	return holder
end

-- الشعار الذي يدور
local Spinners = {}
local function Logo(parent, size, spin)
	local holder = New("Frame", { Name = "Logo", BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size), Parent = parent })
	local fallback = New("Frame", { Size = UDim2.fromScale(0.86, 0.86), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = holder })
	Round(fallback)
	Gradient(fallback, 45)
	New("UIStroke", { Thickness = math.max(1, size / 18), Color = Color3.new(1, 1, 1), Transparency = 0.35, Parent = fallback })
	local gem = New("Frame", { Size = UDim2.fromScale(0.4, 0.4), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Rotation = 45, BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = fallback })
	Corner(gem, UDim.new(0.22, 0))
	local image = New("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit, Parent = holder })
	BindAsset(image, "Logo", fallback)
	if spin ~= false then Spinners[#Spinners + 1] = { holder, spin or 70 } end
	return holder
end

-- صورة لاعب دائرية مع اوتلاين متحرك واطار
local RotatingGradients = {}
local function Outline(stroke)
	local g = New("UIGradient", { Theme = { Color = "Outline" }, Parent = stroke })
	RotatingGradients[#RotatingGradients + 1] = g
	return g
end
local function Avatar(parent, size, userId, thumbType)
	local holder = New("Frame", { Name = "Avatar", BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size), Parent = parent })
	local img = New("ImageLabel", { Name = "Image", Size = UDim2.fromScale(0.82, 0.82), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5), BorderSizePixel = 0, Theme = { BackgroundColor3 = "Element" },
		Image = ("rbxthumb://type=%s&id=%d&w=150&h=150"):format(thumbType or "AvatarHeadShot", userId), Parent = holder })
	Round(img)
	local ring = New("UIStroke", { Thickness = math.max(2, size / 22), Color = Color3.new(1, 1, 1), Parent = img })
	Outline(ring)
	local frame = New("ImageLabel", { Name = "Frame", BackgroundTransparency = 1, Size = UDim2.fromScale(1.12, 1.12),
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 2, Parent = holder })
	BindAsset(frame, "Frame")
	return holder, img
end

local function Clipboard(text)
	local fn = setclipboard or toclipboard or (syn and syn.write_clipboard)
	if fn and pcall(fn, tostring(text)) then
		Nebula:Notify({ Title = L("Copied"), Text = tostring(text), Duration = 2.5, Icon = "copy" })
		return true
	end
	Nebula:Notify({ Title = L("CopyFail"), Text = tostring(text), Duration = 4, Icon = "info" })
	return false
end

local function FormatTime(sec)
	sec = math.max(0, math.floor(sec or 0))
	if sec >= 3600 then return ("%d:%02d:%02d"):format(math.floor(sec / 3600), math.floor((sec % 3600) / 60), sec % 60) end
	return ("%d:%02d"):format(math.floor(sec / 60), sec % 60)
end

-- ///// SAVE /////
local SaveData = { Flags = {}, Playlist = {}, Settings = {} }
local SaveQueued = false

local function LoadSave()
	SaveData.Flags, SaveData.Playlist, SaveData.Settings = {}, {}, {}
	if not (Nebula.SaveFile and readfile and isfile) then return end
	local ok, data = pcall(function()
		if isfile(Nebula.SaveFile) then return HttpService:JSONDecode(readfile(Nebula.SaveFile)) end
	end)
	if ok and type(data) == "table" then
		SaveData.Flags = type(data.Flags) == "table" and data.Flags or {}
		SaveData.Playlist = type(data.Playlist) == "table" and data.Playlist or {}
		SaveData.Settings = type(data.Settings) == "table" and data.Settings or {}
		if data.Theme and Nebula.Themes[data.Theme] then Nebula.Theme = data.Theme end
		if data.Style and Nebula.Styles[data.Style] then Nebula.Style = data.Style end
	end
end

-- يكتب ملف الحفظ الان (الاغاني + الاعدادات + اللون + الستايل)
local function FlushSave()
	SaveQueued = false
	if not (Nebula.SaveFile and writefile) then return false end
	SaveData.Theme, SaveData.Style = Nebula.Theme, Nebula.Style
	local ok, err = pcall(function()
		local folder = Nebula.SaveFile:match("^(.*)/[^/]+$")
		if folder and makefolder and not (isfolder and isfolder(folder)) then pcall(makefolder, folder) end
		writefile(Nebula.SaveFile, HttpService:JSONEncode(SaveData))
	end)
	if not ok then warn("[NebulaUI] save failed: " .. tostring(err)) end
	return ok
end

local function QueueSave()
	if not (Nebula.SaveFile and writefile) or SaveQueued then return end
	SaveQueued = true
	task.delay(0.5, function() if SaveQueued then FlushSave() end end)
end

-- اعدادات داخلية للواجهة (الصوت، التكرار، نوع السكن، مكان الزر ...)
local function Setting(key, default)
	local v = SaveData.Settings[key]
	if v == nil then return default end
	return v
end

local function SetSetting(key, value)
	if SaveData.Settings[key] == value then return end
	SaveData.Settings[key] = value
	QueueSave()
end

function Nebula:Save() return FlushSave() end
function Nebula:ResetSave()
	SaveData.Flags, SaveData.Playlist, SaveData.Settings = {}, {}, {}
	if Nebula.SaveFile and delfile and isfile then pcall(function() if isfile(Nebula.SaveFile) then delfile(Nebula.SaveFile) end end) end
end

local function SetFlag(flag, value)
	if not flag then return end
	Nebula.Flags[flag] = value
	if typeof(value) == "Color3" then value = { value.R, value.G, value.B } end
	if typeof(value) == "EnumItem" then value = value.Name end
	SaveData.Flags[flag] = value
	QueueSave()
end

local function SavedFlag(flag, default)
	if flag and SaveData.Flags[flag] ~= nil then return SaveData.Flags[flag] end
	return default
end

-- ///// سحب ناعم بإصبع واحد فقط /////
local ActiveTouches = {}
local function TouchCount()
	local n = 0
	for _ in pairs(ActiveTouches) do n = n + 1 end
	return n
end

local function TrackTouches()
	table.clear(ActiveTouches)
	Track(UserInputService.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch then ActiveTouches[input] = true end
	end))
	Track(UserInputService.InputEnded:Connect(function(input) ActiveTouches[input] = nil end))
	Track(UserInputService.TouchEnded:Connect(function(input) ActiveTouches[input] = nil end))
end

local function IsPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

-- handle: العنصر الذي تمسكه، target: العنصر الذي يتحرك. اذا في اكثر من إصبع على الشاشة السحب يتوقف.
local function MakeDrag(handle, target, opts)
	opts = opts or {}
	local pos = target.Position
	local sx, sy = pos.X.Scale, pos.Y.Scale
	local goal = Vector2.new(pos.X.Offset, pos.Y.Offset)
	local current = goal
	local dragging, dragInput, startInput, startGoal, moved = false, nil, nil, nil, 0
	local drag = {}

	local function clamp(v)
		if opts.Bounds then
			local lo, hi = opts.Bounds()
			return Vector2.new(math.clamp(v.X, lo.X, math.max(lo.X, hi.X)), math.clamp(v.Y, lo.Y, math.max(lo.Y, hi.Y)))
		end
		return v
	end

	function drag:Set(v) goal = clamp(v) end
	function drag:Get() return goal end
	function drag:Snap(v) goal = clamp(v) current = goal target.Position = UDim2.new(sx, goal.X, sy, goal.Y) end

	handle.InputBegan:Connect(function(input)
		if not IsPress(input) or dragging then return end
		if input.UserInputType == Enum.UserInputType.Touch then
			ActiveTouches[input] = true
			if TouchCount() > 1 then return end
		end
		dragging, dragInput, moved = true, input, 0
		startInput = Vector2.new(input.Position.X, input.Position.Y)
		startGoal = goal
	end)

	Track(UserInputService.InputChanged:Connect(function(input)
		if not dragging then return end
		local isMouse = dragInput.UserInputType == Enum.UserInputType.MouseButton1
		if input ~= dragInput and not (isMouse and input.UserInputType == Enum.UserInputType.MouseMovement) then return end
		if TouchCount() > 1 then dragging = false return end
		local delta = Vector2.new(input.Position.X, input.Position.Y) - startInput
		moved = math.max(moved, delta.Magnitude)
		goal = clamp(startGoal + delta)
	end))

	Track(UserInputService.InputEnded:Connect(function(input)
		if not dragging then return end
		if input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
			if moved < 8 then
				if opts.OnTap then opts.OnTap() end
			elseif opts.OnDrop then
				opts.OnDrop(goal)
			end
		end
	end))

	OnUpdate(function(dt)
		if (goal - current).Magnitude > 0.05 then
			current = current:Lerp(goal, 1 - math.exp(-dt * 16))
			if (goal - current).Magnitude < 0.3 then current = goal end
			target.Position = UDim2.new(sx, current.X, sy, current.Y)
		end
	end)

	return drag
end

-- ///// THEME / STYLE /////
function Nebula:SetTheme(name)
	if not self.Themes[name] then return end
	self.Theme = name
	for _, item in ipairs(Themed) do
		local obj, prop, key = item[1], item[2], item[3]
		local value = ThemeValue(key)
		if typeof(value) == "Color3" then Tween(obj, 0.35, { [prop] = value }) else obj[prop] = value end
	end
	for _, apply in ipairs(AssetBound) do apply() end
	if W and W.RebuildBubbles then W.RebuildBubbles() end
	QueueSave()
end

function Nebula:SetStyle(name)
	if not self.Styles[name] then return end
	self.Style = name
	if W and W.RebuildBubbles then W.RebuildBubbles() end
	QueueSave()
end

function Nebula:SetAssets(assets)
	for k, v in pairs(assets) do
		if type(v) == "table" then
			self.Assets[k] = self.Assets[k] or {}
			for k2, v2 in pairs(v) do self.Assets[k][k2] = v2 end
		else
			self.Assets[k] = v
		end
	end
	for _, apply in ipairs(AssetBound) do apply() end
	if W and W.RebuildBubbles then W.RebuildBubbles() end
end

-- ///// NOTIFICATIONS /////
local NotifyHolder

function Nebula:Notify(cfg)
	if not NotifyHolder then return end
	cfg = type(cfg) == "table" and cfg or { Text = tostring(cfg) }
	local title = cfg.Title or cfg[1] or "Nebula"
	local text = cfg.Text or cfg.Content or cfg.Description or cfg[2] or ""
	local duration = cfg.Duration or cfg.Time or cfg[3] or 5

	local wrap = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), ClipsDescendants = false, Parent = NotifyHolder })
	local card = New("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.new(1.2, 0, 0, 0), BackgroundTransparency = 0.08, Theme = { BackgroundColor3 = "Panel" }, Parent = wrap })
	Corner(card, UDim.new(0, 12))
	Stroke(card, "Accent", 1.2, 0.3)
	New("UIPadding", { PaddingTop = UDim.new(0, 9), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 40), PaddingRight = UDim.new(0, 10), Parent = card })
	New("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = card })
	local badge = New("Frame", { Size = UDim2.fromOffset(24, 24), Position = UDim2.fromOffset(-32, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = card })
	Round(badge) Gradient(badge, 45)
	IconImage(cfg.Icon or "bell", 14, nil, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ImageColor3 = Color3.new(1, 1, 1), Theme = {}, Parent = badge })
	Label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 13, Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 1, Parent = card })
	Label({ Text = text, TextSize = 11, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true,
		TextTruncate = Enum.TextTruncate.None, LayoutOrder = 2, Theme = { TextColor3 = "DimText" }, Parent = card })
	local barBack = New("Frame", { Size = UDim2.new(1, 30, 0, 3), Position = UDim2.new(0, -30, 1, 6), AnchorPoint = Vector2.new(0, 1),
		BackgroundTransparency = 0.7, BorderSizePixel = 0, Theme = { BackgroundColor3 = "Stroke" }, Parent = card })
	Round(barBack)
	local bar = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = barBack })
	Round(bar) Gradient(bar)

	local closed = false
	local function close()
		if closed then return end
		closed = true
		Tween(card, 0.35, { Position = UDim2.new(1.2, 0, 0, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		task.delay(0.3, function()
			Tween(wrap, 0.2, { Size = UDim2.new(1, 0, 0, 0) })
			task.wait(0.22)
			wrap:Destroy()
		end)
	end
	card.Activated:Connect(close)

	task.spawn(function()
		task.wait()
		local h = card.AbsoluteSize.Y / math.max(NotifyHolder.AbsoluteSize.X / 270, 0.01)
		if h <= 1 then h = 58 end
		Tween(wrap, 0.25, { Size = UDim2.new(1, 0, 0, h) })
		Tween(card, 0.45, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Back)
		Tween(bar, duration, { Size = UDim2.fromScale(0, 1) }, Enum.EasingStyle.Linear)
		task.wait(duration)
		close()
	end)
	return { Close = close }
end

-- ///// WINDOW /////
local MAIN_W, MAIN_H, TOP_H, SIDE_W = 600, 380, 44, 170
local TabMethods = {}
TabMethods.__index = TabMethods

local function RoundButton(parent, icon, size, pos)
	local btn = New("ImageButton", { AutoButtonColor = false, Size = UDim2.fromOffset(size, size), Position = pos,
		BackgroundTransparency = 0.35, Theme = { BackgroundColor3 = "Element" }, Parent = parent })
	Round(btn)
	local st = Stroke(btn, "Stroke", 1, 0.2)
	local img = IconImage(icon, math.floor(size * 0.5), "Text", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = btn })
	btn.MouseEnter:Connect(function() Tween(btn, 0.2, { BackgroundTransparency = 0 }) end)
	btn.MouseLeave:Connect(function() Tween(btn, 0.2, { BackgroundTransparency = 0.35 }) end)
	btn.MouseButton1Down:Connect(function() Tween(img, 0.12, { Size = UDim2.fromOffset(size * 0.38, size * 0.38) }) end)
	btn.InputEnded:Connect(function(i) if IsPress(i) then Tween(img, 0.25, { Size = UDim2.fromOffset(size * 0.5, size * 0.5) }, Enum.EasingStyle.Back) end end)
	return btn, img, st
end

function Nebula:MakeWindow(cfg)
	cfg = cfg or {}
	local title = cfg[1] or cfg.Title or cfg.Name or "Nebula Hub"
	local subtitle = cfg[2] or cfg.SubTitle or "NebulaUI " .. Nebula.Version
	local saveFile = cfg[3] or cfg.SaveFolder or cfg.SaveFile
	-- الحفظ شغال تلقائيا. لايقافه: SaveFile = false
	if type(saveFile) == "string" then
		Nebula.SaveFile = saveFile
	elseif saveFile == false or cfg.Save == false then
		Nebula.SaveFile = nil
	else
		local clean = (tostring(title):gsub("[^%w%-_ ]", ""))
		Nebula.SaveFile = "NebulaUI/" .. (clean ~= "" and clean or "Hub") .. ".json"
	end
	if cfg.Theme and Nebula.Themes[cfg.Theme] then Nebula.Theme = cfg.Theme end
	if cfg.Style and Nebula.Styles[cfg.Style] then Nebula.Style = cfg.Style end
	if cfg.Language then Nebula.Language = cfg.Language end
	if cfg.Assets then Nebula:SetAssets(cfg.Assets) end
	LoadSave()
	TrackTouches()

	local guiParent = (gethui and gethui()) or CoreGui
	local old = guiParent:FindFirstChild("NebulaUI") or (LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("NebulaUI"))
	if old then old:Destroy() end

	local Gui = New("ScreenGui", { Name = "NebulaUI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 9999,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
	if not pcall(function() Gui.Parent = guiParent end) or not Gui.Parent then
		Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	local Camera = workspace.CurrentCamera
	local function Viewport() return Camera and Camera.ViewportSize or Vector2.new(1280, 720) end
	local function BaseScale()
		local vp = Viewport()
		return math.clamp(math.min(vp.X / (MAIN_W + 50), vp.Y / (MAIN_H + 30)), 0.5, 1) * (cfg.Scale or 1)
	end

	W = { Gui = Gui, Tabs = {}, Open = true, Minimized = false, Hidden = false, Destroyed = false }
	local Window = {}

	-- Notifications holder
	NotifyHolder = New("Frame", { Name = "Notifications", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -14, 1, -14), Size = UDim2.new(0, 270, 1, -28), ZIndex = 200, Parent = Gui }, {
		New("UIListLayout", { VerticalAlignment = Enum.VerticalAlignment.Bottom, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
	})

	-- Main
	local Main = New("Frame", { Name = "Main", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, -math.floor(MAIN_H * BaseScale() / 2)),
		Size = UDim2.fromOffset(MAIN_W, MAIN_H), BackgroundTransparency = 0.04, BorderSizePixel = 0, Visible = false,
		Theme = { BackgroundColor3 = "Background" }, Parent = Gui })
	Corner(Main, UDim.new(0, 16))
	local Scale = New("UIScale", { Scale = 0, Parent = Main })
	local mainStroke = New("UIStroke", { Thickness = 2, Color = Color3.new(1, 1, 1), Parent = Main })
	Outline(mainStroke)
	W.Main, W.Scale = Main, Scale

	local bg = New("ImageLabel", { Name = "Background", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
		ScaleType = Enum.ScaleType.Crop, ImageTransparency = 0.42, ZIndex = 0, Parent = Main })
	Corner(bg, UDim.new(0, 16))
	BindAsset(bg, "Background")

	-- الكرات التي تطلع بالخلفية
	local BubbleLayer = New("Frame", { Name = "Bubbles", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -10, 1, -10), ClipsDescendants = true, ZIndex = 1, Parent = Main })
	local bubbles, clock = {}, 0
	local LAYER_W, LAYER_H = MAIN_W - 10, MAIN_H - 10

	function W.RebuildBubbles()
		for _, b in ipairs(bubbles) do b.Gui:Destroy() end
		bubbles = {}
		local style = Nebula.Styles[Nebula.Style] or Nebula.Styles.Bubbles
		local orb, t = ThemeAsset("Orb"), Theme()
		for i = 1, style.Count do
			local size = math.random(style.Min, style.Max)
			local gui
			if orb then
				gui = New("ImageLabel", { BackgroundTransparency = 1, Image = orb, ImageTransparency = style.Alpha - 0.1 })
			else
				gui = New("Frame", { BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = style.Alpha - 0.25, BorderSizePixel = 0 }, {
					New("UICorner", { CornerRadius = UDim.new(1, 0) }),
					New("UIGradient", { Rotation = 55, Color = ColorSequence.new(Color3.new(1, 1, 1):Lerp(t.Accent2, 0.35), t.Accent),
						Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.45, 0.45), NumberSequenceKeypoint.new(1, 0.15) }) }),
					New("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = math.min(0.9, style.Alpha + 0.15), Thickness = 1 }),
				})
			end
			gui.Size = UDim2.fromOffset(size, size)
			gui.AnchorPoint = Vector2.new(0.5, 0.5)
			gui.Parent = BubbleLayer
			bubbles[i] = { Gui = gui, Size = size, X = math.random() * LAYER_W, Y = math.random() * (LAYER_H + size),
				Speed = style.Speed[1] + math.random() * (style.Speed[2] - style.Speed[1]),
				Sway = 4 + math.random() * 14, Freq = 0.4 + math.random() * 1.2, Phase = math.random() * 6.28 }
		end
	end

	OnUpdate(function(dt)
		if not Main.Visible then return end
		clock = clock + dt
		for _, b in ipairs(bubbles) do
			b.Y = b.Y - b.Speed * dt
			if b.Y < -b.Size then
				b.Y = LAYER_H + b.Size
				b.X = math.random() * LAYER_W
			end
			b.Gui.Position = UDim2.fromOffset(b.X + math.sin(clock * b.Freq + b.Phase) * b.Sway, b.Y)
		end
	end)

	-- Top bar
	local TopBar = New("Frame", { Name = "TopBar", Active = true, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, TOP_H), ZIndex = 3, Parent = Main })
	local topLogo = Logo(TopBar, 28, 60)
	topLogo.Position = UDim2.fromOffset(12, 8)
	local topSpin = Spinners[#Spinners]
	local TitleLabel = Label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 15, Position = UDim2.fromOffset(48, 6),
		Size = UDim2.new(1, -140, 0, 18), Parent = TopBar })
	local SubLabel = Label({ Text = subtitle, TextSize = 10, Position = UDim2.fromOffset(48, 24), Size = UDim2.new(1, -140, 0, 12),
		Theme = { TextColor3 = "DimText" }, Parent = TopBar })
	local MinBtn, MinImg = RoundButton(TopBar, "minus", 26, UDim2.new(1, -70, 0, 9))
	local CloseBtn = RoundButton(TopBar, "x", 26, UDim2.new(1, -38, 0, 9))
	local mainDrag = MakeDrag(TopBar, Main)

	-- Sidebar
	local Side = New("Frame", { Name = "Sidebar", Position = UDim2.fromOffset(8, TOP_H), Size = UDim2.new(0, SIDE_W, 1, -TOP_H - 8),
		BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 3, Theme = { BackgroundColor3 = "Panel" }, Parent = Main })
	Corner(Side, UDim.new(0, 12))
	Stroke(Side, "Stroke", 1, 0.55)
	local TabList = New("ScrollingFrame", { BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, -70),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2,
		ScrollingDirection = Enum.ScrollingDirection.Y, Theme = { ScrollBarImageColor3 = "Accent" }, Parent = Side }, {
		New("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
		New("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }),
	})

	-- بطاقة اللاعب: صورة دائرية + الاسم + ID + زر السكن
	local Profile = New("TextButton", { Name = "Profile", Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 6, 1, -6), Size = UDim2.new(1, -12, 0, 58), BackgroundTransparency = 0.3,
		Theme = { BackgroundColor3 = "Element" }, Parent = Side })
	Corner(Profile, UDim.new(0, 12))
	Stroke(Profile, "Stroke", 1, 0.3)
	local avatarHolder = Avatar(Profile, 44, LocalPlayer.UserId)
	avatarHolder.Position = UDim2.fromOffset(5, 7)
	Label({ Text = LocalPlayer.DisplayName, Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.fromOffset(53, 9),
		Size = UDim2.new(1, -87, 0, 14), Parent = Profile })
	Label({ Text = "@" .. LocalPlayer.Name, TextSize = 9, Position = UDim2.fromOffset(53, 24), Size = UDim2.new(1, -87, 0, 11),
		Theme = { TextColor3 = "DimText" }, Parent = Profile })
	Label({ Text = "ID " .. LocalPlayer.UserId, TextSize = 9, Position = UDim2.fromOffset(53, 36), Size = UDim2.new(1, -87, 0, 11),
		Theme = { TextColor3 = "Accent2" }, Parent = Profile })
	Profile.Activated:Connect(function() Clipboard(LocalPlayer.UserId) end)
	local StudioBtn = RoundButton(Profile, "shirt", 28, UDim2.new(1, -33, 0.5, -14))
	Glow(StudioBtn, 1.7)

	-- Pages
	local Pages = New("Frame", { Name = "Pages", BackgroundTransparency = 1, Position = UDim2.fromOffset(SIDE_W + 16, TOP_H),
		Size = UDim2.new(1, -SIDE_W - 24, 1, -TOP_H - 8), ZIndex = 3, Parent = Main })
	W.Pages, W.TabList = Pages, TabList

	-- ///// عرض / اخفاء /////
	local shown = false
	local function ShowMain(state)
		shown = state
		if state then
			Main.Visible = true
			Tween(Scale, 0.45, { Scale = BaseScale() }, Enum.EasingStyle.Back)
		else
			Tween(Scale, 0.28, { Scale = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			task.delay(0.3, function() if not shown then Main.Visible = false end end)
		end
	end

	if Camera then
		Track(Camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
			if shown then Scale.Scale = BaseScale() end
		end))
	end

	local function ScreenBounds(size)
		return function()
			local vp = Viewport()
			return Vector2.new(4, 4), Vector2.new(vp.X - size - 4, vp.Y - size - 4)
		end
	end

	-- ///// التصغير (مثل AHS): الواجهة تنكمش الى شريط العنوان، يبقى الشعار يدور + الاسم + زر التصغير + زر الاغلاق /////
	local minToken = 0
	function Window:Minimize(state)
		if W.Hidden or W.Destroyed then return end
		if state == nil then state = not W.Minimized end
		if state == W.Minimized then return end
		W.Minimized = state
		minToken = minToken + 1
		local token = minToken
		MinImg.Image = Nebula:GetIcon(state and "plus" or "minus")
		if topSpin then topSpin[2] = state and 230 or 60 end
		if state then
			Main.ClipsDescendants = true
			Tween(Main, 0.4, { Size = UDim2.fromOffset(MAIN_W, TOP_H) })
			task.delay(0.4, function()
				if token == minToken and W.Minimized and not W.Destroyed then Side.Visible = false Pages.Visible = false end
			end)
		else
			Side.Visible = true
			Pages.Visible = true
			Tween(Main, 0.45, { Size = UDim2.fromOffset(MAIN_W, MAIN_H) })
			task.delay(0.47, function()
				if token == minToken and not W.Minimized and not W.Destroyed then Main.ClipsDescendants = false end
			end)
		end
	end

	-- اظهار / اخفاء الواجهة (ليس تصغير)
	function Window:Toggle(state)
		if W.Destroyed then return end
		if state == nil then state = W.Hidden end
		W.Hidden = not state
		ShowMain(state)
	end
	Window.Show = function() Window:Toggle(true) end
	Window.Hide = function() Window:Toggle(false) end

	-- ///// الزر العائم (يتحرك بإصبع واحد فقط) /////
	function Window:AddToggleButton(bcfg)
		bcfg = bcfg or {}
		if W.ToggleButton then W.ToggleButton:Destroy() end
		local size = bcfg.Size or 48
		local vp = Viewport()
		local savedPos = Setting("ButtonPos")
		if not bcfg.Position and type(savedPos) == "table" and tonumber(savedPos[1]) and tonumber(savedPos[2]) then
			bcfg.Position = UDim2.fromOffset(math.clamp(savedPos[1], 4, math.max(4, vp.X - size - 4)), math.clamp(savedPos[2], 4, math.max(4, vp.Y - size - 4)))
		end
		local btn = New("ImageButton", { Name = "ToggleButton", AutoButtonColor = false, Size = UDim2.fromOffset(size, size),
			Position = bcfg.Position or UDim2.fromOffset(18, math.floor(vp.Y * 0.3)), BackgroundTransparency = 0.08, ZIndex = 60,
			Theme = { BackgroundColor3 = "Panel" }, Parent = Gui })
		Corner(btn, bcfg.Corner or UDim.new(0, 15))
		local st = New("UIStroke", { Thickness = 2, Color = Color3.new(1, 1, 1), Parent = btn })
		Outline(st)
		Glow(btn, 1.8)
		local custom = AssetId(bcfg.Image)
		if custom then
			local img = New("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), Image = custom, ZIndex = 2, Parent = btn })
			Corner(img, bcfg.Corner or UDim.new(0, 12))
		else
			local lg = Logo(btn, size - 12, false)
			lg.Position = UDim2.fromOffset(6, 6)
			lg.ZIndex = 2
		end
		local pop = New("UIScale", { Parent = btn })
		MakeDrag(btn, btn, { Bounds = ScreenBounds(size), OnTap = function()
			pop.Scale = 0.82
			Tween(pop, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
			Window:Toggle()
		end, OnDrop = function(p) SetSetting("ButtonPos", { math.floor(p.X), math.floor(p.Y) }) end })
		W.ToggleButton = btn
		return btn
	end
	Window.AddMinimizeButton = function(_, bcfg) -- توافق مع Redz
		bcfg = bcfg or {}
		local b = bcfg.Button or {}
		return Window:AddToggleButton({ Image = b.Image or bcfg.Image, Size = b.Size and b.Size.X.Offset or bcfg.Size, Position = b.Position })
	end

	-- ///// Dialog /////
	function Window:Dialog(dcfg)
		if Main:FindFirstChild("Dialog") then return end
		local overlay = New("TextButton", { Name = "Dialog", Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, ZIndex = 100, Parent = Main })
		Corner(overlay, UDim.new(0, 16))
		local card = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(300, 0),
			AutomaticSize = Enum.AutomaticSize.Y, Theme = { BackgroundColor3 = "Panel" }, Parent = overlay })
		Corner(card, UDim.new(0, 14))
		Stroke(card, "Accent", 1.4, 0.2)
		local cs = New("UIScale", { Scale = 0.7, Parent = card })
		New("UIPadding", { PaddingTop = UDim.new(0, 16), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16), Parent = card })
		New("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center, Parent = card })
		Label({ Text = dcfg.Title or dcfg[1] or "Dialog", Font = Enum.Font.GothamBold, TextSize = 16, Size = UDim2.new(1, 0, 0, 20),
			TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 1, Parent = card })
		Label({ Text = dcfg.Text or dcfg.Content or dcfg[2] or "", TextSize = 12, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 2,
			Theme = { TextColor3 = "DimText" }, Parent = card })
		local row = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 3, Parent = card }, {
			New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Bottom, SortOrder = Enum.SortOrder.LayoutOrder }),
		})
		local Dialog = {}
		function Dialog:Close()
			Tween(overlay, 0.2, { BackgroundTransparency = 1 })
			Tween(cs, 0.2, { Scale = 0.7 })
			task.delay(0.2, function() overlay:Destroy() end)
		end
		local options = dcfg.Options or dcfg.Buttons or { { "OK" } }
		for i, opt in ipairs(options) do
			local name, fn = opt[1] or opt.Name or opt.Title, opt[2] or opt.Callback
			local btn = New("TextButton", { Text = tostring(name), AutoButtonColor = false, Font = Enum.Font.GothamBold, TextSize = 12,
				Size = UDim2.new(1 / #options, -8, 0, 28), LayoutOrder = i, Theme = { TextColor3 = "Text" }, Parent = row })
			Corner(btn, UDim.new(0, 9))
			if i == 1 then
				Bind(btn, "BackgroundColor3", "Accent")
				Stroke(btn, "Accent2", 1, 0.35)
			else
				Bind(btn, "BackgroundColor3", "Element")
				Stroke(btn, "Stroke")
			end
			btn.Activated:Connect(function()
				Dialog:Close()
				if fn then task.spawn(fn) end
			end)
		end
		Tween(overlay, 0.25, { BackgroundTransparency = 0.45 })
		Tween(cs, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
		return Dialog
	end

	function Window:Destroy()
		if W.Destroyed then return end
		W.Destroyed = true
		FlushSave()
		for _, c in ipairs(Connections) do pcall(function() c:Disconnect() end) end
		if W.Sound then pcall(function() W.Sound:Destroy() end) end
		Gui:Destroy()
		table.clear(Connections) table.clear(Updaters) table.clear(Themed) table.clear(AssetBound)
		table.clear(Spinners) table.clear(RotatingGradients)
		NotifyHolder = nil
	end

	function Window:Close()
		if W.Minimized then Window:Minimize() end
		Window:Dialog({ Title = L("CloseTitle"), Text = L("CloseText"), Options = {
			{ L("Yes"), function()
				ShowMain(false)
				task.wait(0.3)
				Window:Destroy()
			end },
			{ L("No") },
		} })
	end
	Window.CloseBtn, Window.MinimizeBtn = Window.Close, Window.Minimize

	MinBtn.Activated:Connect(function() Window:Minimize() end)
	CloseBtn.Activated:Connect(function() Window:Close() end)

	function Window:Set(t, s)
		if type(t) == "string" then TitleLabel.Text = t end
		if type(s) == "string" then SubLabel.Text = s end
	end

	function Window:Notify(...) return Nebula:Notify(...) end

	-- ///// Tabs /////
	function Window:SelectTab(tab)
		for _, t in ipairs(W.Tabs) do
			local on = t == tab
			t.Page.Visible = on
			Tween(t.Button, 0.25, { BackgroundTransparency = on and 0.45 or 1 })
			Tween(t.Fill, 0.25, { BackgroundTransparency = on and 0.15 or 1 })
			Tween(t.Bar, 0.3, { Size = on and UDim2.fromOffset(3, 16) or UDim2.fromOffset(3, 0) })
			t.Label.Font = on and Enum.Font.GothamBold or Enum.Font.GothamMedium
		end
		if tab then
			tab.Page.Position = UDim2.fromOffset(0, 14)
			Tween(tab.Page, 0.35, { Position = UDim2.fromOffset(0, 0) })
		end
		W.Selected = tab
	end

	function Window:MakeTab(tcfg)
		tcfg = type(tcfg) == "table" and tcfg or { tcfg }
		local name = tcfg[1] or tcfg.Name or tcfg.Title or "Tab"
		local icon = tcfg[2] or tcfg.Icon

		local btn = New("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1,
			LayoutOrder = #W.Tabs + 1, Theme = { BackgroundColor3 = "Element" }, Parent = TabList })
		Corner(btn, UDim.new(0, 9))
		local fill = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = btn })
		Corner(fill, UDim.new(0, 9))
		New("UIGradient", { Theme = { Color = "Gradient" }, Transparency = NumberSequence.new(0.35, 0.95), Parent = fill })
		local bar = New("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(3, 0),
			BorderSizePixel = 0, ZIndex = 2, Theme = { BackgroundColor3 = "Text" }, Parent = btn })
		Round(bar)
		local hasIcon = icon and Nebula:GetIcon(icon) ~= ""
		if hasIcon then
			IconImage(icon, 15, "Text", { Position = UDim2.new(0, 12, 0.5, -7), ZIndex = 2, Parent = btn })
		end
		local lbl = Label({ Text = name, TextSize = 12, Position = UDim2.fromOffset(hasIcon and 34 or 14, 0),
			Size = UDim2.new(1, hasIcon and -38 or -18, 1, 0), ZIndex = 2, Parent = btn })

		local page = New("ScrollingFrame", { Name = name, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1),
			Visible = false, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2,
			ScrollingDirection = Enum.ScrollingDirection.Y, Theme = { ScrollBarImageColor3 = "Accent" }, Parent = Pages }, {
			New("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
			New("UIPadding", { PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingTop = UDim.new(0, 1), PaddingLeft = UDim.new(0, 1) }),
		})

		local Tab = setmetatable({ Page = page, Button = btn, Fill = fill, Bar = bar, Label = lbl, Window = Window, Count = 0 }, TabMethods)
		W.Tabs[#W.Tabs + 1] = Tab
		btn.Activated:Connect(function() Window:SelectTab(Tab) end)
		if #W.Tabs == 1 then Window:SelectTab(Tab) end
		return Tab
	end

	-- تابات جاهزة
	function Window:AddInfoTab(tcfg)
		local tab = Window:MakeTab(tcfg or { "Info", "info" })
		tab:AddPlayerInfo() tab:AddPlaceInfo() tab:AddServerInfo()
		return tab
	end
	function Window:AddMusicTab(tcfg, mcfg)
		local tab = Window:MakeTab(tcfg or { "Music", "music" })
		return tab, tab:AddMusicPlayer(mcfg)
	end
	function Window:AddAppearanceTab(tcfg)
		local tab = Window:MakeTab(tcfg or { "Appearance", "palette" })
		tab:AddThemePicker() tab:AddStylePicker()
		return tab
	end

	function Window:OpenAvatarStudio() Nebula._OpenStudio(Window, Main) end
	StudioBtn.Activated:Connect(function() Window:OpenAvatarStudio() end)

	-- ///// الحلقة الرئيسية /////
	Track(RunService.RenderStepped:Connect(function(dt)
		for _, s in ipairs(Spinners) do s[1].Rotation = (s[1].Rotation + s[2] * dt) % 360 end
		for _, g in ipairs(RotatingGradients) do g.Rotation = (g.Rotation + 130 * dt) % 360 end
		for _, fn in ipairs(Updaters) do fn(dt) end
	end))

	W.RebuildBubbles()
	if cfg.ToggleButton ~= false then Window:AddToggleButton(type(cfg.ToggleButton) == "table" and cfg.ToggleButton or { Image = cfg.ToggleImage }) end

	-- ///// Intro: الشعار يدور بالنص /////
	if cfg.Intro ~= false then
		local intro = New("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(220, 150), ZIndex = 150, Parent = Gui })
		local is = New("UIScale", { Scale = 0, Parent = intro })
		local holder = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(96, 96), Position = UDim2.new(0.5, -48, 0, 0), Parent = intro })
		Glow(holder, 1.9)
		local lg = Logo(holder, 96, 220)
		lg.ZIndex = 2
		local it = Label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 22, TextXAlignment = Enum.TextXAlignment.Center,
			Position = UDim2.fromOffset(0, 108), Size = UDim2.new(1, 0, 0, 26), TextTransparency = 1, Parent = intro })
		New("UIStroke", { Thickness = 1.5, Transparency = 0.4, Theme = { Color = "Accent" }, Parent = it })
		task.spawn(function()
			Tween(is, 0.7, { Scale = 1 }, Enum.EasingStyle.Elastic)
			Tween(it, 0.6, { TextTransparency = 0 })
			task.wait(cfg.IntroTime or 1.6)
			Tween(is, 0.35, { Scale = 0 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			task.wait(0.35)
			intro:Destroy()
			if not W.Destroyed and not W.Hidden then ShowMain(true) end
		end)
	else
		ShowMain(true)
	end

	Nebula.Window = Window
	return Window
end

-- ///// ELEMENTS /////
local function Fire(cb, ...)
	if type(cb) ~= "function" then return end
	local args = table.pack(...)
	task.spawn(function()
		local ok, err = pcall(cb, table.unpack(args, 1, args.n))
		if not ok then warn("[NebulaUI] callback error: " .. tostring(err)) end
	end)
end

local function Card(tab, props)
	tab.Count = tab.Count + 1
	local card = New("Frame", { Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 0.3, BorderSizePixel = 0,
		LayoutOrder = tab.Count, Theme = { BackgroundColor3 = "Element" }, Parent = tab.Page })
	if props then for k, v in pairs(props) do card[k] = v end end
	Corner(card, UDim.new(0, 10))
	Stroke(card, "Stroke", 1, 0.5)
	return card
end

-- صف عام: عنوان + وصف + مكان على اليمين للتحكم
local function Row(tab, title, desc, rightWidth)
	rightWidth = rightWidth or 0
	local card = Card(tab, { AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0) })
	New("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center, Parent = card })
	local head = New("Frame", { Name = "Head", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1, Parent = card })
	New("UISizeConstraint", { MinSize = Vector2.new(0, 38), Parent = head })
	local text = New("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -(rightWidth + 26), 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y, Parent = head }, {
		New("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }),
		New("UIPadding", { PaddingTop = UDim.new(0, 11), PaddingBottom = UDim.new(0, 10) }),
	})
	local titleLabel = Label({ Text = title or "", Font = Enum.Font.GothamBold, TextSize = 12, Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextTruncate = Enum.TextTruncate.None, RichText = true, LayoutOrder = 1, Parent = text })
	local descLabel = Label({ Text = desc or "", TextSize = 10, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true, TextTruncate = Enum.TextTruncate.None, RichText = true, LayoutOrder = 2, Visible = (desc or "") ~= "",
		Theme = { TextColor3 = "DimText" }, Parent = text })
	local right = New("Frame", { Name = "Right", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 6),
		Size = UDim2.fromOffset(rightWidth, 26), Parent = head })

	local obj = { Frame = card, Head = head, Right = right }
	function obj:Visible(state) card.Visible = state ~= false end
	function obj:Destroy() card:Destroy() end
	function obj:SetTitle(t) titleLabel.Text = tostring(t) end
	function obj:SetDesc(d) descLabel.Text = tostring(d or "") descLabel.Visible = (d or "") ~= "" end
	return obj
end

local function Clickable(obj)
	local btn = New("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = obj.Head })
	btn.MouseButton1Down:Connect(function() Tween(obj.Frame, 0.12, { BackgroundTransparency = 0.05 }) end)
	btn.InputEnded:Connect(function(i) if IsPress(i) then Tween(obj.Frame, 0.3, { BackgroundTransparency = 0.3 }) end end)
	btn.MouseLeave:Connect(function() Tween(obj.Frame, 0.3, { BackgroundTransparency = 0.3 }) end)
	return btn
end

local function Args(cfg, ...)
	cfg = type(cfg) == "table" and cfg or { cfg }
	return cfg, cfg[1] or cfg.Name or cfg.Title or "", cfg.Desc or cfg.Description or ""
end

function TabMethods:AddSection(cfg)
	local _, name = Args(cfg)
	self.Count = self.Count + 1
	local frame = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24), LayoutOrder = self.Count, Parent = self.Page })
	local bar = New("Frame", { Size = UDim2.fromOffset(4, 14), Position = UDim2.fromOffset(4, 6), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = frame })
	Round(bar) Gradient(bar, 90)
	local lbl = New("TextLabel", { BackgroundTransparency = 1, Text = name, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -16, 1, 0), Parent = frame })
	TextGradient(lbl)
	local Section = {}
	function Section:Set(t) lbl.Text = tostring(t) end
	function Section:Visible(s) frame.Visible = s ~= false end
	function Section:Destroy() frame:Destroy() end
	return Section
end

function TabMethods:AddParagraph(cfg)
	cfg = type(cfg) == "table" and cfg or { cfg }
	local obj = Row(self, cfg[1] or cfg.Title or cfg.Name or "", cfg[2] or cfg.Text or cfg.Desc or cfg.Description or "")
	function obj:Set(t, d) if t then obj:SetTitle(t) end if d then obj:SetDesc(d) end end
	return obj
end
TabMethods.AddLabel = TabMethods.AddParagraph

-- زر Click
function TabMethods:AddButton(cfg)
	local c, name, desc = Args(cfg)
	local callback = c[2] or c.Callback
	local obj = Row(self, name, desc, 26)
	local badge = New("Frame", { Size = UDim2.fromOffset(26, 26), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = obj.Right })
	Round(badge) Gradient(badge, 45)
	local icon = IconImage(c.Icon or "play", 12, nil, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		ImageColor3 = Color3.new(1, 1, 1), Theme = {}, Parent = badge })
	local pop = New("UIScale", { Parent = badge })
	Clickable(obj).Activated:Connect(function()
		pop.Scale = 0.75
		Tween(pop, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
		Fire(callback)
	end)
	function obj:Callback(fn) callback = fn end
	function obj:Set(t, d) if type(t) == "function" then callback = t else obj:SetTitle(t) if d then obj:SetDesc(d) end end end
	function obj:SetIcon(i) icon.Image = Nebula:GetIcon(i) end
	return obj
end

-- زر On / Off
function TabMethods:AddToggle(cfg)
	local c, name, desc = Args(cfg)
	local flag, callback = c.Flag, c[3] or c.Callback
	local default = c[2]
	if type(default) ~= "boolean" then default = c.Default end
	local value = SavedFlag(flag, default) == true
	local obj = Row(self, name, desc, 42)
	local switch = New("Frame", { Size = UDim2.fromOffset(42, 22), Position = UDim2.fromOffset(0, 2), BorderSizePixel = 0,
		Theme = { BackgroundColor3 = "Background" }, Parent = obj.Right })
	Round(switch)
	local st = Stroke(switch, "Stroke", 1, 0.2)
	local fill = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = switch })
	Round(fill) Gradient(fill)
	local knob = New("Frame", { Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 11, 0.5, 0),
		BackgroundTransparency = 1, ZIndex = 3, Parent = switch })
	Round(New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 2, Parent = knob }))
	local halo = Glow(knob, 2.6)
	halo.Visible = false

	local function render(animate)
		local t = animate and 0.3 or 0
		Tween(knob, t, { Position = UDim2.new(0, value and 31 or 11, 0.5, 0) }, Enum.EasingStyle.Back)
		Tween(fill, t, { BackgroundTransparency = value and 0 or 1 })
		Tween(st, t, { Transparency = value and 1 or 0.2 })
		halo.Visible = value
	end
	local function set(v, silent)
		value = v == true
		render(true)
		SetFlag(flag, value)
		if not silent then Fire(callback, value) end
	end
	render(false)
	Nebula.Flags[flag or name] = value
	Clickable(obj).Activated:Connect(function() set(not value) end)
	if value then Fire(callback, value) end

	function obj:Set(v, d)
		if type(v) == "boolean" then set(v) elseif type(v) == "function" then callback = v else obj:SetTitle(v) if d then obj:SetDesc(d) end end
	end
	function obj:Get() return value end
	function obj:Callback(fn) callback = fn end
	return obj
end

-- شريط سحب داخلي (يستعمله السلايدر، الاغاني، الالوان)
local function SliderCore(parent, page, props, onChange)
	local track = New("Frame", { BorderSizePixel = 0, Active = true, Theme = { BackgroundColor3 = "Background" }, Parent = parent })
	for k, v in pairs(props) do track[k] = v end
	Round(track)
	Stroke(track, "Stroke", 1, 0.4)
	local hit = New("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 16, 1, 22), ZIndex = 6, Parent = track })
	local fill = New("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = track })
	Round(fill) Gradient(fill)
	local knob = New("Frame", { Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5),
		BackgroundTransparency = 1, ZIndex = 4, Parent = track })
	local dot = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 2, Parent = knob })
	Round(dot)
	Stroke(dot, "Accent", 2.5, 0)
	local halo = Glow(knob, 2.4)
	local kscale = New("UIScale", { Parent = knob })

	local core = { Track = track, Fill = fill, Knob = knob, Dragging = false, Pct = 0 }
	local dragInput

	function core:SetPct(p, animate)
		p = math.clamp(p, 0, 1)
		core.Pct = p
		if animate then
			Tween(fill, 0.18, { Size = UDim2.fromScale(p, 1) })
			Tween(knob, 0.18, { Position = UDim2.fromScale(p, 0.5) })
		else
			fill.Size = UDim2.fromScale(p, 1)
			knob.Position = UDim2.fromScale(p, 0.5)
		end
	end

	local function fromInput(input)
		local w = track.AbsoluteSize.X
		if w <= 0 then return end
		onChange(math.clamp((input.Position.X - track.AbsolutePosition.X) / w, 0, 1), true)
	end

	hit.InputBegan:Connect(function(input)
		if not IsPress(input) or core.Dragging then return end
		core.Dragging, dragInput = true, input
		if page then page.ScrollingEnabled = false end
		Tween(kscale, 0.2, { Scale = 1.3 }, Enum.EasingStyle.Back)
		Tween(halo, 0.2, { Size = UDim2.fromScale(3.4, 3.4) })
		fromInput(input)
	end)
	Track(UserInputService.InputChanged:Connect(function(input)
		if not core.Dragging then return end
		if input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement then fromInput(input) end
	end))
	Track(UserInputService.InputEnded:Connect(function(input)
		if not core.Dragging then return end
		if input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 then
			core.Dragging = false
			if page then page.ScrollingEnabled = true end
			Tween(kscale, 0.25, { Scale = 1 }, Enum.EasingStyle.Back)
			Tween(halo, 0.25, { Size = UDim2.fromScale(2.4, 2.4) })
			if core.OnRelease then core.OnRelease(core.Pct) end
		end
	end))
	return core
end

local function StepButton(parent, text, pos)
	local b = New("TextButton", { Text = text, AutoButtonColor = false, Font = Enum.Font.GothamBold, TextSize = 14, Size = UDim2.fromOffset(22, 22),
		Position = pos, BackgroundTransparency = 0.2, Theme = { BackgroundColor3 = "Background", TextColor3 = "Text" }, Parent = parent })
	Round(b)
	Stroke(b, "Stroke", 1, 0.3)
	return b
end

-- Slider اسطوري مع هالة وازرار تقديم / ترجيع
function TabMethods:AddSlider(cfg)
	local c, name, desc = Args(cfg)
	local min = c.Min or c.MinValue or c[2] or 0
	local max = c.Max or c.MaxValue or c[3] or 100
	local inc = c.Increase or c.Increment or c.Step or c[4] or 1
	local flag, callback = c.Flag, c.Callback or c[6]
	local value = tonumber(SavedFlag(flag, c.Default or c[5] or min)) or min
	local suffix = c.Suffix or ""

	local hasDesc = desc ~= ""
	local card = Card(self, { Size = UDim2.new(1, 0, 0, hasDesc and 70 or 58) })
	Label({ Text = name, Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.fromOffset(12, 9), Size = UDim2.new(1, -90, 0, 14), Parent = card })
	local descLabel = Label({ Text = desc, TextSize = 10, Position = UDim2.fromOffset(12, 24), Size = UDim2.new(1, -90, 0, 12), Visible = hasDesc,
		Theme = { TextColor3 = "DimText" }, Parent = card })
	local valueBox = New("TextBox", { Text = "", ClearTextOnFocus = true, Font = Enum.Font.GothamBold, TextSize = 11, AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -10, 0, 6), Size = UDim2.fromOffset(62, 20), BackgroundTransparency = 0.2,
		Theme = { BackgroundColor3 = "Background", TextColor3 = "Accent2" }, Parent = card })
	Corner(valueBox, UDim.new(0, 7))
	Stroke(valueBox, "Stroke", 1, 0.3)

	local y = hasDesc and 42 or 30
	local minus = StepButton(card, "-", UDim2.fromOffset(10, y))
	local plus = StepButton(card, "+", UDim2.new(1, -32, 0, y))
	local obj = { Frame = card }
	local core

	local function fmt(v)
		if inc % 1 == 0 then return tostring(math.floor(v + 0.5)) .. suffix end
		return (("%.2f"):format(v):gsub("0+$", ""):gsub("%.$", "")) .. suffix
	end
	local function set(v, animate, silent)
		v = math.clamp(math.floor((v - min) / inc + 0.5) * inc + min, min, max)
		local changed = v ~= value
		value = v
		core:SetPct(max > min and (v - min) / (max - min) or 0, animate)
		valueBox.Text = fmt(v)
		if changed or not silent then
			SetFlag(flag, value)
			if not silent then Fire(callback, value) end
		end
	end

	core = SliderCore(card, self.Page, { Position = UDim2.new(0, 42, 0, y + 7), Size = UDim2.new(1, -84, 0, 8) }, function(p)
		local v = min + (max - min) * p
		local snapped = math.clamp(math.floor((v - min) / inc + 0.5) * inc + min, min, max)
		if snapped ~= value then set(snapped, false) end
	end)
	minus.Activated:Connect(function() set(value - inc, true) end)
	plus.Activated:Connect(function() set(value + inc, true) end)
	valueBox.FocusLost:Connect(function()
		local n = tonumber((valueBox.Text:gsub("[^%d%.%-]", "")))
		if n then set(n, true) else valueBox.Text = fmt(value) end
	end)
	set(value, false, true)
	Nebula.Flags[flag or name] = value
	if c.CallOnStart ~= false then Fire(callback, value) end

	function obj:Set(v, d) if type(v) == "number" then set(v, true) elseif type(v) == "function" then callback = v end end
	function obj:Get() return value end
	function obj:Callback(fn) callback = fn end
	function obj:Visible(s) card.Visible = s ~= false end
	function obj:Destroy() card:Destroy() end
	function obj:SetDesc(d) descLabel.Text = tostring(d) end
	return obj
end

function TabMethods:AddDropdown(cfg)
	local c, name, desc = Args(cfg)
	local options = c.Options or c[2] or {}
	local multi = c.MultiSelect or c.Multi or false
	local flag, callback = c.Flag, c.Callback or c[4]
	local default = SavedFlag(flag, c.Default or c[3])
	local selected = {}
	if type(default) == "table" then for _, v in ipairs(default) do selected[v] = true end elseif default ~= nil then selected[default] = true end

	local obj = Row(self, name, desc, 130)
	local pill = New("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.2, ZIndex = 6,
		Theme = { BackgroundColor3 = "Background" }, Parent = obj.Right })
	Corner(pill, UDim.new(0, 8))
	Stroke(pill, "Stroke", 1, 0.3)
	local pillText = Label({ Text = "...", TextSize = 11, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -30, 1, 0), ZIndex = 7, Parent = pill })
	local arrow = IconImage("chevrondown", 14, "Accent2", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), ZIndex = 7, Parent = pill })

	local listWrap = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), ClipsDescendants = true, LayoutOrder = 2, Parent = obj.Frame })
	local list = New("ScrollingFrame", { BackgroundTransparency = 0.3, BorderSizePixel = 0, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, -10),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2, ScrollingDirection = Enum.ScrollingDirection.Y,
		Theme = { BackgroundColor3 = "Background", ScrollBarImageColor3 = "Accent" }, Parent = listWrap }, {
		New("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }),
		New("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 7) }),
	})
	Corner(list, UDim.new(0, 8))

	local open, rows = false, {}
	local function current()
		if not multi then for k in pairs(selected) do return k end return nil end
		local out = {}
		for _, o in ipairs(options) do if selected[o] then out[#out + 1] = o end end
		return out
	end
	local function refresh()
		local cur = current()
		if multi then pillText.Text = #cur > 0 and table.concat(cur, ", ") or "..." else pillText.Text = cur ~= nil and tostring(cur) or "..." end
		for opt, r in pairs(rows) do
			local on = selected[opt] == true
			Tween(r.Button, 0.2, { BackgroundTransparency = on and 0.35 or 1 })
			r.Check.Visible = on
		end
	end
	local function commit(silent)
		refresh()
		local cur = current()
		SetFlag(flag, cur)
		Nebula.Flags[flag or name] = cur
		if not silent then Fire(callback, cur) end
	end
	local function setOpen(state)
		open = state
		local h = state and (math.min(#options, 5) * 27 + 20) or 0
		Tween(listWrap, 0.28, { Size = UDim2.new(1, 0, 0, h) })
		Tween(arrow, 0.28, { Rotation = state and 180 or 0 })
	end
	local function build()
		for _, r in pairs(rows) do r.Button:Destroy() end
		rows = {}
		for i, opt in ipairs(options) do
			local b = New("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, LayoutOrder = i,
				Theme = { BackgroundColor3 = "Accent" }, Parent = list })
			Corner(b, UDim.new(0, 6))
			Label({ Text = tostring(opt), TextSize = 11, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -30, 1, 0), Parent = b })
			local check = IconImage("check", 13, "Text", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Visible = false, Parent = b })
			rows[opt] = { Button = b, Check = check }
			b.Activated:Connect(function()
				if multi then
					selected[opt] = not selected[opt] or nil
				else
					selected = { [opt] = true }
					setOpen(false)
				end
				commit()
			end)
		end
		if open then setOpen(true) end
	end
	pill.Activated:Connect(function() setOpen(not open) end)
	build()
	commit(true)
	if next(selected) ~= nil and c.CallOnStart ~= false then Fire(callback, current()) end

	function obj:Get() return current() end
	function obj:Select(opt)
		if type(opt) == "number" then opt = options[opt] end
		if opt == nil then return end
		if multi then selected[opt] = true else selected = { [opt] = true } end
		commit()
	end
	function obj:Add(...)
		for _, o in ipairs({ ... }) do
			if type(o) == "table" then for _, v in ipairs(o) do options[#options + 1] = v end else options[#options + 1] = o end
		end
		build() refresh()
	end
	function obj:Remove(opt)
		local i = table.find(options, opt)
		if i then table.remove(options, i) selected[opt] = nil build() commit(true) end
	end
	function obj:Clear() options = {} selected = {} build() commit(true) end
	function obj:Set(newOptions, clear)
		if type(newOptions) == "table" then
			if clear ~= false then selected = {} end
			options = newOptions
			build() commit(true)
		elseif type(newOptions) == "function" then callback = newOptions end
	end
	function obj:Callback(fn) callback = fn end
	return obj
end

function TabMethods:AddTextBox(cfg)
	local c, name, desc = Args(cfg)
	local flag, callback = c.Flag, c.Callback or c[4]
	local obj = Row(self, name, desc, 150)
	local box = New("TextBox", { Text = tostring(SavedFlag(flag, c.Default or c[2] or "")), PlaceholderText = c.PlaceholderText or c.Placeholder or c[3] or "...",
		ClearTextOnFocus = c.ClearText == true, Font = Enum.Font.GothamMedium, TextSize = 11, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.2,
		TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6, Theme = { BackgroundColor3 = "Background", TextColor3 = "Text", PlaceholderColor3 = "DimText" }, Parent = obj.Right })
	Corner(box, UDim.new(0, 8))
	local st = Stroke(box, "Stroke", 1, 0.3)
	New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = box })
	box.Focused:Connect(function() Tween(st, 0.2, { Color = Theme().Accent, Transparency = 0 }) end)
	box.FocusLost:Connect(function(enter)
		Tween(st, 0.2, { Color = Theme().Stroke, Transparency = 0.3 })
		if c.EnterOnly and not enter then return end
		SetFlag(flag, box.Text)
		Fire(callback, box.Text)
	end)
	obj.Box = box
	function obj:Set(v) box.Text = tostring(v) SetFlag(flag, box.Text) Fire(callback, box.Text) end
	function obj:Get() return box.Text end
	function obj:Callback(fn) callback = fn end
	return obj
end

function TabMethods:AddKeybind(cfg)
	local c, name, desc = Args(cfg)
	local flag, callback = c.Flag, c.Callback or c[3]
	local saved = SavedFlag(flag, c.Default or c[2])
	local key = typeof(saved) == "EnumItem" and saved or (type(saved) == "string" and Enum.KeyCode[saved]) or nil
	local obj = Row(self, name, desc, 80)
	local btn = New("TextButton", { Text = key and key.Name or "None", AutoButtonColor = false, Font = Enum.Font.GothamBold, TextSize = 11,
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.2, ZIndex = 6, Theme = { BackgroundColor3 = "Background", TextColor3 = "Accent2" }, Parent = obj.Right })
	Corner(btn, UDim.new(0, 8))
	Stroke(btn, "Stroke", 1, 0.3)
	local listening = false
	btn.Activated:Connect(function() listening = true btn.Text = "..." end)
	Track(UserInputService.InputBegan:Connect(function(input, processed)
		if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if listening then
			listening = false
			key = input.KeyCode
			btn.Text = key.Name
			SetFlag(flag, key)
			if c.Changed then Fire(c.Changed, key) end
		elseif key and input.KeyCode == key and not processed then
			Fire(callback, key)
		end
	end))
	function obj:Set(k) key = k btn.Text = k and k.Name or "None" SetFlag(flag, k) end
	function obj:Get() return key end
	return obj
end

function TabMethods:AddColorPicker(cfg)
	local c, name, desc = Args(cfg)
	local flag, callback = c.Flag, c.Callback or c[3]
	local saved = SavedFlag(flag, c.Default or c[2] or Color3.fromRGB(160, 90, 255))
	if type(saved) == "table" then saved = Color3.new(saved[1] or 1, saved[2] or 1, saved[3] or 1) end
	local h, s, v = saved:ToHSV()
	local obj = Row(self, name, desc, 34)
	local swatch = New("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.fromOffset(34, 24), Position = UDim2.fromOffset(0, 1),
		BackgroundColor3 = saved, ZIndex = 6, Parent = obj.Right })
	Corner(swatch, UDim.new(0, 8))
	Stroke(swatch, "Text", 1.2, 0.4)
	local panel = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), ClipsDescendants = true, LayoutOrder = 2, Parent = obj.Frame })
	local cores = {}
	local function apply(silent)
		local col = Color3.fromHSV(h, s, v)
		swatch.BackgroundColor3 = col
		SetFlag(flag, col)
		Nebula.Flags[flag or name] = col
		if not silent then Fire(callback, col) end
	end
	for i, label in ipairs({ "H", "S", "V" }) do
		Label({ Text = label, Font = Enum.Font.GothamBold, TextSize = 11, Position = UDim2.fromOffset(14, (i - 1) * 24 + 2), Size = UDim2.fromOffset(14, 14),
			Theme = { TextColor3 = "DimText" }, Parent = panel })
		cores[i] = SliderCore(panel, self.Page, { Position = UDim2.new(0, 36, 0, (i - 1) * 24 + 5), Size = UDim2.new(1, -56, 0, 8) }, function(p)
			if i == 1 then h = p elseif i == 2 then s = p else v = p end
			cores[i]:SetPct(p)
			apply()
		end)
	end
	cores[1]:SetPct(h) cores[2]:SetPct(s) cores[3]:SetPct(v)
	local open = false
	swatch.Activated:Connect(function()
		open = not open
		Tween(panel, 0.28, { Size = UDim2.new(1, 0, 0, open and 80 or 0) })
	end)
	apply(true)
	function obj:Set(col) h, s, v = col:ToHSV() cores[1]:SetPct(h) cores[2]:SetPct(s) cores[3]:SetPct(v) apply() end
	function obj:Get() return Color3.fromHSV(h, s, v) end
	return obj
end

-- اختيار من عدة ازرار (يستعمل للثيم والستايل)
local function ChipRow(tab, title, names, getCurrent, onPick, dotColor)
	local card = Card(tab, { Size = UDim2.new(1, 0, 0, 68) })
	Label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.fromOffset(12, 9), Size = UDim2.new(1, -24, 0, 14), Parent = card })
	local row = New("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 30), Size = UDim2.new(1, -20, 0, 30), Parent = card }, {
		New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local chips = {}
	local function refresh()
		for n, chip in pairs(chips) do
			local on = n == getCurrent()
			Tween(chip.Stroke, 0.2, { Transparency = on and 0 or 0.6, Thickness = on and 1.8 or 1 })
			Tween(chip.Button, 0.2, { BackgroundTransparency = on and 0 or 0.4 })
		end
	end
	for i, n in ipairs(names) do
		local b = New("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1 / #names, -6, 1, 0), BackgroundTransparency = 0.4,
			LayoutOrder = i, Theme = { BackgroundColor3 = "Background" }, Parent = row })
		Corner(b, UDim.new(0, 9))
		local st = Stroke(b, "Accent", 1, 0.6)
		local x = 8
		if dotColor then
			local dot = New("Frame", { Size = UDim2.fromOffset(14, 14), Position = UDim2.new(0, 8, 0.5, -7), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = b })
			Round(dot)
			local a, a2 = dotColor(n)
			New("UIGradient", { Color = ColorSequence.new(a, a2), Rotation = 45, Parent = dot })
			x = 28
		end
		Label({ Text = n, TextSize = 11, Font = Enum.Font.GothamBold, Position = UDim2.fromOffset(x, 0), Size = UDim2.new(1, -x - 4, 1, 0), Parent = b })
		chips[n] = { Button = b, Stroke = st }
		b.Activated:Connect(function() onPick(n) refresh() end)
	end
	refresh()
	return { Frame = card, Refresh = refresh }
end

function TabMethods:AddThemePicker(cfg)
	local names = {}
	for n in pairs(Nebula.Themes) do names[#names + 1] = n end
	table.sort(names, function(a, b) if a == "Purple" then return true elseif b == "Purple" then return false end return a > b end)
	return ChipRow(self, (cfg and cfg.Title) or L("Theme"), names, function() return Nebula.Theme end,
		function(n) Nebula:SetTheme(n) end, function(n) return Nebula.Themes[n].Accent, Nebula.Themes[n].Accent2 end)
end

function TabMethods:AddStylePicker(cfg)
	return ChipRow(self, (cfg and cfg.Title) or L("Style"), { "Bubbles", "Water", "Glass", "Off" }, function() return Nebula.Style end,
		function(n) Nebula:SetStyle(n) end)
end

-- الزر الملون لونه ثابت (بدون تدرج على الزر نفسه) حتى تبقى الكتابة ظاهرة دائما
local SelParts = setmetatable({}, { __mode = "k" })
local function SmallButton(parent, text, props, solid)
	local b = New("TextButton", { Text = text, AutoButtonColor = false, Font = Enum.Font.GothamBold, TextSize = 11, Size = UDim2.fromOffset(80, 26),
		Theme = { TextColor3 = "Text" }, Parent = parent })
	if props then for k, v in pairs(props) do b[k] = v end end
	Corner(b, UDim.new(0, 8))
	if solid ~= false then
		Bind(b, "BackgroundColor3", "Accent")
		Stroke(b, "Accent2", 1, 0.35)
	else
		Bind(b, "BackgroundColor3", "Background")
		b.BackgroundTransparency = 0.2
		Stroke(b, "Stroke", 1, 0.3)
	end
	-- طبقة الاختيار: لون خفيف فوق الزر + اطار، والكتابة تبقى ظاهرة
	local sel = New("Frame", { Name = "Sel", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
		Theme = { BackgroundColor3 = "Accent" }, Parent = b })
	Corner(sel, UDim.new(0, 8))
	SelParts[b] = { sel, Stroke(sel, "Accent2", 1.5, 1) }
	local pop = New("UIScale", { Parent = b })
	b.Activated:Connect(function() pop.Scale = 0.9 Tween(pop, 0.3, { Scale = 1 }, Enum.EasingStyle.Back) end)
	return b
end

local function SetSelected(b, on)
	local parts = SelParts[b]
	if not parts then return end
	Tween(parts[1], 0.2, { BackgroundTransparency = on and 0.6 or 1 })
	Tween(parts[2], 0.2, { Transparency = on and 0 or 1 })
end

local function InputBox(parent, placeholder, props)
	local box = New("TextBox", { Text = "", PlaceholderText = placeholder, ClearTextOnFocus = false, Font = Enum.Font.GothamMedium, TextSize = 11,
		BackgroundTransparency = 0.2, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		Theme = { BackgroundColor3 = "Background", TextColor3 = "Text", PlaceholderColor3 = "DimText" }, Parent = parent })
	if props then for k, v in pairs(props) do box[k] = v end end
	Corner(box, UDim.new(0, 8))
	Stroke(box, "Stroke", 1, 0.3)
	New("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = box })
	return box
end

-- ///// MUSIC PLAYER /////
function TabMethods:AddMusicPlayer(cfg)
	cfg = cfg or {}
	local page = self.Page
	local sound = New("Sound", { Name = "NebulaMusic", Volume = math.clamp(tonumber(Setting("Volume", cfg.Volume or 0.5)) or 0.5, 0, 2), Parent = SoundService })
	if W.Sound then pcall(function() W.Sound:Destroy() end) end
	W.Sound = sound

	local playlist, index, loop, shuffle = {}, 0, Setting("Loop", false) == true, Setting("Shuffle", false) == true
	sound.Looped = loop
	local Player = { Sound = sound }

	-- بطاقة المشغل
	local card = Card(self, { Size = UDim2.new(1, 0, 0, 152) })
	local disc = New("Frame", { Size = UDim2.fromOffset(46, 46), Position = UDim2.fromOffset(12, 12), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = card })
	Round(disc) Gradient(disc, 45)
	Glow(disc, 1.7)
	local discIcon = IconImage("music", 22, nil, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ImageColor3 = Color3.new(1, 1, 1), Theme = {}, ZIndex = 2, Parent = disc })
	local titleLabel = Label({ Text = L("NoSong"), Font = Enum.Font.GothamBold, TextSize = 13, Position = UDim2.fromOffset(70, 16), Size = UDim2.new(1, -82, 0, 16), Parent = card })
	local subLabel = Label({ Text = L("Empty"), TextSize = 10, Position = UDim2.fromOffset(70, 35), Size = UDim2.new(1, -82, 0, 12), Theme = { TextColor3 = "DimText" }, Parent = card })
	local curLabel = Label({ Text = "0:00", TextSize = 10, Position = UDim2.fromOffset(14, 84), Size = UDim2.fromOffset(60, 12), Theme = { TextColor3 = "DimText" }, Parent = card })
	local lenLabel = Label({ Text = "0:00", TextSize = 10, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 84), Size = UDim2.fromOffset(60, 12),
		TextXAlignment = Enum.TextXAlignment.Right, Theme = { TextColor3 = "DimText" }, Parent = card })

	local seek
	seek = SliderCore(card, page, { Position = UDim2.new(0, 16, 0, 70), Size = UDim2.new(1, -32, 0, 8) }, function(p)
		seek:SetPct(p)
		curLabel.Text = FormatTime(p * sound.TimeLength)
	end)
	seek.OnRelease = function(p)
		if sound.TimeLength > 0 then sound.TimePosition = p * sound.TimeLength end
	end

	local controls = New("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 104), Size = UDim2.new(1, 0, 0, 38), Parent = card }, {
		New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local function ctl(icon, size, order)
		local b, img = RoundButton(controls, icon, size, UDim2.new())
		b.LayoutOrder = order
		return b, img
	end
	local loopBtn, loopImg = ctl("repeat", 28, 1)
	local prevBtn = ctl("skipback", 30, 2)
	local backBtn = ctl("rewind", 30, 3)
	local playBtn, playImg = ctl("play", 38, 4)
	local fwdBtn = ctl("fastforward", 30, 5)
	local nextBtn = ctl("skipforward", 30, 6)
	local stopBtn = ctl("x", 28, 7)
	local playFill = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 0, Parent = playBtn })
	Round(playFill) Gradient(playFill, 45)

	-- الصوت + اضافة كود
	local card2 = Card(self, { Size = UDim2.new(1, 0, 0, 74) })
	IconImage("volume", 14, "DimText", { Position = UDim2.fromOffset(12, 11), Parent = card2 })
	local volume
	volume = SliderCore(card2, page, { Position = UDim2.new(0, 38, 0, 14), Size = UDim2.new(1, -56, 0, 8) }, function(p)
		volume:SetPct(p)
		sound.Volume = p * 2
		SetSetting("Volume", math.floor(sound.Volume * 100 + 0.5) / 100)
	end)
	volume:SetPct(sound.Volume / 2)
	local idBox = InputBox(card2, L("SongId"), { Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -106, 0, 26) })
	local addBtn = SmallButton(card2, L("Add"), { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 38), Size = UDim2.fromOffset(80, 26) })

	-- قائمة الاغاني
	local listCard = Card(self, { AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0) })
	New("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = listCard })
	New("UIPadding", { PaddingTop = UDim.new(0, 9), PaddingBottom = UDim.new(0, 9), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = listCard })
	local listHead = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24), LayoutOrder = 0, Parent = listCard })
	local listTitle = Label({ Text = L("Playlist"), Font = Enum.Font.GothamBold, TextSize = 12, Size = UDim2.new(1, -60, 1, 0), Parent = listHead })
	local shuffleBtn, shuffleImg = RoundButton(listHead, "shuffle", 22, UDim2.new(1, -50, 0, 1))
	local clearBtn = RoundButton(listHead, "trash", 22, UDim2.new(1, -24, 0, 1))
	local rows = {}

	local function persist()
		SaveData.Playlist = {}
		for i, s in ipairs(playlist) do SaveData.Playlist[i] = { Id = s.Id, Name = s.Name } end
		QueueSave()
	end

	local rebuild
	local function showCurrent()
		local song = playlist[index]
		titleLabel.Text = song and song.Name or L("NoSong")
		subLabel.Text = song and ("ID " .. song.Id) or L("Empty")
		for i, r in ipairs(rows) do Tween(r, 0.2, { BackgroundTransparency = i == index and 0.55 or 1 }) end
		listTitle.Text = ("%s  (%d)"):format(L("Playlist"), #playlist)
	end

	function Player:Play(i)
		if #playlist == 0 then return end
		index = ((i or index) - 1) % #playlist + 1
		local song = playlist[index]
		sound:Stop()
		sound.SoundId = "rbxassetid://" .. song.Id
		sound.TimePosition = 0
		sound:Play()
		SetSetting("Song", song.Id)
		showCurrent()
	end
	function Player:Toggle()
		if index == 0 then return Player:Play(1) end
		if sound.IsPlaying then sound:Pause() elseif sound.IsPaused then sound:Resume() else sound:Play() end
	end
	function Player:Pause() sound:Pause() end
	function Player:Stop() sound:Stop() sound.TimePosition = 0 end
	function Player:Next()
		if shuffle and #playlist > 2 then
			local n
			repeat n = math.random(#playlist) until n ~= index
			Player:Play(n)
		else
			Player:Play(index + 1)
		end
	end
	function Player:Clear()
		sound:Stop()
		table.clear(playlist)
		index = 0
		rebuild() persist()
	end
	function Player:SetShuffle(on)
		shuffle = on == true
		SetSetting("Shuffle", shuffle)
		Tween(shuffleImg, 0.2, { ImageColor3 = shuffle and Theme().Accent2 or Theme().Text })
	end
	function Player:SetLoop(on)
		loop = on == true
		sound.Looped = loop
		SetSetting("Loop", loop)
	end
	function Player:GetPlaylist() return playlist end
	function Player:Previous()
		if sound.TimePosition > 3 then sound.TimePosition = 0 else Player:Play(index - 1) end
	end
	function Player:Seek(delta)
		if sound.TimeLength > 0 then sound.TimePosition = math.clamp(sound.TimePosition + delta, 0, sound.TimeLength - 0.1) end
	end
	function Player:Remove(i)
		table.remove(playlist, i)
		if i == index then sound:Stop() index = 0 elseif i < index then index = index - 1 end
		rebuild() persist()
	end
	function Player:Add(id, name, silent)
		id = tonumber(tostring(id):match("%d+"))
		if not id then
			if not silent then Nebula:Notify({ Title = L("BadId"), Text = L("SongId"), Icon = "music", Duration = 3 }) end
			return
		end
		for _, s in ipairs(playlist) do if s.Id == id then return s end end
		local song = { Id = id, Name = name or ("Audio " .. id) }
		playlist[#playlist + 1] = song
		rebuild() persist()
		if not name then
			task.spawn(function()
				local ok, info = pcall(function() return MarketplaceService:GetProductInfo(id) end)
				if ok and info and info.Name and table.find(playlist, song) then
					song.Name = info.Name
					rebuild() persist()
				end
			end)
		end
		return song
	end

	function rebuild()
		for _, r in ipairs(rows) do r:Destroy() end
		rows = {}
		for i, song in ipairs(playlist) do
			local r = New("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, LayoutOrder = i,
				Theme = { BackgroundColor3 = "Accent" }, Parent = listCard })
			Corner(r, UDim.new(0, 7))
			Label({ Text = ("%d.  %s"):format(i, song.Name), TextSize = 11, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -110, 1, 0), Parent = r })
			Label({ Text = tostring(song.Id), TextSize = 9, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -32, 0, 0), Size = UDim2.fromOffset(70, 28),
				TextXAlignment = Enum.TextXAlignment.Right, Theme = { TextColor3 = "DimText" }, Parent = r })
			local del = RoundButton(r, "trash", 20, UDim2.new(1, -24, 0.5, -10))
			r.Activated:Connect(function() Player:Play(i) end)
			del.Activated:Connect(function() Player:Remove(i) end)
			rows[i] = r
		end
		showCurrent()
	end

	-- تقدر تكتب اكثر من كود مرة واحدة (بينهم مسافة او فاصلة)
	local function addFromBox()
		local first, added = #playlist == 0, 0
		for id in idBox.Text:gmatch("%d+") do
			if Player:Add(id, nil, true) then added = added + 1 end
		end
		if added == 0 then
			Nebula:Notify({ Title = L("BadId"), Text = L("SongId"), Icon = "music", Duration = 3 })
			return
		end
		idBox.Text = ""
		if first then Player:Play(1) end
	end
	addBtn.Activated:Connect(addFromBox)
	idBox.FocusLost:Connect(function(enter) if enter and idBox.Text ~= "" then addFromBox() end end)
	shuffleBtn.Activated:Connect(function() Player:SetShuffle(not shuffle) end)
	clearBtn.Activated:Connect(function()
		if #playlist == 0 then return end
		if Nebula.Window and Nebula.Window.Dialog then
			Nebula.Window:Dialog({ Title = L("Playlist"), Text = L("ClearText"), Options = { { L("Yes"), function() Player:Clear() end }, { L("No") } } })
		else
			Player:Clear()
		end
	end)
	playBtn.Activated:Connect(function() Player:Toggle() end)
	nextBtn.Activated:Connect(function() Player:Next() end)
	prevBtn.Activated:Connect(function() Player:Previous() end)
	backBtn.Activated:Connect(function() Player:Seek(-(cfg.SeekStep or 10)) end)
	fwdBtn.Activated:Connect(function() Player:Seek(cfg.SeekStep or 10) end)
	stopBtn.Activated:Connect(function() Player:Stop() end)
	loopBtn.Activated:Connect(function()
		Player:SetLoop(not loop)
		Tween(loopImg, 0.2, { ImageColor3 = loop and Theme().Accent2 or Theme().Text })
	end)
	Track(sound.Ended:Connect(function() if not loop and #playlist > 0 then Player:Next() end end))

	local lastSec, wasPlaying = -1, nil
	OnUpdate(function(dt)
		local playing = sound.IsPlaying
		if playing ~= wasPlaying then
			wasPlaying = playing
			playImg.Image = Nebula:GetIcon(playing and "pause" or "play")
		end
		if playing then discIcon.Rotation = (discIcon.Rotation + 90 * dt) % 360 end
		local len = sound.TimeLength
		if not seek.Dragging then
			seek:SetPct(len > 0 and sound.TimePosition / len or 0)
			local sec = math.floor(sound.TimePosition)
			if sec ~= lastSec then lastSec = sec curLabel.Text = FormatTime(sec) end
		end
		lenLabel.Text = FormatTime(len)
	end)

	local seen = {}
	local function seed(list)
		for _, s in ipairs(list or {}) do
			local id = type(s) == "table" and (s.Id or s[1]) or s
			local name = type(s) == "table" and (s.Name or s[2]) or nil
			id = tonumber(tostring(id):match("%d+"))
			if id and not seen[id] then seen[id] = true Player:Add(id, name, true) end
		end
	end
	-- القائمة المحفوظة ترجع كما تركتها. قائمة السكربت الجاهزة تضاف مرة واحدة فقط (حتى لا ترجع الاغاني التي حذفتها).
	seed(SaveData.Playlist)
	if not Setting("Seeded") then
		seed(cfg.Playlist)
		SetSetting("Seeded", true)
	end
	local lastSong = Setting("Song")
	for i, s in ipairs(playlist) do
		if s.Id == lastSong then
			index = i
			sound.SoundId = "rbxassetid://" .. s.Id
			break
		end
	end
	if loop then loopImg.ImageColor3 = Theme().Accent2 end
	if shuffle then shuffleImg.ImageColor3 = Theme().Accent2 end
	rebuild()
	if cfg.AutoPlay and index > 0 then Player:Play(index) end
	return Player
end

-- ///// INFO /////
local function InfoCard(tab, title, icon)
	local card = Card(tab, { AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0) })
	New("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = card })
	New("UIPadding", { PaddingTop = UDim.new(0, 9), PaddingBottom = UDim.new(0, 9), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = card })
	local head = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 18), LayoutOrder = 0, Parent = card })
	IconImage(icon, 14, "Accent2", { Position = UDim2.fromOffset(0, 2), Parent = head })
	Label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.fromOffset(20, 0), Size = UDim2.new(1, -20, 1, 0), Parent = head })
	local order = 10
	local info = { Frame = card }
	function info:Add(obj) order = order + 1 obj.LayoutOrder = order obj.Parent = card return obj end
	function info:Line(label, value, copy)
		local line = info:Add(New("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20) }))
		Label({ Text = label, TextSize = 11, Size = UDim2.new(0.4, 0, 1, 0), Theme = { TextColor3 = "DimText" }, Parent = line })
		local val = Label({ Text = tostring(value), TextSize = 11, Font = Enum.Font.GothamBold, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, copy == false and 0 or -20, 0, 0),
			Size = UDim2.new(0.6, copy == false and 0 or -20, 1, 0), TextXAlignment = Enum.TextXAlignment.Right, Parent = line })
		if copy ~= false then
			IconImage("copy", 12, "Accent2", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Parent = line })
			line.Activated:Connect(function() Clipboard(val.Text) end)
		end
		return function(v) val.Text = tostring(v) end
	end
	return info
end

function TabMethods:AddPlayerInfo()
	local info = InfoCard(self, L("Player"), "user")
	local head = info:Add(New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 66) }))
	local av = Avatar(head, 60, LocalPlayer.UserId)
	av.Position = UDim2.fromOffset(2, 3)
	Label({ Text = LocalPlayer.DisplayName, Font = Enum.Font.GothamBold, TextSize = 15, Position = UDim2.fromOffset(74, 14), Size = UDim2.new(1, -78, 0, 18), Parent = head })
	Label({ Text = "@" .. LocalPlayer.Name, TextSize = 11, Position = UDim2.fromOffset(74, 34), Size = UDim2.new(1, -78, 0, 14), Theme = { TextColor3 = "DimText" }, Parent = head })
	info:Line(L("Name"), LocalPlayer.DisplayName)
	info:Line(L("Username"), LocalPlayer.Name)
	info:Line(L("UserId"), LocalPlayer.UserId)
	info:Line(L("AccountAge"), LocalPlayer.AccountAge .. " " .. L("Days"), false)
	info:Line(L("Membership"), LocalPlayer.MembershipType.Name, false)
	info:Line(L("Device"), UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and "Mobile" or "PC", false)
	local okEx, exName = pcall(function() return identifyexecutor and identifyexecutor() end)
	info:Line(L("Executor"), okEx and exName or "Unknown", false)
	return info
end

function TabMethods:AddPlaceInfo()
	local info = InfoCard(self, L("Place"), "mappin")
	local banner = info:Add(New("ImageLabel", { Size = UDim2.new(1, 0, 0, 96), BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop,
		Image = ("rbxthumb://type=Asset&id=%d&w=420&h=420"):format(game.PlaceId), Theme = { BackgroundColor3 = "Background" } }))
	Corner(banner, UDim.new(0, 9))
	local shade = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Parent = banner })
	Corner(shade, UDim.new(0, 9))
	New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0.15), Parent = shade })
	local icon = New("ImageLabel", { Size = UDim2.fromOffset(44, 44), AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 8, 1, -8), BorderSizePixel = 0,
		Image = ("rbxthumb://type=GameIcon&id=%d&w=150&h=150"):format(game.GameId), ZIndex = 2, Theme = { BackgroundColor3 = "Element" }, Parent = banner })
	Corner(icon, UDim.new(0, 9))
	Stroke(icon, "Accent", 1.5, 0.1)
	local nameLabel = New("TextLabel", { BackgroundTransparency = 1, Text = "...", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 60, 1, -20),
		Size = UDim2.new(1, -68, 0, 18), ZIndex = 2, Parent = banner })
	local setName = info:Line(L("Name"), "...")
	local setCreator = info:Line(L("Creator"), "...", false)
	info:Line(L("PlaceId"), game.PlaceId)
	info:Line(L("GameId"), game.GameId)
	info:Line(L("Version"), game.PlaceVersion, false)
	task.spawn(function()
		local ok, data = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
		if ok and data then
			nameLabel.Text = data.Name or "?"
			setName(data.Name or "?")
			setCreator(data.Creator and data.Creator.Name or "?")
		end
	end)
	return info
end

function TabMethods:AddServerInfo()
	local info = InfoCard(self, L("Server"), "server")
	local jobId = game.JobId
	info:Line(L("JobId"), jobId ~= "" and jobId or "Studio")
	local setPlayers = info:Line(L("PlayersCount"), "0", false)
	local setPing = info:Line(L("Ping"), "...", false)
	local setFps = info:Line(L("FPS"), "...", false)
	local setUptime = info:Line(L("Uptime"), "...", false)
	local joinScript = ('game:GetService("TeleportService"):TeleportToPlaceInstance(%d, "%s", game:GetService("Players").LocalPlayer)'):format(game.PlaceId, jobId)
	local joinLink = ("https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s"):format(game.PlaceId, jobId)
	local row = info:Add(New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 32) }, {
		New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Bottom, SortOrder = Enum.SortOrder.LayoutOrder }),
	}))
	SmallButton(row, L("CopyJoin"), { Size = UDim2.new(1 / 3, -4, 0, 26), LayoutOrder = 1 }).Activated:Connect(function() Clipboard(joinScript) end)
	SmallButton(row, L("CopyLink"), { Size = UDim2.new(1 / 3, -4, 0, 26), LayoutOrder = 2 }, false).Activated:Connect(function() Clipboard(joinLink) end)
	SmallButton(row, L("Rejoin"), { Size = UDim2.new(1 / 3, -4, 0, 26), LayoutOrder = 3 }, false).Activated:Connect(function()
		pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, jobId, LocalPlayer) end)
	end)
	local acc, frames = 1, 0
	OnUpdate(function(dt)
		acc, frames = acc + dt, frames + 1
		if acc < 1 then return end
		setFps(math.floor(frames / acc + 0.5))
		acc, frames = 0, 0
		setPlayers(#Players:GetPlayers() .. " / " .. Players.MaxPlayers)
		local ok, ping = pcall(function() return LocalPlayer:GetNetworkPing() * 1000 end)
		setPing(ok and (math.floor(ping + 0.5) .. " ms") or "?")
		setUptime(FormatTime(workspace.DistributedGameTime))
	end)
	return info
end

-- ///// AVATAR STUDIO v2: سكن 3D يرقص + رقصاتك + ملابس + متجر + سكنات اللاعبين /////
local EMOTES = {
	R15 = { { "Dance 1", 507771019 }, { "Dance 2", 507776043 }, { "Dance 3", 507777268 }, { "Wave", 507770239 },
		{ "Cheer", 507770677 }, { "Laugh", 507770818 }, { "Point", 507770453 }, { "Idle", 507766388 } },
	R6 = { { "Dance 1", 182435998 }, { "Dance 2", 182436842 }, { "Dance 3", 182436935 }, { "Wave", 128777973 },
		{ "Cheer", 129423030 }, { "Laugh", 129423131 }, { "Point", 128853357 }, { "Idle", 180435571 } },
}
local CLASSIC = { [2] = "GraphicTShirt", [11] = "Shirt", [12] = "Pants", [17] = "Head", [18] = "Face", [27] = "Torso",
	[28] = "RightArm", [29] = "LeftArm", [30] = "LeftLeg", [31] = "RightLeg" }
local RIGID = { [8] = "HatAccessory", [41] = "HairAccessory", [42] = "FaceAccessory", [43] = "NeckAccessory", [44] = "ShouldersAccessory",
	[45] = "FrontAccessory", [46] = "BackAccessory", [47] = "WaistAccessory" }
local LAYERED = { [64] = "TShirt", [65] = "Shirt", [66] = "Pants", [67] = "Jacket", [68] = "Sweater", [69] = "Shorts",
	[70] = "LeftShoe", [71] = "RightShoe", [72] = "DressSkirt" }
local CATEGORIES = { { "All" }, { "Hats", "Hat" }, { "Hair", "HairAccessory" }, { "Face", "FaceAccessory" }, { "Back", "BackAccessory" },
	{ "Shirts", "Shirt" }, { "Pants", "Pants" }, { "Jackets", "JacketAccessory" }, { "Emotes", "EmoteAnimation" } }

-- يحول كود رقصة من المتجر (Emote) الى كود الحركة الفعلي. اذا الكود اصلا حركة يرجع كما هو.
local AnimCache = {}
local function ResolveAnimation(id)
	id = tonumber(id)
	if not id then return nil end
	if AnimCache[id] then return AnimCache[id] end
	local found
	local function scan(obj)
		if found or typeof(obj) ~= "Instance" then return end
		if obj:IsA("Animation") then found = obj.AnimationId return end
		for _, d in ipairs(obj:GetDescendants()) do
			if d:IsA("Animation") then found = d.AnimationId return end
		end
	end
	pcall(function()
		for _, o in ipairs(game:GetObjects("rbxassetid://" .. id)) do scan(o) end
	end)
	if not found then
		pcall(function() scan(game:GetService("InsertService"):LoadLocalAsset("rbxassetid://" .. id)) end)
	end
	found = (found and found ~= "") and found or ("rbxassetid://" .. id)
	AnimCache[id] = found
	return found
end
Nebula.ResolveAnimation = ResolveAnimation

function Nebula._OpenStudio(Window, Main)
	if W.Studio then W.Studio.Toggle() return end

	local panel = New("Frame", { Name = "AvatarStudio", Active = true, Position = UDim2.fromOffset(8, TOP_H), Size = UDim2.new(1, -16, 1, -TOP_H - 8),
		BackgroundTransparency = 0.02, BorderSizePixel = 0, ZIndex = 20, Visible = false, Theme = { BackgroundColor3 = "Panel" }, Parent = Main })
	Corner(panel, UDim.new(0, 12))
	Stroke(panel, "Accent", 1.2, 0.35)
	local pscale = New("UIScale", { Scale = 0.9, Parent = panel })

	-- ///// المسرح ثلاثي الابعاد /////
	local stage = New("Frame", { Name = "Stage", Position = UDim2.fromOffset(8, 8), Size = UDim2.new(0, 220, 1, -16), BackgroundTransparency = 0.25, BorderSizePixel = 0,
		ClipsDescendants = true, Theme = { BackgroundColor3 = "Background" }, Parent = panel })
	Corner(stage, UDim.new(0, 10))
	local stageStroke = New("UIStroke", { Thickness = 1.4, Color = Color3.new(1, 1, 1), Transparency = 0.15, Parent = stage })
	Outline(stageStroke)
	local shade = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = stage })
	Corner(shade, UDim.new(0, 10))
	New("UIGradient", { Rotation = 90, Theme = { Color = "Gradient" }, Transparency = NumberSequence.new(1, 0.72), Parent = shade })

	-- كرات تسبح خلف السكن
	local floaters = {}
	for i = 1, 5 do
		local size = 26 + i * 9
		local orb = New("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromOffset(size, size), ImageTransparency = 0.35 + i * 0.07, Parent = stage })
		BindAsset(orb, "Orb")
		floaters[i] = { orb, (i * 0.37) % 1, 0.12 + i * 0.15, 0.25 + i * 0.07, i * 1.7 }
	end

	local ringHolder = New("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.48), Size = UDim2.fromOffset(170, 170), Parent = stage })
	Glow(ringHolder, 1.45, 0.15)
	local viewport = New("ViewportFrame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 2, Ambient = Color3.fromRGB(175, 170, 190),
		LightColor = Color3.new(1, 1, 1), LightDirection = Vector3.new(-1, -1.4, -1), Parent = stage })
	local world = New("WorldModel", { Parent = viewport })
	local camera = New("Camera", { FieldOfView = 38, Parent = viewport })
	viewport.CurrentCamera = camera

	-- منصة تحت السكن
	local pedestal = New("Part", { Name = "Pedestal", Anchored = true, CanCollide = false, Shape = Enum.PartType.Cylinder, Size = Vector3.new(0.3, 6.4, 6.4),
		Material = Enum.Material.SmoothPlastic, TopSurface = Enum.SurfaceType.Smooth, BottomSurface = Enum.SurfaceType.Smooth,
		CFrame = CFrame.new(0, -3.15, 0) * CFrame.Angles(0, 0, math.rad(90)), Theme = { Color = "Accent" }, Parent = world })
	local pedestalRim = New("Part", { Name = "PedestalRim", Anchored = true, CanCollide = false, Shape = Enum.PartType.Cylinder, Size = Vector3.new(0.18, 7.4, 7.4),
		Material = Enum.Material.SmoothPlastic, Transparency = 0.45, CFrame = CFrame.new(0, -3.3, 0) * CFrame.Angles(0, 0, math.rad(90)),
		Theme = { Color = "Accent2" }, Parent = world })

	local status = Label({ Text = L("Loading"), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.new(0, 0, 0.5, -8),
		Size = UDim2.new(1, 0, 0, 16), ZIndex = 3, Theme = { TextColor3 = "DimText" }, Parent = stage })
	local nameTag = Label({ Text = LocalPlayer.DisplayName, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center,
		Position = UDim2.fromOffset(0, 8), Size = UDim2.new(1, 0, 0, 16), ZIndex = 3, Parent = stage })
	local animTag = Label({ Text = "", TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.fromOffset(0, 24),
		Size = UDim2.new(1, 0, 0, 13), ZIndex = 3, Theme = { TextColor3 = "Accent2" }, Parent = stage })
	local grab = New("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, -40), ZIndex = 4, Parent = stage })
	local tools = New("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -8), Size = UDim2.new(1, 0, 0, 28), ZIndex = 5, Parent = stage }, {
		New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local zoomOut = RoundButton(tools, "zoomout", 28, UDim2.new()) zoomOut.LayoutOrder = 1
	local spinBtn, spinImg = RoundButton(tools, "rotate", 28, UDim2.new()) spinBtn.LayoutOrder = 2
	local zoomIn = RoundButton(tools, "zoomin", 28, UDim2.new()) zoomIn.LayoutOrder = 3
	local faceBtn, faceImg = RoundButton(tools, "user", 28, UDim2.new()) faceBtn.LayoutOrder = 4
	local resetBtn = RoundButton(tools, "refresh", 28, UDim2.new()) resetBtn.LayoutOrder = 5

	local target = LocalPlayer
	local character = LocalPlayer.Character
	local charHum = character and character:FindFirstChildOfClass("Humanoid")
	local rigType = charHum and charHum.RigType or Enum.HumanoidRigType.R15
	local rig, animator, track, realTrack, baseDesc
	local currentAnim, currentName = nil, ""
	local yaw, pitch, dist, autoSpin, rotating, building = 0, 0.12, 9.5, true, false, false
	local faceMode, speed, paused, onMe = false, 1, false, false
	local worn = {}
	local buildToken = 0
	local rigChoice = Setting("Rig")
	if rigChoice ~= "R6" and rigChoice ~= "R15" then rigChoice = nil end
	local markEmote, markRig

	local function defaultEmotes() return EMOTES[rigType.Name] or EMOTES.R15 end

	local function stopReal()
		if realTrack then pcall(function() realTrack:Stop(0.25) end) realTrack = nil end
	end

	local function playReal(animId)
		stopReal()
		if not (onMe and animId) then return end
		local ch = LocalPlayer.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local an = hum and hum:FindFirstChildOfClass("Animator")
		if not an then return end
		local anim = New("Animation", { AnimationId = animId })
		local ok, t = pcall(function() return an:LoadAnimation(anim) end)
		if ok and t then
			t.Looped = true
			t.Priority = Enum.AnimationPriority.Action
			t:Play(0.25)
			pcall(function() t:AdjustSpeed(speed) end)
			realTrack = t
		end
	end

	local function applySpeed()
		local s = paused and 0 or speed
		if track then pcall(function() track:AdjustSpeed(s) end) end
		if realTrack then pcall(function() realTrack:AdjustSpeed(s) end) end
	end

	-- animId: نص كامل rbxassetid://...
	local function playAnim(animId, name)
		currentAnim, currentName = animId, name or currentName
		animTag.Text = animId and (name or currentName or "") or ""
		if markEmote then markEmote(animId and currentName or nil) end
		if track then pcall(function() track:Stop(0.2) end) track = nil end
		if not animId then stopReal() return end
		if animator then
			local anim = New("Animation", { AnimationId = animId })
			local ok, t = pcall(function() return animator:LoadAnimation(anim) end)
			if ok and t then
				t.Looped = true
				t.Priority = Enum.AnimationPriority.Action
				t:Play(0.2)
				track = t
			end
		end
		playReal(animId)
		applySpeed()
	end

	local function playId(id, name, resolve)
		id = tonumber(id)
		if not id then return end
		if resolve then
			animTag.Text = L("Loading")
			task.spawn(function() playAnim(ResolveAnimation(id), name or tostring(id)) end)
		else
			playAnim("rbxassetid://" .. id, name or tostring(id))
		end
	end

	local function placePedestal(model)
		local y = -3
		pcall(function()
			local root = model:FindFirstChild("HumanoidRootPart")
			local hum = model:FindFirstChildOfClass("Humanoid")
			if root and hum then
				if hum.RigType == Enum.HumanoidRigType.R6 then
					y = -(root.Size.Y / 2 + 2)
				else
					y = -(root.Size.Y / 2 + hum.HipHeight)
				end
			end
		end)
		pedestal.CFrame = CFrame.new(0, y - 0.15, 0) * CFrame.Angles(0, 0, math.rad(90))
		pedestalRim.CFrame = CFrame.new(0, y - 0.3, 0) * CFrame.Angles(0, 0, math.rad(90))
	end

	local function buildRig(desc)
		buildToken = buildToken + 1
		local token = buildToken
		building = true
		status.Visible = true
		status.Text = L("Loading")
		local model
		if desc then
			pcall(function() model = Players:CreateHumanoidModelFromDescription(desc, rigType) end)
		end
		if not model and character then
			pcall(function()
				character.Archivable = true
				model = character:Clone()
				character.Archivable = false
			end)
		end
		if token ~= buildToken then if model then model:Destroy() end return end
		building = false
		if not model then status.Text = L("Unsupported") return end
		if rig then rig:Destroy() end
		rig, animator, track = model, nil, nil
		for _, d in ipairs(model:GetDescendants()) do
			if d:IsA("LuaSourceContainer") or d:IsA("Sound") or d:IsA("ForceField") then d:Destroy()
			elseif d:IsA("BasePart") then d.Anchored = false d.CanCollide = false end
		end
		local root = model:FindFirstChild("HumanoidRootPart")
		if root then root.Anchored = true end
		model:PivotTo(CFrame.new(0, 0, 0))
		model.Parent = world
		placePedestal(model)
		local hum = model:FindFirstChildOfClass("Humanoid")
		if hum then
			pcall(function() hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end)
			animator = hum:FindFirstChildOfClass("Animator") or New("Animator", { Parent = hum })
		end
		status.Visible = false
		if currentAnim then
			playAnim(currentAnim, currentName)
		else
			local e = defaultEmotes()[1]
			playId(e[2], e[1])
		end
	end

	local function applyItem(desc, item)
		local id, t = item.Id, item.Type
		if CLASSIC[t] then
			desc[CLASSIC[t]] = id
		elseif RIGID[t] then
			local cur = desc[RIGID[t]]
			desc[RIGID[t]] = (cur == nil or cur == "") and tostring(id) or (cur .. "," .. id)
		elseif LAYERED[t] then
			local acc = desc:GetAccessories(true)
			acc[#acc + 1] = { AssetId = id, AccessoryType = Enum.AccessoryType[LAYERED[t]], IsLayered = true, Order = #acc + 1 }
			desc:SetAccessories(acc, true)
		end
	end

	local refreshWorn, rebuildEmotes
	local function applyAll()
		if not baseDesc then buildRig(nil) return end
		local desc = baseDesc:Clone()
		for _, item in ipairs(worn) do pcall(applyItem, desc, item) end
		buildRig(desc)
		if refreshWorn then refreshWorn() end
	end

	local function tryOn(id, name)
		id = tonumber(tostring(id):match("%d+"))
		if not id then Nebula:Notify({ Title = L("BadId"), Text = L("ItemId"), Icon = "shirt", Duration = 3 }) return end
		task.spawn(function()
			local ok, info = pcall(function() return MarketplaceService:GetProductInfo(id, Enum.InfoType.Asset) end)
			local t = ok and info and info.AssetTypeId
			if t == 61 or t == 24 then -- رقصة من المتجر
				playId(id, name or (info and info.Name), t == 61)
				return
			end
			if not baseDesc or not t or not (CLASSIC[t] or RIGID[t] or LAYERED[t]) then
				Nebula:Notify({ Title = L("Avatar"), Text = L("Unsupported"), Icon = "shirt", Duration = 4 })
				return
			end
			for i = #worn, 1, -1 do
				if worn[i].Id == id or ((CLASSIC[t] or LAYERED[t]) and worn[i].Type == t) then table.remove(worn, i) end
			end
			worn[#worn + 1] = { Id = id, Type = t, Name = name or info.Name or tostring(id) }
			applyAll()
		end)
	end

	-- تحميل سكن اي لاعب
	local function loadPlayer(plr)
		target = plr
		nameTag.Text = plr.DisplayName
		worn = {}
		status.Visible = true
		status.Text = L("Loading")
		task.spawn(function()
			character = plr.Character
			local hum = character and character:FindFirstChildOfClass("Humanoid")
			local newRig = hum and hum.RigType or rigType
			if rigChoice then newRig = Enum.HumanoidRigType[rigChoice] end
			if newRig ~= rigType then rigType = newRig currentAnim = nil end
			local desc
			pcall(function() desc = hum and hum:GetAppliedDescription() end)
			if not desc then pcall(function() desc = Players:GetHumanoidDescriptionFromUserId(plr.UserId) end) end
			if target ~= plr then return end
			baseDesc = desc
			applyAll()
			if rebuildEmotes then rebuildEmotes() end
			if markRig then markRig() end
		end)
	end

	-- اختيار نوع السكن R6 / R15
	local rigRow = New("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 42),
		Size = UDim2.fromOffset(96, 22), ZIndex = 5, Parent = stage }, {
		New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local rigButtons = {}
	markRig = function()
		for n, b in pairs(rigButtons) do SetSelected(b, rigType.Name == n) end
	end
	local function setRig(name)
		if name ~= "R6" and name ~= "R15" then return end
		if not baseDesc then
			Nebula:Notify({ Title = L("Avatar"), Text = L("Unsupported"), Icon = "shirt", Duration = 3 })
			return
		end
		local newRig = Enum.HumanoidRigType[name]
		rigChoice = name
		SetSetting("Rig", name)
		if newRig ~= rigType then
			-- نفس الرقصة تكمل على النوع الجديد اذا كانت من الرقصات الاساسية
			local keep
			for i, e in ipairs(defaultEmotes()) do if e[1] == currentName then keep = i end end
			rigType = newRig
			local e = keep and defaultEmotes()[keep]
			if e and currentAnim then
				currentAnim, currentName = "rbxassetid://" .. e[2], e[1]
			else
				currentAnim = nil
			end
			applyAll()
			if rebuildEmotes then rebuildEmotes() end
		end
		markRig()
	end
	for i, n in ipairs({ "R6", "R15" }) do
		local b = SmallButton(rigRow, n, { Size = UDim2.fromOffset(46, 22), TextSize = 10, LayoutOrder = i }, false)
		rigButtons[n] = b
		b.Activated:Connect(function() setRig(n) end)
	end
	markRig()

	-- تدوير بالسحب (يمين/يسار + فوق/تحت) + عجلة الماوس للتقريب
	grab.InputBegan:Connect(function(input)
		if not IsPress(input) or rotating then return end
		if input.UserInputType == Enum.UserInputType.Touch and TouchCount() > 1 then return end
		rotating = true
		local lastX, lastY = input.Position.X, input.Position.Y
		local moveConn, endConn
		moveConn = UserInputService.InputChanged:Connect(function(i)
			if i == input or i.UserInputType == Enum.UserInputType.MouseMovement then
				yaw = yaw - (i.Position.X - lastX) * 0.012
				pitch = math.clamp(pitch + (i.Position.Y - lastY) * 0.008, -0.35, 1.1)
				lastX, lastY = i.Position.X, i.Position.Y
			end
		end)
		endConn = UserInputService.InputEnded:Connect(function(i)
			if i == input or i.UserInputType == Enum.UserInputType.MouseButton1 then
				rotating = false
				moveConn:Disconnect() endConn:Disconnect()
			end
		end)
	end)
	grab.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			dist = math.clamp(dist - input.Position.Z * 1.1, 3, 18)
		end
	end)
	zoomIn.Activated:Connect(function() dist = math.max(3, dist - 1.2) end)
	zoomOut.Activated:Connect(function() dist = math.min(18, dist + 1.2) end)
	spinBtn.Activated:Connect(function()
		autoSpin = not autoSpin
		Tween(spinImg, 0.2, { ImageColor3 = autoSpin and Theme().Accent2 or Theme().Text })
	end)
	faceBtn.Activated:Connect(function()
		faceMode = not faceMode
		dist = faceMode and 4.2 or 9.5
		if faceMode then pitch = 0.05 end
		Tween(faceImg, 0.2, { ImageColor3 = faceMode and Theme().Accent2 or Theme().Text })
	end)
	resetBtn.Activated:Connect(function()
		worn = {}
		yaw, pitch, dist, faceMode = 0, 0.12, 9.5, false
		Tween(faceImg, 0.2, { ImageColor3 = Theme().Text })
		applyAll()
	end)

	local camDist, camPitch, camFocus, clock = dist, pitch, -0.3, 0
	OnUpdate(function(dt)
		if not panel.Visible then return end
		clock = clock + dt
		if autoSpin and not rotating then yaw = yaw + dt * 0.7 end
		local k = math.min(1, dt * 10)
		camDist = camDist + (dist - camDist) * k
		camPitch = camPitch + (pitch - camPitch) * k
		camFocus = camFocus + ((faceMode and 1.55 or -0.3) - camFocus) * k
		local focus = Vector3.new(0, camFocus, 0)
		local offset = (CFrame.Angles(0, yaw, 0) * CFrame.Angles(-camPitch, 0, 0)) * Vector3.new(0, 0, camDist)
		camera.CFrame = CFrame.lookAt(focus + offset, focus)
		for _, f in ipairs(floaters) do
			local t = (f[2] + clock * 0.035 * (1 + f[4])) % 1
			f[1].Position = UDim2.new(f[3] % 1 + math.sin(clock * f[4] + f[5]) * 0.06, -20, 1.15 - t * 1.4, 0)
		end
	end)

	-- ///// الجهة اليمنى /////
	local right = New("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(236, 8), Size = UDim2.new(1, -244, 1, -16), Parent = panel })
	local titleLabel = New("TextLabel", { BackgroundTransparency = 1, Text = L("Avatar"), Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -34, 0, 26), Parent = right })
	TextGradient(titleLabel)
	local closeBtn = RoundButton(right, "x", 24, UDim2.new(1, -24, 0, 1))
	local seg = New("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 32), Size = UDim2.new(1, 0, 0, 26), Parent = right }, {
		New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local views, segButtons = {}, {}
	local function selectView(name)
		for n, v in pairs(views) do
			v.Visible = n == name
			SetSelected(segButtons[n], n == name)
		end
	end
	local function view(name, text, order)
		local b = SmallButton(seg, text, { Size = UDim2.new(1 / 4, -4, 1, 0), LayoutOrder = order, TextSize = 10 }, false)
		local v = New("Frame", { Name = name, BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 66), Size = UDim2.new(1, 0, 1, -66), Visible = false, Parent = right })
		views[name], segButtons[name] = v, b
		b.Activated:Connect(function() selectView(name) end)
		return v
	end
	local function scroller(parent, pos, size, layout)
		return New("ScrollingFrame", { BackgroundTransparency = 1, BorderSizePixel = 0, Position = pos, Size = size, CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2, ScrollingDirection = Enum.ScrollingDirection.Y,
			Theme = { ScrollBarImageColor3 = "Accent" }, Parent = parent }, { layout })
	end

	-- ///// الرقصات /////
	local emoteView = view("Emotes", L("Emotes"), 1)
	local ctl = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), Parent = emoteView })
	local slower = RoundButton(ctl, "minus", 24, UDim2.fromOffset(0, 1))
	local speedLabel = Label({ Text = "1.00x", Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center,
		Position = UDim2.fromOffset(26, 0), Size = UDim2.fromOffset(44, 26), Theme = { TextColor3 = "Accent2" }, Parent = ctl })
	local faster = RoundButton(ctl, "plus", 24, UDim2.fromOffset(72, 1))
	local pauseBtn, pauseImg = RoundButton(ctl, "pause", 24, UDim2.fromOffset(102, 1))
	local stopBtn = SmallButton(ctl, L("Stop"), { Position = UDim2.fromOffset(132, 0), Size = UDim2.fromOffset(52, 26) }, false)
	local meBtn = SmallButton(ctl, L("OnMe"), { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(1, -192, 0, 26), TextSize = 10 }, false)

	local function setSpeed(v)
		speed = math.clamp(math.floor(v * 4 + 0.5) / 4, 0.25, 3)
		speedLabel.Text = ("%.2fx"):format(speed)
		applySpeed()
	end
	slower.Activated:Connect(function() setSpeed(speed - 0.25) end)
	faster.Activated:Connect(function() setSpeed(speed + 0.25) end)
	pauseBtn.Activated:Connect(function()
		paused = not paused
		pauseImg.Image = Nebula:GetIcon(paused and "play" or "pause")
		applySpeed()
	end)
	stopBtn.Activated:Connect(function() playAnim(nil) end)
	meBtn.Activated:Connect(function()
		onMe = not onMe
		SetSelected(meBtn, onMe)
		if onMe then playReal(currentAnim) applySpeed() else stopReal() end
	end)

	local emoteGrid = scroller(emoteView, UDim2.fromOffset(0, 32), UDim2.new(1, 0, 1, -66),
		New("UIGridLayout", { CellSize = UDim2.new(0.5, -4, 0, 30), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder }))
	local emoteBtns = {}
	markEmote = function(name)
		for n, b in pairs(emoteBtns) do SetSelected(b, n == name) end
	end
	function rebuildEmotes()
		for _, c in ipairs(emoteGrid:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
		table.clear(emoteBtns)
		for i, e in ipairs(defaultEmotes()) do
			local b = SmallButton(emoteGrid, e[1], { LayoutOrder = i }, false)
			emoteBtns[e[1]] = b
			b.Activated:Connect(function() playId(e[2], e[1]) end)
		end
		-- رقصات اللاعب الي بحسابه
		local owned
		pcall(function() owned = baseDesc and baseDesc:GetEmotes() end)
		if type(owned) == "table" then
			local names = {}
			for n in pairs(owned) do names[#names + 1] = n end
			table.sort(names)
			for i, n in ipairs(names) do
				local ids = owned[n]
				local id = type(ids) == "table" and ids[1] or ids
				if tonumber(id) then
					local b = SmallButton(emoteGrid, n, { LayoutOrder = 100 + i, TextTruncate = Enum.TextTruncate.AtEnd }, false)
					if not emoteBtns[n] then emoteBtns[n] = b end
					b.Activated:Connect(function() playId(id, n, true) end)
				end
			end
		end
		markEmote(currentAnim and currentName or nil)
	end
	rebuildEmotes()
	local animBox = InputBox(emoteView, L("AnimId"), { AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, -86, 0, 26) })
	SmallButton(emoteView, L("PlayAnim"), { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 1, 0) }).Activated:Connect(function()
		local id = tonumber(animBox.Text:match("%d+"))
		if id then playId(id, nil, true) else Nebula:Notify({ Title = L("BadId"), Text = L("AnimId"), Icon = "info", Duration = 3 }) end
	end)

	-- ///// الملابس /////
	local wardrobe = view("Wardrobe", L("Wardrobe"), 2)
	local itemBox = InputBox(wardrobe, L("ItemId"), { Size = UDim2.new(1, -150, 0, 26) })
	SmallButton(wardrobe, L("TryOn"), { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -70, 0, 0), Size = UDim2.fromOffset(74, 26) }).Activated:Connect(function()
		tryOn(itemBox.Text)
		itemBox.Text = ""
	end)
	SmallButton(wardrobe, L("Reset"), { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(64, 26) }, false).Activated:Connect(function()
		worn = {}
		applyAll()
	end)
	Label({ Text = L("Wearing"), Font = Enum.Font.GothamBold, TextSize = 11, Position = UDim2.fromOffset(2, 34), Size = UDim2.new(1, -90, 0, 14), Theme = { TextColor3 = "DimText" }, Parent = wardrobe })
	SmallButton(wardrobe, L("CopyIds"), { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 30), Size = UDim2.fromOffset(84, 20), TextSize = 10 }, false).Activated:Connect(function()
		local ids = {}
		for _, item in ipairs(worn) do ids[#ids + 1] = tostring(item.Id) end
		if #ids > 0 then Clipboard(table.concat(ids, ",")) end
	end)
	local wornList = scroller(wardrobe, UDim2.fromOffset(0, 54), UDim2.new(1, 0, 1, -54), New("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }))
	function refreshWorn()
		for _, c in ipairs(wornList:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
		for i, item in ipairs(worn) do
			local r = New("Frame", { Size = UDim2.new(1, -4, 0, 38), BackgroundTransparency = 0.3, BorderSizePixel = 0, LayoutOrder = i,
				Theme = { BackgroundColor3 = "Element" }, Parent = wornList })
			Corner(r, UDim.new(0, 8))
			local thumb = New("ImageLabel", { Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(4, 4), BorderSizePixel = 0,
				Image = ("rbxthumb://type=Asset&id=%d&w=150&h=150"):format(item.Id), Theme = { BackgroundColor3 = "Background" }, Parent = r })
			Corner(thumb, UDim.new(0, 6))
			Label({ Text = item.Name, TextSize = 11, Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1, -124, 1, 0), Parent = r })
			SmallButton(r, L("Buy"), { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -32, 0.5, 0), Size = UDim2.fromOffset(46, 24) }).Activated:Connect(function()
				pcall(function() MarketplaceService:PromptPurchase(LocalPlayer, item.Id) end)
			end)
			RoundButton(r, "trash", 22, UDim2.new(1, -27, 0.5, -11)).Activated:Connect(function()
				table.remove(worn, table.find(worn, item) or 0)
				applyAll()
			end)
		end
	end

	-- ///// المتجر /////
	local market = view("Market", L("Market"), 3)
	local searchBox = InputBox(market, L("Search"), { Size = UDim2.new(1, -34, 0, 26) })
	local searchBtn = RoundButton(market, "search", 26, UDim2.new(1, -26, 0, 0))
	local catBar = New("ScrollingFrame", { BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 32), Size = UDim2.new(1, 0, 0, 26),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X, ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X, Parent = market }, {
		New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local results = scroller(market, UDim2.fromOffset(0, 64), UDim2.new(1, 0, 1, -64),
		New("UIGridLayout", { CellSize = UDim2.fromOffset(74, 92), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder }))
	local marketStatus = Label({ Text = "", TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.new(1, 0, 0, 16), Theme = { TextColor3 = "DimText" }, Parent = market })
	local category, pages, catButtons, searching, cellCount = nil, nil, {}, false, 0

	local function addCells(items)
		for _, item in ipairs(items) do
			if item.ItemType == nil or tostring(item.ItemType) == "Asset" then
				cellCount = cellCount + 1
				local cell = New("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 0.3, LayoutOrder = cellCount,
					Theme = { BackgroundColor3 = "Element" }, Parent = results })
				Corner(cell, UDim.new(0, 8))
				Stroke(cell, "Stroke", 1, 0.5)
				New("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromOffset(60, 60), Position = UDim2.new(0.5, -30, 0, 3),
					Image = ("rbxthumb://type=Asset&id=%d&w=150&h=150"):format(item.Id), Parent = cell })
				Label({ Text = item.Name or "?", TextSize = 9, TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.fromOffset(3, 63), Size = UDim2.new(1, -6, 0, 12), Parent = cell })
				Label({ Text = item.Price and ("R$ " .. item.Price) or "-", TextSize = 9, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Center,
					Position = UDim2.fromOffset(3, 76), Size = UDim2.new(1, -6, 0, 12), Theme = { TextColor3 = "Accent2" }, Parent = cell })
				cell.Activated:Connect(function() tryOn(item.Id, item.Name) end)
			end
		end
		if pages and not pages.IsFinished then
			local more = SmallButton(results, L("More"), { LayoutOrder = 100000 }, false)
			more.Name = "More"
			more.Activated:Connect(function()
				if searching then return end
				searching = true
				more:Destroy()
				local ok = pcall(function() pages:AdvanceToNextPageAsync() end)
				searching = false
				if ok then addCells(pages:GetCurrentPage()) end
			end)
		end
	end

	local function search()
		if searching then return end
		searching = true
		for _, c in ipairs(results:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
		cellCount = 0
		marketStatus.Text = L("Loading")
		task.spawn(function()
			local ok, res = pcall(function()
				local params = CatalogSearchParams.new()
				params.SearchKeyword = searchBox.Text
				if category then params.AssetTypes = { Enum.AvatarAssetType[category] } end
				return game:GetService("AvatarEditorService"):SearchCatalog(params)
			end)
			searching = false
			if not ok or not res then marketStatus.Text = L("Unsupported") return end
			pages = res
			local okPage, items = pcall(function() return pages:GetCurrentPage() end)
			if not okPage or #items == 0 then marketStatus.Text = L("NoResults") return end
			marketStatus.Text = ""
			addCells(items)
		end)
	end
	for i, cat in ipairs(CATEGORIES) do
		local b = SmallButton(catBar, cat[1], { Size = UDim2.fromOffset(58, 24), LayoutOrder = i }, false)
		catButtons[i] = b
		b.Activated:Connect(function()
			category = cat[2]
			for j, cb in ipairs(catButtons) do SetSelected(cb, j == i) end
			search()
		end)
	end
	searchBtn.Activated:Connect(search)
	searchBox.FocusLost:Connect(function(enter) if enter then search() end end)

	-- ///// سكنات اللاعبين /////
	local playersView = view("Players", L("Players"), 4)
	local playerList = scroller(playersView, UDim2.new(), UDim2.fromScale(1, 1), New("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }))
	local playerRows = {}
	local function refreshPlayers()
		for _, c in ipairs(playerList:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
		table.clear(playerRows)
		local list = Players:GetPlayers()
		table.sort(list, function(a, b)
			if a == LocalPlayer then return true elseif b == LocalPlayer then return false end
			return a.DisplayName:lower() < b.DisplayName:lower()
		end)
		for i, plr in ipairs(list) do
			local r = New("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.new(1, -4, 0, 40), BackgroundTransparency = 0.3, BorderSizePixel = 0,
				LayoutOrder = i, Theme = { BackgroundColor3 = "Element" }, Parent = playerList })
			Corner(r, UDim.new(0, 9))
			local st = Stroke(r, "Accent2", 1.4, plr == target and 0 or 1)
			local head = New("ImageLabel", { Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(5, 5), BorderSizePixel = 0,
				Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(plr.UserId), Theme = { BackgroundColor3 = "Background" }, Parent = r })
			Round(head)
			Label({ Text = plr.DisplayName .. (plr == LocalPlayer and ("  (" .. L("Me") .. ")") or ""), Font = Enum.Font.GothamBold, TextSize = 11,
				Position = UDim2.fromOffset(42, 5), Size = UDim2.new(1, -76, 0, 15), Parent = r })
			Label({ Text = "@" .. plr.Name, TextSize = 9, Position = UDim2.fromOffset(42, 21), Size = UDim2.new(1, -76, 0, 13), Theme = { TextColor3 = "DimText" }, Parent = r })
			local copy = RoundButton(r, "copy", 24, UDim2.new(1, -30, 0.5, -12))
			copy.ZIndex = 3
			copy.Activated:Connect(function() Clipboard(plr.UserId) end)
			playerRows[plr] = st
			r.Activated:Connect(function()
				for p, s in pairs(playerRows) do Tween(s, 0.2, { Transparency = p == plr and 0 or 1 }) end
				loadPlayer(plr)
			end)
		end
	end
	Track(Players.PlayerAdded:Connect(function() task.wait(0.5) if not W.Destroyed then refreshPlayers() end end))
	Track(Players.PlayerRemoving:Connect(function(plr)
		task.wait(0.2)
		if W.Destroyed then return end
		if target == plr then loadPlayer(LocalPlayer) end
		refreshPlayers()
	end))
	segButtons.Players.Activated:Connect(refreshPlayers)

	-- ///// فتح / اغلاق /////
	local visible, loaded, searched = false, false, false
	local Studio = {}
	function Studio.Toggle()
		visible = not visible
		if visible then
			panel.Visible = true
			Tween(pscale, 0.35, { Scale = 1 }, Enum.EasingStyle.Back)
			if not loaded then
				loaded = true
				loadPlayer(LocalPlayer)
			end
		else
			Tween(pscale, 0.2, { Scale = 0.9 })
			task.delay(0.18, function() if not visible then panel.Visible = false end end)
		end
	end
	function Studio.PlayAnimation(id, name) playId(id, name, true) end
	function Studio.Stop() playAnim(nil) end
	function Studio.SetSpeed(v) setSpeed(tonumber(v) or 1) end
	function Studio.ViewPlayer(plr) if typeof(plr) == "Instance" then loadPlayer(plr) end end
	function Studio.GetWorn() return worn end
	Studio.TryOn = tryOn
	Studio.SetRig = setRig
	function Studio.GetRig() return rigType.Name end
	closeBtn.Activated:Connect(Studio.Toggle)
	segButtons.Market.Activated:Connect(function() if not searched then searched = true search() end end)
	selectView("Emotes")
	W.Studio = Studio
	Window.Studio = Studio
	Studio.Toggle()
end

-- ///// عناصر اضافية (v2) /////

-- خط فاصل
function TabMethods:AddDivider()
	self.Count = self.Count + 1
	local frame = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 8), LayoutOrder = self.Count, Parent = self.Page })
	local line = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -20, 0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = frame })
	New("UIGradient", { Theme = { Color = "Gradient" }, Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 1) }), Parent = line })
	local obj = {}
	function obj:Visible(s) frame.Visible = s ~= false end
	function obj:Destroy() frame:Destroy() end
	return obj
end

-- شريط تقدم
function TabMethods:AddProgressBar(cfg)
	local c, name = Args(cfg)
	local max = tonumber(c.Max) or 100
	local value = math.clamp(tonumber(c.Value or c.Default) or 0, 0, max)
	local suffix = c.Suffix or "%"
	local card = Card(self, { Size = UDim2.new(1, 0, 0, 50) })
	local title = Label({ Text = name, Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.fromOffset(12, 9), Size = UDim2.new(1, -90, 0, 14), Parent = card })
	local num = Label({ Text = "", Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -12, 0, 9), Size = UDim2.fromOffset(70, 14), Theme = { TextColor3 = "Accent2" }, Parent = card })
	local trackBar = New("Frame", { Position = UDim2.new(0, 12, 0, 31), Size = UDim2.new(1, -24, 0, 9), BorderSizePixel = 0, Theme = { BackgroundColor3 = "Background" }, Parent = card })
	Round(trackBar)
	local fill = New("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = trackBar })
	Round(fill) Gradient(fill)
	local obj = { Frame = card }
	function obj:Set(v, newMax)
		if newMax then max = math.max(1, tonumber(newMax) or max) end
		value = math.clamp(tonumber(v) or value, 0, max)
		local pct = value / max
		num.Text = suffix == "%" and (math.floor(pct * 100 + 0.5) .. "%") or (tostring(value) .. " / " .. tostring(max) .. suffix)
		Tween(fill, 0.35, { Size = UDim2.fromScale(pct, 1) })
	end
	function obj:Get() return value end
	function obj:SetTitle(t) title.Text = tostring(t) end
	function obj:Visible(s) card.Visible = s ~= false end
	function obj:Destroy() card:Destroy() end
	obj:Set(value)
	return obj
end

-- صورة داخل التاب
function TabMethods:AddImage(cfg)
	cfg = type(cfg) == "table" and cfg or { cfg }
	local height = tonumber(cfg.Height) or 120
	local card = Card(self, { Size = UDim2.new(1, 0, 0, height) })
	local img = New("ImageLabel", { BackgroundTransparency = 1, Position = UDim2.fromOffset(4, 4), Size = UDim2.new(1, -8, 1, -8),
		Image = AssetId(cfg[1] or cfg.Image) or "", ScaleType = cfg.Fit and Enum.ScaleType.Fit or Enum.ScaleType.Crop, Parent = card })
	Corner(img, UDim.new(0, 8))
	local obj = { Frame = card, Image = img }
	function obj:Set(id) img.Image = AssetId(id) or "" end
	function obj:Visible(s) card.Visible = s ~= false end
	function obj:Destroy() card:Destroy() end
	return obj
end

-- اختيار واحد من عدة ازرار متجاورة
function TabMethods:AddSegmented(cfg)
	local c, name = Args(cfg)
	local options = c.Options or c[2] or {}
	local flag, callback = c.Flag, c.Callback or c[4]
	local value = SavedFlag(flag, c.Default or c[3] or options[1])
	if not table.find(options, value) then value = options[1] end
	local row
	row = ChipRow(self, name, options, function() return value end, function(n)
		value = n
		SetFlag(flag, value)
		Fire(callback, value)
	end)
	if flag then Nebula.Flags[flag] = value end
	local obj = { Frame = row.Frame }
	function obj:Get() return value end
	function obj:Set(v) if table.find(options, v) then value = v SetFlag(flag, v) row.Refresh() Fire(callback, v) end end
	function obj:Callback(fn) callback = fn end
	function obj:Visible(s) row.Frame.Visible = s ~= false end
	function obj:Destroy() row.Frame:Destroy() end
	if c.Default ~= nil or flag then Fire(callback, value) end
	return obj
end

-- مربع كود مع زر نسخ
function TabMethods:AddCode(cfg)
	cfg = type(cfg) == "table" and cfg or { cfg }
	local title = cfg.Title or cfg.Name or (cfg[2] and cfg[1]) or "Code"
	local code = tostring(cfg.Code or cfg[2] or cfg[1] or "")
	local card = Card(self, { AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0) })
	New("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 10), Parent = card })
	New("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = card })
	local head = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22), LayoutOrder = 1, Parent = card })
	Label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 12, Size = UDim2.new(1, -30, 1, 0), Parent = head })
	local copy = RoundButton(head, "copy", 22, UDim2.new(1, -22, 0, 0))
	local box = New("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 0.15, BorderSizePixel = 0, LayoutOrder = 2,
		Theme = { BackgroundColor3 = "Background" }, Parent = card })
	Corner(box, UDim.new(0, 8))
	New("UIPadding", { PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 7), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = box })
	local text = Label({ Text = code, Font = Enum.Font.Code, TextSize = 11, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top, Theme = { TextColor3 = "Accent2" }, Parent = box })
	copy.Activated:Connect(function() Clipboard(code) end)
	local obj = { Frame = card }
	function obj:Set(v) code = tostring(v) text.Text = code end
	function obj:Get() return code end
	function obj:Visible(s) card.Visible = s ~= false end
	function obj:Destroy() card:Destroy() end
	return obj
end

-- شبكة ارقام / احصائيات
function TabMethods:AddStats(cfg)
	cfg = type(cfg) == "table" and cfg or {}
	local items = cfg.Items or cfg
	local perRow = math.clamp(tonumber(cfg.Columns) or math.min(#items, 3), 1, 4)
	local rows = math.max(1, math.ceil(#items / perRow))
	local card = Card(self, { Size = UDim2.new(1, 0, 0, rows * 50 + 12), BackgroundTransparency = 1 })
	for _, ch in ipairs(card:GetChildren()) do if ch:IsA("UIStroke") then ch:Destroy() end end
	New("UIGridLayout", { CellSize = UDim2.new(1 / perRow, -6, 0, 46), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Center, Parent = card })
	local values = {}
	for i, item in ipairs(items) do
		local label, value = item[1] or item.Name, item[2] or item.Value
		local cell = New("Frame", { BackgroundTransparency = 0.3, BorderSizePixel = 0, LayoutOrder = i, Theme = { BackgroundColor3 = "Element" }, Parent = card })
		Corner(cell, UDim.new(0, 10))
		Stroke(cell, "Stroke", 1, 0.5)
		local v = New("TextLabel", { BackgroundTransparency = 1, Text = tostring(value == nil and "-" or value), Font = Enum.Font.GothamBold, TextSize = 16,
			TextColor3 = Color3.new(1, 1, 1), Position = UDim2.fromOffset(4, 6), Size = UDim2.new(1, -8, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd, Parent = cell })
		TextGradient(v)
		Label({ Text = tostring(label), TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.fromOffset(4, 26), Size = UDim2.new(1, -8, 0, 13),
			Theme = { TextColor3 = "DimText" }, Parent = cell })
		values[tostring(label)] = v
	end
	local obj = { Frame = card }
	function obj:Set(label, value) local v = values[tostring(label)] if v then v.Text = tostring(value) end end
	function obj:Visible(s) card.Visible = s ~= false end
	function obj:Destroy() card:Destroy() end
	return obj
end

-- رقم مع زر ناقص وزائد
function TabMethods:AddStepper(cfg)
	local c, name, desc = Args(cfg)
	local min, max, step = tonumber(c.Min) or 0, tonumber(c.Max) or 10, tonumber(c.Step or c.Increase) or 1
	local flag, callback = c.Flag, c.Callback
	local value = math.clamp(tonumber(SavedFlag(flag, c.Default or min)) or min, min, max)
	local obj = Row(self, name, desc, 96)
	local minus = RoundButton(obj.Right, "minus", 24, UDim2.fromOffset(0, 1)) minus.ZIndex = 6
	local num = Label({ Text = tostring(value), Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center,
		Position = UDim2.fromOffset(26, 0), Size = UDim2.fromOffset(44, 26), Theme = { TextColor3 = "Accent2" }, Parent = obj.Right })
	local plus = RoundButton(obj.Right, "plus", 24, UDim2.fromOffset(72, 1)) plus.ZIndex = 6
	local function set(v, silent)
		value = math.clamp(tonumber(v) or value, min, max)
		num.Text = tostring(value)
		SetFlag(flag, value)
		if not silent then Fire(callback, value) end
	end
	minus.Activated:Connect(function() set(value - step) end)
	plus.Activated:Connect(function() set(value + step) end)
	function obj:Set(v) set(v) end
	function obj:Get() return value end
	function obj:Callback(fn) callback = fn end
	if flag then Nebula.Flags[flag] = value end
	return obj
end

-- اختيار لاعب بصورته
function TabMethods:AddPlayerPicker(cfg)
	local c, name = Args(cfg)
	local callback = c.Callback or c[2]
	local includeSelf = c.IncludeSelf == true
	local card = Card(self, { Size = UDim2.new(1, 0, 0, 96) })
	Label({ Text = name ~= "" and name or L("Players"), Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.fromOffset(12, 9), Size = UDim2.new(0.5, 0, 0, 14), Parent = card })
	local picked = Label({ Text = "-", TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 9),
		Size = UDim2.new(0.5, -24, 0, 14), Theme = { TextColor3 = "Accent2" }, Parent = card })
	local list = New("ScrollingFrame", { BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(10, 30), Size = UDim2.new(1, -20, 0, 60),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X, ScrollBarThickness = 2, ScrollingDirection = Enum.ScrollingDirection.X,
		Theme = { ScrollBarImageColor3 = "Accent" }, Parent = card }, {
		New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local selected, strokes = nil, {}
	local function refresh()
		for _, ch in ipairs(list:GetChildren()) do if ch:IsA("TextButton") then ch:Destroy() end end
		table.clear(strokes)
		if selected and selected.Parent == nil then selected = nil picked.Text = "-" end
		for i, plr in ipairs(Players:GetPlayers()) do
			if includeSelf or plr ~= LocalPlayer then
				local b = New("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.fromOffset(54, 54), BackgroundTransparency = 1, LayoutOrder = i, Parent = list })
				local head = New("ImageLabel", { Size = UDim2.fromOffset(36, 36), Position = UDim2.new(0.5, -18, 0, 2), BorderSizePixel = 0,
					Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(plr.UserId), Theme = { BackgroundColor3 = "Background" }, Parent = b })
				Round(head)
				strokes[plr] = Stroke(head, "Accent2", 2, plr == selected and 0 or 0.8)
				Label({ Text = plr.DisplayName, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.fromOffset(0, 40), Size = UDim2.new(1, 0, 0, 12), Parent = b })
				b.Activated:Connect(function()
					selected = plr
					picked.Text = plr.DisplayName
					for p, st in pairs(strokes) do Tween(st, 0.2, { Transparency = p == plr and 0 or 0.8 }) end
					Fire(callback, plr)
				end)
			end
		end
	end
	Track(Players.PlayerAdded:Connect(function() task.wait(0.3) if card.Parent then refresh() end end))
	Track(Players.PlayerRemoving:Connect(function() task.wait(0.1) if card.Parent then refresh() end end))
	refresh()
	local obj = { Frame = card }
	function obj:Get() return selected end
	function obj:Refresh() refresh() end
	function obj:Callback(fn) callback = fn end
	function obj:Visible(s) card.Visible = s ~= false end
	function obj:Destroy() card:Destroy() end
	return obj
end

-- كرت دعوة ديسكورد
function TabMethods:AddDiscord(cfg)
	cfg = type(cfg) == "table" and cfg or { Invite = cfg }
	local invite = tostring(cfg.Invite or cfg[2] or ""):gsub("^https?://", ""):gsub("^discord%.gg/", ""):gsub("^discord%.com/invite/", "")
	local link = "https://discord.gg/" .. invite
	local obj = Row(self, cfg.Title or cfg.Name or cfg[1] or "Discord", cfg.Desc or cfg.Description or link, 26)
	local badge = New("Frame", { Size = UDim2.fromOffset(26, 26), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = obj.Right })
	Round(badge) Gradient(badge, 45)
	IconImage("copy", 12, nil, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ImageColor3 = Color3.new(1, 1, 1), Theme = {}, Parent = badge })
	Clickable(obj).Activated:Connect(function() Clipboard(link) end)
	return obj
end

-- نص يتحدث لحاله (مثلا: عداد، وقت، فلوس)
function TabMethods:AddLiveLabel(cfg)
	local c, name = Args(cfg)
	local update = c.Update or c[2]
	local interval = tonumber(c.Interval) or 1
	local obj = Row(self, name, "")
	local alive, elapsed = true, interval
	OnUpdate(function(dt)
		if not alive or type(update) ~= "function" or not obj.Frame.Parent then return end
		elapsed = elapsed + dt
		if elapsed < interval then return end
		elapsed = 0
		local ok, text = pcall(update)
		if ok and text ~= nil then obj:SetDesc(tostring(text)) end
	end)
	local destroy = obj.Destroy
	function obj:Destroy() alive = false destroy(obj) end
	function obj:Stop() alive = false end
	return obj
end

-- ///// اضافات النافذة (v2): علامة مائية + تاب اعدادات جاهز /////
local BaseMakeWindow = Nebula.MakeWindow
function Nebula:MakeWindow(cfg)
	local Window = BaseMakeWindow(self, cfg)
	local Gui, Main = W.Gui, W.Main
	local title = (cfg and (cfg[1] or cfg.Title or cfg.Name)) or "Nebula Hub"

	-- شريط صغير يعرض الاسم + FPS + البنق + الوقت، يتحرك بإصبع واحد
	function Window:AddWatermark(wcfg)
		wcfg = wcfg or {}
		if W.Watermark then W.Watermark:Destroy() end
		local mark = New("TextButton", { Name = "Watermark", Text = "", AutoButtonColor = false, Position = wcfg.Position or UDim2.fromOffset(80, 12),
			Size = UDim2.fromOffset(250, 30), BackgroundTransparency = 0.1, ZIndex = 55, Theme = { BackgroundColor3 = "Panel" }, Parent = Gui })
		Round(mark)
		local st = New("UIStroke", { Thickness = 1.4, Color = Color3.new(1, 1, 1), ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = mark })
		Outline(st)
		local lg = Logo(mark, 22, 90)
		lg.Position = UDim2.fromOffset(5, 4)
		local text = Label({ Text = wcfg.Text or title, Font = Enum.Font.GothamBold, TextSize = 11, Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -42, 1, 0), Parent = mark })
		local frames, elapsed, alive = 0, 0, true
		OnUpdate(function(dt)
			if not alive or not mark.Parent then return end
			frames, elapsed = frames + 1, elapsed + dt
			if elapsed < 0.5 then return end
			local fps = math.floor(frames / elapsed + 0.5)
			frames, elapsed = 0, 0
			local ping = 0
			pcall(function() ping = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5) end)
			text.Text = ("%s  •  %d FPS  •  %d ms  •  %s"):format(wcfg.Text or title, fps, ping, os.date("%H:%M"))
			local width = math.clamp(text.TextBounds.X + 46, 150, 420)
			mark.Size = UDim2.fromOffset(width, 30)
		end)
		MakeDrag(mark, mark, { Bounds = function()
			local cam = workspace.CurrentCamera
			local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
			return Vector2.new(4, 4), Vector2.new(vp.X - mark.AbsoluteSize.X - 4, vp.Y - 34)
		end })
		mark.Destroying:Connect(function() alive = false end)
		W.Watermark = mark
		return mark
	end

	function Window:RemoveWatermark()
		if W.Watermark then W.Watermark:Destroy() W.Watermark = nil end
	end

	-- شفافية الواجهة 0 الى 0.7
	function Window:SetTransparency(alpha)
		alpha = math.clamp(tonumber(alpha) or 0.04, 0, 0.7)
		Tween(Main, 0.25, { BackgroundTransparency = alpha })
	end

	-- تاب اعدادات كامل وجاهز
	function Window:AddSettingsTab(tcfg)
		local tab = Window:MakeTab(tcfg or { L("Settings"), "settings" })
		tab:AddSection({ L("Look") })
		tab:AddThemePicker()
		tab:AddStylePicker()
		tab:AddSlider({ Name = L("Transparency"), Min = 0, Max = 70, Increase = 1, Default = 4, Suffix = "%", Flag = "_NebulaAlpha",
			Callback = function(v) Window:SetTransparency(v / 100) end })
		tab:AddSection({ L("Controls") })
		tab:AddKeybind({ Name = L("ToggleKey"), Default = Enum.KeyCode.RightControl, Flag = "_NebulaKey", Callback = function() Window:Toggle() end })
		tab:AddToggle({ Name = L("Watermark"), Default = false, Flag = "_NebulaMark", Callback = function(on)
			if on then Window:AddWatermark() else Window:RemoveWatermark() end
		end })
		tab:AddButton({ L("Avatar"), function() Window:OpenAvatarStudio() end, Icon = "shirt" })
		tab:AddButton({ L("Unload"), function() Window:Close() end, Icon = "power" })
		return tab
	end

	return Window
end

return Nebula
