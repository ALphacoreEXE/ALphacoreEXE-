local MarketplaceService = game:GetService("MarketplaceService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local PlayerMouse = Player:GetMouse()
local HiddenGui = CoreGui
if type(gethui) == "function" then
    local ok, gui = pcall(gethui)
    if ok and gui then HiddenGui = gui end
end
local Device = UserInputService.TouchEnabled and "Mobile" or "Computer"
local Camera = workspace.CurrentCamera
local SoundService = game:GetService("SoundService")
local function CopyToClipboard(Text)
    local Clipboard = setclipboard or toclipboard
    if type(Clipboard) ~= "function" then return false end
    return pcall(Clipboard, tostring(Text or ""))
end

local redzlib = {
    Themes = {

        Darker = {

            ["Color Hub 1"] = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(0, 0, 0)),
                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(10, 10, 10)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(20, 20, 20))
            }),

            ["Color Hub 2"] = Color3.fromRGB(0, 0, 0),

            ["Color Stroke"] = Color3.fromRGB(150, 0, 0),
            ["Color Theme"] = Color3.fromRGB(0, 0, 0),

            ["Color Text"] = Color3.fromRGB(255, 120, 120),
            ["Color Dark Text"] = Color3.fromRGB(200, 80, 80),

            ["Color Button"] = Color3.fromRGB(25, 25, 25),
            ["Color TextBox"] = Color3.fromRGB(30, 30, 30)
        },


        Dark = {

            ["Color Hub 1"] = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(0, 0, 0)),
                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(15, 15, 15)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(30, 30, 30))
            }),

            ["Color Hub 2"] = Color3.fromRGB(0, 0, 0),

            ["Color Stroke"] = Color3.fromRGB(150, 0, 0),
            ["Color Theme"] = Color3.fromRGB(0, 0, 0),

            ["Color Text"] = Color3.fromRGB(255, 120, 120),
            ["Color Dark Text"] = Color3.fromRGB(200, 80, 80),

            ["Color Button"] = Color3.fromRGB(35, 35, 35),
            ["Color TextBox"] = Color3.fromRGB(40, 40, 40)
        },

    },


	Info = {
		Version = "1.2.0"
	},
	Save = {
    UISize = {434, 247},  
    TabSize = 160,
    Theme = "Dark"
},

	Settings = {},
	Connection = {},
	Instances = {},
	Elements = {},
	Options = {},
	Flags = {},
	Tabs = {},
	Icons = (function()
		return {
		    ["accessibility"] = "rbxassetid://10709751939",
			["activity"] = "rbxassetid://10709752035",
			["airvent"] = "rbxassetid://10709752131",
			["airplay"] = "rbxassetid://10709752254",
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
			["bookopen"] = "rbxassetid://10709781717",
			["bookmark"] = "rbxassetid://10709782154",
			["bookmarkminus"] = "rbxassetid://10709781919",
			["bookmarkplus"] = "rbxassetid://10709782044",
			["bot"] = "rbxassetid://10709782230",
			["box"] = "rbxassetid://10709782497",
			["boxselect"] = "rbxassetid://10709782342",
			["boxes"] = "rbxassetid://10709782582",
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
			["chevronup"] = "rbxassetid://10709791523",
			["chevronsdown"] = "rbxassetid://10709796864",
			["chevronsdownup"] = "rbxassetid://10709791632",
			["chevronsleft"] = "rbxassetid://10709797151",
			["chevronsleftright"] = "rbxassetid://10709797006",
			["chevronsright"] = "rbxassetid://10709797382",
			["chevronsrightleft"] = "rbxassetid://10709797274",
			["chevronsup"] = "rbxassetid://10709797622",
			["chevronsupdown"] = "rbxassetid://10709797508",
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
			["files"] = "rbxassetid://10723374759",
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
			["foldersearch"] = "rbxassetid://10723386787",
			["foldersearch2"] = "rbxassetid://10723386674",
			["foldersymlink"] = "rbxassetid://10723386930",
			["foldertree"] = "rbxassetid://10723387085",
			["folderup"] = "rbxassetid://10723387265",
			["folderx"] = "rbxassetid://10723387448",
			["folders"] = "rbxassetid://10723387721",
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
			["glasswater"] = "rbxassetid://10723397678",
			["glasses"] = "rbxassetid://10723397895",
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
			["mailsearch"] = "rbxassetid://10734884739",
			["mailwarning"] = "rbxassetid://10734885015",
			["mailx"] = "rbxassetid://10734885247",
			["mails"] = "rbxassetid://10734885614",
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
			["paintbucket"] = "rbxassetid://10734909847",
			["paintbrush"] = "rbxassetid://10734910187",
			["paintbrush2"] = "rbxassetid://10734910030",
			["palette"] = "rbxassetid://10734910430",
			["palmtree"] = "rbxassetid://10734910680",
			["paperclip"] = "rbxassetid://10734910927",
			["partypopper"] = "rbxassetid://10734918735",
			["pause"] = "rbxassetid://10734919336",
			["pausecircle"] = "rbxassetid://10735024209",
			["pauseoctagon"] = "rbxassetid://10734919143",
			["pentool"] = "rbxassetid://10734919503",
			["pencil"] = "rbxassetid://10734919691",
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
			["sunsnow"] = "rbxassetid://10734974130",
			["sunrise"] = "rbxassetid://10734974522",
			["sunset"] = "rbxassetid://10734974689",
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
			["userx"] = "rbxassetid://10747372992",
			["users"] = "rbxassetid://10747373426",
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
			["zoomout"] = "rbxassetid://10747384679"
		}
	end)()
}

local ActiveCamera = Camera or workspace.CurrentCamera
local ViewportSize = ActiveCamera and ActiveCamera.ViewportSize or Vector2.new(800, 600)
local UIScale = ViewportSize.Y / 450

local Settings = redzlib.Settings
local Flags = redzlib.Flags
local SettingsFileName = "KA7 Made by ALphacoreEXE.json"

local function ForEach(Source, Callback)
    if type(Source) ~= "table" or type(Callback) ~= "function" then return end
    for Key, Value in pairs(Source) do Callback(Key, Value) end
end

local SetProps, SetChildren, InsertTheme, Create do
	InsertTheme = function(Instance, Type)
		table.insert(redzlib.Instances, {
			Instance = Instance,
			Type = Type
		})
		return Instance
	end
	
	SetChildren = function(Instance, Children)
		if Children then
			ForEach(Children, function(_,Child)
				Child.Parent = Instance
			end)
		end
		return Instance
	end
	
	SetProps = function(Instance, Props)
		if Props then
			ForEach(Props, function(prop, value)
				Instance[prop] = value
			end)
		end
		return Instance
	end
	
	Create = function(...)
		local args = {...}
		if type(args) ~= "table" then return end
		local new = Instance.new(args[1])
		local Children = {}
		
		if type(args[2]) == "table" then
			SetProps(new, args[2])
			SetChildren(new, args[3])
			Children = args[3] or {}
		elseif typeof(args[2]) == "Instance" then
			new.Parent = args[2]
			SetProps(new, args[3])
			SetChildren(new, args[4])
			Children = args[4] or {}
		end
		return new
	end
	
	local function Save(file)
        if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
        local existsOk, exists = pcall(isfile, file)
        if not existsOk or not exists then return end
        local readOk, raw = pcall(readfile, file)
        if not readOk or type(raw) ~= "string" then return end
        local decodeOk, decode = pcall(function() return HttpService:JSONDecode(raw) end)
        if not decodeOk or type(decode) ~= "table" then return end
        if type(decode.UISize) == "table" and tonumber(decode.UISize[1]) and tonumber(decode.UISize[2]) then
            redzlib.Save.UISize = {tonumber(decode.UISize[1]), tonumber(decode.UISize[2])}
        end
        if tonumber(decode.TabSize) then redzlib.Save.TabSize = tonumber(decode.TabSize) end
        if type(decode.Theme) == "string" and redzlib.Themes[decode.Theme] then redzlib.Save.Theme = decode.Theme end
	end
	
	pcall(Save, SettingsFileName)
end

local Funcs = {} do
	function Funcs:InsertCallback(tab, func)
		if type(func) == "function" then
			table.insert(tab, func)
		end
		return func
	end
	
	function Funcs:FireCallback(tab, ...)
		for _,v in ipairs(tab) do
			if type(v) == "function" then
				task.spawn(v, ...)
			end
		end
	end
	
	function Funcs:ToggleVisible(Obj, Bool)
        if not Obj then return end
        if Bool == nil then Obj.Visible = not Obj.Visible else Obj.Visible = Bool == true end
	end
	
	function Funcs:ToggleParent(Obj, Bool, Parent)
        if not Obj then return end
        if Bool == nil then
            Obj.Parent = (Obj.Parent == nil) and Parent or nil
        elseif Bool then
            Obj.Parent = Parent
        else
            Obj.Parent = nil
        end
	end
	
	function Funcs:GetConnectionFunctions(ConnectedFuncs, func)
		local Connected = { Function = func, Connected = true }
		
		function Connected:Disconnect()
			if self.Connected then
				table.remove(ConnectedFuncs, table.find(ConnectedFuncs, self.Function))
				self.Connected = false
			end
		end
		
		function Connected:Fire(...)
			if self.Connected then
				task.spawn(self.Function, ...)
			end
		end
		
		return Connected
	end
	
	function Funcs:GetCallback(Configs, index)
		local func = Configs[index] or Configs.Callback or function()end
		
		if type(func) == "table" then
			return ({function(Value) func[1][func[2]] = Value end})
		end
		return {func}
	end
end

local Connections, Connection = {}, redzlib.Connection do
	local function NewConnectionList(List)
		if type(List) ~= "table" then return end
		
		for _,CoName in ipairs(List) do
			local ConnectedFuncs, Connect = {}, {}
			Connection[CoName] = Connect
			Connections[CoName] = ConnectedFuncs
			Connect.Name = CoName
			
			function Connect:Connect(func)
				if type(func) == "function" then
					table.insert(ConnectedFuncs, func)
					return Funcs:GetConnectionFunctions(ConnectedFuncs, func)
				end
			end
			
			function Connect:Once(func)
				if type(func) == "function" then
					local Connected;
					
					local _NFunc;_NFunc = function(...)
						task.spawn(func, ...)
						Connected:Disconnect()
					end
					
					table.insert(ConnectedFuncs, _NFunc)
					Connected = Funcs:GetConnectionFunctions(ConnectedFuncs, _NFunc)
					return Connected
				end
			end
		end
	end
	
	function Connection:FireConnection(CoName, ...)
		local Connection = type(CoName) == "string" and Connections[CoName] or Connections[CoName.Name]
		for _,Func in pairs(Connection) do
			task.spawn(Func, ...)
		end
	end
	
	NewConnectionList({"FlagsChanged", "ThemeChanged", "FileSaved", "ThemeChanging", "OptionAdded"})
end

local GetFlag, SetFlag, CheckFlag do
	CheckFlag = function(Name)
		return type(Name) == "string" and Flags[Name] ~= nil
	end
	
	GetFlag = function(Name)
		return type(Name) == "string" and Flags[Name]
	end
	
	SetFlag = function(Flag, Value)
		if Flag and (Value ~= Flags[Flag] or type(Value) == "table") then
			Flags[Flag] = Value
			Connection:FireConnection("FlagsChanged", Flag, Value)
		end
	end
	
	local db
	Connection.FlagsChanged:Connect(function(Flag, Value)
		local ScriptFile = Settings.ScriptFile
		if not db and ScriptFile and writefile then
			db=true;task.wait(0.1);db=false
			
			local Success, Encoded = pcall(function()
				-- local _Flags = {}
				-- for _,Flag in pairs(Flags) do _Flags[_] = Flag.Value end
				return HttpService:JSONEncode(Flags)
			end)
			
			if Success then
				local Success = pcall(writefile, ScriptFile, Encoded)
				if Success then
					Connection:FireConnection("FileSaved", "Script-Flags", ScriptFile, Encoded)
				end
			end
		end
	end)
end

local ScreenGui = Create("ScreenGui", HiddenGui, {
	Name = "VxS Library V1",
}, {
	Create("UIScale", {
		Scale = UIScale,
		Name = "Scale"
	})
})
local ClickSound = Instance.new("Sound", ScreenGui)
ClickSound.SoundId = "135028606914792"
ClickSound.Volume = 0.5

local function PlaySound()
    ClickSound:Play()
end




task.spawn(function()
    task.wait(2)
    for _, button in pairs(ScreenGui:GetDescendants()) do
        if button:IsA("TextButton") or button:IsA("ImageButton") then
            button.Activated:Connect(PlaySound)
        end
    end
    ScreenGui.DescendantAdded:Connect(function(newButton)
        if newButton:IsA("TextButton") or newButton:IsA("ImageButton") then
            task.wait(0.1)
            newButton.Activated:Connect(PlaySound)
        end
    end)
end)
local ScreenFind = HiddenGui:FindFirstChild(ScreenGui.Name)
if ScreenFind and ScreenFind ~= ScreenGui then
	ScreenFind:Destroy()
end

local function GetStr(val)
	if type(val) == "function" then
		return val()
	end
	return val
end

local function ConnectSave(Instance, func)
	Instance.InputBegan:Connect(function(Input)
		if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
			while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do task.wait()
			end
		end
		func()
	end)
end

local function CreateTween(Configs)
	local Instance = Configs[1] or Configs.Instance
	local Prop = Configs[2] or Configs.Prop
	local NewVal = Configs[3] or Configs.NewVal
	local Time = Configs[4] or Configs.Time or 0.5
	local TweenWait = Configs[5] or Configs.wait or false
	local TweenInfo = TweenInfo.new(Time, Enum.EasingStyle.Quint)
	
	local Tween = TweenService:Create(Instance, TweenInfo, {[Prop] = NewVal})
	Tween:Play()
	if TweenWait then
		Tween.Completed:Wait()
	end
	return Tween
end

local function MakeDrag(Instance)
	task.spawn(function()
		SetProps(Instance, {
			Active = true,
			AutoButtonColor = false
		})
		
		local DragStart, StartPos, InputOn
		
		local function Update(Input)
			local delta = Input.Position - DragStart
			local Position = UDim2.new(StartPos.X.Scale, StartPos.X.Offset + delta.X / UIScale, StartPos.Y.Scale, StartPos.Y.Offset + delta.Y / UIScale)
			-- Instance.Position = Position
			CreateTween({Instance, "Position", Position, 0.35})
		end
		
		Instance.MouseButton1Down:Connect(function()
			InputOn = true
		end)
		
		Instance.InputBegan:Connect(function(Input)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				StartPos = Instance.Position
				DragStart = Input.Position
				
				while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do RunService.Heartbeat:Wait()
					if InputOn then
						Update(Input)
					end
				end
				InputOn = false
			end
		end)
	end)
	return Instance
end

local function VerifyTheme(Theme)
	for name,_ in pairs(redzlib.Themes) do
		if name == Theme then
			return true
		end
	end
end

local function SaveJson(FileName, save)
    if type(writefile) ~= "function" then return false end
    local encodeOk, json = pcall(function() return HttpService:JSONEncode(save) end)
    if not encodeOk then return false end
    return pcall(writefile, FileName, json)
end

local Theme = redzlib.Themes[redzlib.Save.Theme]

local function AddEle(Name, Func)
	redzlib.Elements[Name] = Func
end

local function Make(Ele, Instance, props, ...)
	local Element = redzlib.Elements[Ele](Instance, props, ...)
	return Element
end

AddEle("Corner", function(parent, CornerRadius, extraProps)
    local Radius = (typeof(CornerRadius) == "UDim") and CornerRadius or UDim.new(0, 15)
    local New = Create("UICorner", parent, {CornerRadius = Radius})
    if type(CornerRadius) == "table" then SetProps(New, CornerRadius) end
    if type(extraProps) == "table" then SetProps(New, extraProps) end
    return New
end)

AddEle("Stroke", function(parent, props, ...)
	local args = {...}
	local New = InsertTheme(SetProps(Create("UIStroke", parent, {
		Color = args[1] or Theme["Color Stroke"],
		Thickness = args[2] or 1,
		ApplyStrokeMode = "Border"
	}), props), "Stroke")
	return New
end)

AddEle("Button", function(parent, props, ...)
	local args = {...}
	local New = InsertTheme(SetProps(Create("TextButton", parent, {
		Text = "",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Theme["Color Hub 2"],
		AutoButtonColor = false
	}), props), "Frame")
	
	New.MouseEnter:Connect(function()
		New.BackgroundTransparency = 0.4
	end)
	New.MouseLeave:Connect(function()
		New.BackgroundTransparency = 0
	end)
	if args[1] then
		New.Activated:Connect(args[1])
	end
	return New
end)

AddEle("Gradient", function(parent, props, ...)
	local args = {...}
	local New = InsertTheme(SetProps(Create("UIGradient", parent, {
		Color = Theme["Color Hub 1"]
	}), props), "Gradient")
	return New
end)

local function ButtonFrame(Instance, Title, Description, HolderSize)
	local TitleL = InsertTheme(Create("TextLabel", {
		Font = Enum.Font.GothamMedium,
		TextColor3 = Theme["Color Text"],
		Size = UDim2.new(1, -20),
		AutomaticSize = "Y",
		Position = UDim2.new(0, 0, 0.5),
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		TextTruncate = "AtEnd",
		TextSize = 10,
		TextXAlignment = "Left",
		Text = "",
		RichText = true
	}), "Text")
	
	local DescL = InsertTheme(Create("TextLabel", {
		Font = Enum.Font.Gotham,
		TextColor3 = Theme["Color Dark Text"],
		Size = UDim2.new(1, -20),
		AutomaticSize = "Y",
		Position = UDim2.new(0, 12, 0, 15),
		BackgroundTransparency = 1,
		TextWrapped = true,
		TextSize = 8,
		TextXAlignment = "Left",
		Text = "",
		RichText = true
	}), "DarkText")

	local Frame = Make("Button", Instance, {
		Size = UDim2.new(1, 0, 0, 25),
		AutomaticSize = "Y",
		Name = "Option"
	})Make("Corner", Frame, UDim.new(0, 6))
	
	local LabelHolder = Create("Frame", Frame, {
		AutomaticSize = "Y",
		BackgroundTransparency = 1,
		Size = HolderSize,
		Position = UDim2.new(0, 10, 0),
		AnchorPoint = Vector2.new(0, 0)
	}, {
		Create("UIListLayout", {
			SortOrder = "LayoutOrder",
			VerticalAlignment = "Center",
			Padding = UDim.new(0, 2)
		}),
		Create("UIPadding", {
			PaddingBottom = UDim.new(0, 5),
			PaddingTop = UDim.new(0, 5)
		}),
		TitleL,
		DescL,
	})
	
	local Label = {}
	function Label:SetTitle(NewTitle)
		if type(NewTitle) == "string" and NewTitle:gsub(" ", ""):len() > 0 then
			TitleL.Text = NewTitle
		end
	end
	function Label:SetDesc(NewDesc)
		if type(NewDesc) == "string" and NewDesc:gsub(" ", ""):len() > 0 then
			DescL.Visible = true
			DescL.Text = NewDesc
			LabelHolder.Position = UDim2.new(0, 10, 0)
			LabelHolder.AnchorPoint = Vector2.new(0, 0)
		else
			DescL.Visible = false
			DescL.Text = ""
			LabelHolder.Position = UDim2.new(0, 10, 0.5)
			LabelHolder.AnchorPoint = Vector2.new(0, 0.5)
		end
	end
	
	Label:SetTitle(Title)
	Label:SetDesc(Description)
	return Frame, Label
end

local function GetColor(Instance)
	if Instance:IsA("Frame") then
		return "BackgroundColor3"
	elseif Instance:IsA("ImageLabel") then
		return "ImageColor3"
	elseif Instance:IsA("TextLabel") then
		return "TextColor3"
	elseif Instance:IsA("ScrollingFrame") then
		return "ScrollBarImageColor3"
	elseif Instance:IsA("UIStroke") then
		return "Color"
	end
	return ""
end

-- /////////// --
function redzlib:GetIcon(index)
	if type(index) ~= "string" or index:find("rbxassetid://") or #index == 0 then
		return index
	end
	
	local firstMatch = nil
	index = string.lower(index):gsub("lucide", ""):gsub("-", "")
	
	if self.Icons[index] then
	  return self.Icons[index]
	end
	
	for Name, Icon in self.Icons do
		if Name == index then
			return Icon
		elseif not firstMatch and Name:find(index, 1, true) then
			firstMatch = Icon
		end
	end
	
	return firstMatch or index
end

function redzlib:SetTheme(NewTheme)
	if not VerifyTheme(NewTheme) then return end
	
	redzlib.Save.Theme = NewTheme
	SaveJson(SettingsFileName, redzlib.Save)  -- NEXUS 
	Theme = redzlib.Themes[NewTheme]
	
	Connection:FireConnection("ThemeChanged", NewTheme)
	ForEach(redzlib.Instances, function(_,Val)
		if Val.Type == "Gradient" then
			Val.Instance.Color = Theme["Color Hub 1"]
		elseif Val.Type == "Frame" then
			Val.Instance.BackgroundColor3 = Theme["Color Hub 2"]
		elseif Val.Type == "Stroke" then
			Val.Instance[GetColor(Val.Instance)] = Theme["Color Stroke"]
		elseif Val.Type == "Theme" then
			Val.Instance[GetColor(Val.Instance)] = Theme["Color Theme"]
		elseif Val.Type == "Text" then
			Val.Instance[GetColor(Val.Instance)] = Theme["Color Text"]
		elseif Val.Type == "DarkText" then
			Val.Instance[GetColor(Val.Instance)] = Theme["Color Dark Text"]
		elseif Val.Type == "ScrollBar" then
			Val.Instance[GetColor(Val.Instance)] = Theme["Color Theme"]
		end
	end)
end

function redzlib:SetScale(NewScale)
	NewScale = ViewportSize.Y / math.clamp(NewScale, 300, 2000)
	UIScale, ScreenGui.Scale.Scale = NewScale, NewScale
end

function redzlib:MakeWindow(Configs)
	local WTitle = Configs[1] or Configs.Name or Configs.Title or "redz Library V5"
	local WMiniText = Configs[2] or Configs.SubTitle or "by : redz9999"
	
	Settings.ScriptFile = Configs[3] or Configs.SaveFolder or false
	
	local function LoadFile()
		local File = Settings.ScriptFile
		if type(File) ~= "string" then return end
		if not readfile or not isfile then return end
		local s, r = pcall(isfile, File)
		
		if s and r then
			local s, _Flags = pcall(readfile, File)
			
			if s and type(_Flags) == "string" then
				local s,r = pcall(function() return HttpService:JSONDecode(_Flags) end)
				if s and type(r) == "table" then
                        Flags = r
                        redzlib.Flags = r
                    else
                        Flags = redzlib.Flags
                    end
			end
		end
	end;LoadFile()
	
	
	
	
	
	
local MainFrame = InsertTheme(Create("ImageButton", ScreenGui, {
    Size = UDim2.fromOffset(
        tonumber(redzlib.Save.UISize[1]) or 460,
        tonumber(redzlib.Save.UISize[2]) or 290
    ),
    Position = UDim2.new(0.5, -250, 0.5, -135),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    Name = "Hub"
}), "Main")

local WindowBackground = Create("ImageLabel", MainFrame, {
    Name = "WindowBackground",
    Size = UDim2.new(1, 0, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    Image = "rbxassetid://115842181489312",
    ImageTransparency = 0.0,
    ScaleType = Enum.ScaleType.Crop,
    ZIndex = 0
})

Make("Corner", WindowBackground)





Make("Gradient", MainFrame, {
    Rotation = 45
})
MakeDrag(MainFrame)

local MainCorner = Make("Corner", MainFrame)

local Components = Create("Folder", MainFrame, {
    Name = "Components"
})

local DropdownHolder = Create("Folder", ScreenGui, {
    Name = "Dropdown"
})




local RunService = game:GetService("RunService")

local GlowImage = Create("ImageLabel", MainFrame, {
    Name = "GlowCircle",
    Size = UDim2.fromOffset(140, 150),
    Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundTransparency = 1,
    Image = "rbxassetid://90921599882092",
    ImageTransparency = 0,
    ZIndex = 0
})



RunService.Heartbeat:Connect(function(deltaTime)
    GlowImage.Rotation = GlowImage.Rotation + 90 * deltaTime -- 90 ثانيه 
end)






local GlowImage = Create("ImageLabel", MainFrame, {
    Name = "TopLeftGlow",
    Size = UDim2.fromOffset(24, 24),
    Position = UDim2.new(0, 2, 0, 0),
    BackgroundTransparency = 1,
    Image = "rbxassetid://95269091947527",
    ImageTransparency = 0,
    ZIndex = 10
})






local LeftCrown = Create("ImageLabel", MainFrame, {
    Name = "LeftCrown",
    Size = UDim2.fromOffset(90, 90),
    Position = UDim2.new(0, -15, 0, -50),
    BackgroundTransparency = 1,
    Image = "rbxassetid://72054581927504",
    Rotation = 0, 
    ZIndex = 20
})





local TopBar = Create("Frame", Components, {
    Size = UDim2.new(1, 0, 0, 28),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3.fromRGB(40, 0, 0), -- أحمر غامق
    Name = "Top Bar"
})

Create("UICorner", TopBar, {
    CornerRadius = UDim.new(0, 10)
})

local StartTime = tick()

local SubTitle = InsertTheme(Create("TextLabel", {
    Size = UDim2.fromScale(0, 1),
    AutomaticSize = "X",
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(1, 5, 0.9),
    Text = '<font family="12187370000">'..WMiniText..'</font>',
    RichText = true,
    TextColor3 = Theme["Color Dark Text"],
    BackgroundTransparency = 1,
    TextXAlignment = "Left",
    TextYAlignment = "Bottom",
    TextSize = 8,
    Name = "SubTitle"
}), "DarkText")

local TimerLabel = Create("TextLabel", {
    Size = UDim2.fromOffset(60, 12),
    Position = UDim2.new(1, 15, 0.9),
    AnchorPoint = Vector2.new(0, 1),
    BackgroundTransparency = 1,
    RichText = true,
    Text = '<font family="12187370000">00:00:00</font>',
    TextColor3 = Theme["Color Theme"],
    TextSize = 8,
    TextXAlignment = "Left",
    Name = "Timer"
})

local Title = InsertTheme(Create("TextLabel", TopBar, {
    Position = UDim2.new(0, 30, 0.5),
    AnchorPoint = Vector2.new(0, 0.5),
    AutomaticSize = "XY",
    Text =
        '<font family="12187370000">'
        ..'<font color="rgb(255,0,0)">'..tostring(WTitle)..'</font> '
        ..'<font color="rgb(128,128,128)">|| v0.1 ||</font> '
        ..'<font color="rgb(255,100,100)">Brookhaven</font>'
        ..'</font>',
    RichText = true,
    TextXAlignment = "Left",
    TextSize = 12,
    TextColor3 = Theme["Color Text"],
    BackgroundTransparency = 1,
    Name = "Title"
}, {
    SubTitle,
    TimerLabel
}), "Text")

task.spawn(function()
    while TimerLabel and TimerLabel.Parent do
        local e = tick() - StartTime
        local h = math.floor(e / 3600)
        local m = math.floor((e % 3600) / 60)
        local s = math.floor(e % 60)

        TimerLabel.Text = '<font family="12187370000">'..string.format("%02d:%02d:%02d", h, m, s)..'</font>'
        TimerLabel.Position = UDim2.new(1, SubTitle.AbsoluteSize.X + 30, 0.9)

        task.wait(1)
    end
end)






	local MainScroll = InsertTheme(Create("ScrollingFrame", Components, {
		Size = UDim2.new(0, redzlib.Save.TabSize, 1, -TopBar.Size.Y.Offset),
		ScrollBarImageColor3 = Theme["Color Theme"],
		Position = UDim2.new(0, 0, 1, 0),
		AnchorPoint = Vector2.new(0, 1),
		ScrollBarThickness = 1.5,
		BackgroundTransparency = 1,
		ScrollBarImageTransparency = 0.2,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = "Y",
		ScrollingDirection = "Y",
		BorderSizePixel = 0,
		Name = "Tab Scroll"
	}, {
		Create("UIPadding", {
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
			PaddingTop = UDim.new(0, 10),
			PaddingBottom = UDim.new(0, 10)
		}), Create("UIListLayout", {
			Padding = UDim.new(0, 5)
		})
	}), "ScrollBar")
	
	local Containers = Create("Frame", Components, {
		Size = UDim2.new(1, -MainScroll.Size.X.Offset, 1, -TopBar.Size.Y.Offset),
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Name = "Containers"
	})

local ParticleContainer = Create("Frame", Containers, {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Name = "ThemeParticles",
		ZIndex = -5,
		ClipsDescendants = true
	})
	
	local ParticleConfig = {
		MaxParticles = 30,
		SpawnRate = 0.1,
		ParticleSize = {Min = 6, Max = 10},
		ParticleSpeed = {Min = 15, Max = 25},
		ParticleLifetime = 6
	}

local ActiveParticles = {}
local LastSpawn = 0

local function CreateCyberpunkParticle()
	if #ActiveParticles >= ParticleConfig.MaxParticles then return end
	
	local containerSize = ParticleContainer.AbsoluteSize
	local startX = math.random(10, containerSize.X - 10)
	local startY = containerSize.Y + 20
	
	local size = math.random(ParticleConfig.ParticleSize.Min, ParticleConfig.ParticleSize.Max)
	local speed = math.random(ParticleConfig.ParticleSpeed.Min, ParticleConfig.ParticleSpeed.Max)
	
	local particleColor = Theme["Color Theme"]
	
	local Particle = Create("Frame", ParticleContainer, {
		Size = UDim2.fromOffset(size, size),
		Position = UDim2.fromOffset(startX, startY),
		BackgroundColor3 = particleColor,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0
	})
	
	Create("UICorner", Particle, {
		CornerRadius = UDim.new(0.5, 0)
	})
	
	local Glow = Create("Frame", Particle, {
		Size = UDim2.new(1, 6, 1, 6),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = particleColor,
		BackgroundTransparency = 0.7,
		ZIndex = -1
	})
	
	Create("UICorner", Glow, {
		CornerRadius = UDim.new(0.5, 0)
	})
	
	local ParticleData = {
		Frame = Particle,
		Glow = Glow,
		StartTime = tick(),
		Speed = speed,
		Direction = Vector2.new(0, -speed),
		OriginalColor = particleColor
	}
	
	Particle.BackgroundTransparency = 1
	Glow.BackgroundTransparency = 1
	CreateTween({Particle, "BackgroundTransparency", 0.2, 0.8})
	CreateTween({Glow, "BackgroundTransparency", 0.7, 0.8})
	
	table.insert(ActiveParticles, ParticleData)
end

local function UpdateCyberpunkParticles()
	local containerSize = ParticleContainer.AbsoluteSize
	
	for i = #ActiveParticles, 1, -1 do
		local particle = ActiveParticles[i]
		local elapsed = tick() - particle.StartTime
		if elapsed >= ParticleConfig.ParticleLifetime or 
		   particle.Frame.Position.Y.Offset < -20 then

			CreateTween({particle.Frame, "BackgroundTransparency", 1, 0.5})
			CreateTween({particle.Glow, "BackgroundTransparency", 1, 0.5})
			
			task.spawn(function()
				task.wait(0.5)
				if particle.Frame and particle.Frame.Parent then
					particle.Frame:Destroy()
				end
			end)
			
			table.remove(ActiveParticles, i)
		else
			local currentPos = particle.Frame.Position
			local newY = currentPos.Y.Offset + particle.Direction.Y * 0.016
			
			particle.Frame.Position = UDim2.fromOffset(currentPos.X.Offset, newY)
			local lifeRatio = elapsed / ParticleConfig.ParticleLifetime
			if lifeRatio > 0.8 then
				local fadeAlpha = 0.2 * (1 - ((lifeRatio - 0.8) / 0.2))
				particle.Frame.BackgroundTransparency = math.max(1 - fadeAlpha, 0.95)
			end
		end
	end
end

local function SpawnCyberpunkSystem()
	if tick() - LastSpawn >= ParticleConfig.SpawnRate and MainFrame.Visible then
		CreateCyberpunkParticle()
		LastSpawn = tick()
	end
end


	local ParticleConnection = RunService.Heartbeat:Connect(function()
		UpdateCyberpunkParticles()
		SpawnCyberpunkSystem()
	end)
	
	local ControlSize1, ControlSize2 = MakeDrag(Create("ImageButton", MainFrame, {
		Size = UDim2.new(0, 35, 0, 35),
		Position = MainFrame.Size,
		Active = true,
		AnchorPoint = Vector2.new(0.8, 0.8),
		BackgroundTransparency = 1,
		Name = "Control Hub Size"
	})), MakeDrag(Create("ImageButton", MainFrame, {
		Size = UDim2.new(0, 20, 1, -30),
		Position = UDim2.new(0, MainScroll.Size.X.Offset, 1, 0),
		AnchorPoint = Vector2.new(0.5, 1),
		Active = true,
		BackgroundTransparency = 1,
		Name = "Control Tab Size"
	}))
	
	local function ControlSize()
		local Pos1, Pos2 = ControlSize1.Position, ControlSize2.Position
		ControlSize1.Position = UDim2.fromOffset(math.clamp(Pos1.X.Offset, 430, 1000), math.clamp(Pos1.Y.Offset, 200, 500))
		ControlSize2.Position = UDim2.new(0, math.clamp(Pos2.X.Offset, 135, 250), 1, 0)
		
		MainScroll.Size = UDim2.new(0, ControlSize2.Position.X.Offset, 1, -TopBar.Size.Y.Offset)
		Containers.Size = UDim2.new(1, -MainScroll.Size.X.Offset, 1, -TopBar.Size.Y.Offset)
		MainFrame.Size = ControlSize1.Position
	end
	
	ControlSize1:GetPropertyChangedSignal("Position"):Connect(ControlSize)
	ControlSize2:GetPropertyChangedSignal("Position"):Connect(ControlSize)
	
	ConnectSave(ControlSize1, function()
		if not Minimized then
			redzlib.Save.UISize = {MainFrame.Size.X.Offset, MainFrame.Size.Y.Offset}
			SaveJson(SettingsFileName, redzlib.Save)
		end
	end)
	
	ConnectSave(ControlSize2, function()
		redzlib.Save.TabSize = MainScroll.Size.X.Offset
		SaveJson(SettingsFileName, redzlib.Save)
	end)
	
	local ButtonsFolder = Create("Folder", TopBar, {
		Name = "Buttons"
	})
	
	local CloseButton = Create("ImageButton", {
		Size = UDim2.new(0, 14, 0, 14),
		Position = UDim2.new(1, -10, 0.5),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundTransparency = 1,
		Image = "rbxassetid://10747384394",
		AutoButtonColor = false,
		Name = "Close"
	})
	
	local MinimizeButton = SetProps(CloseButton:Clone(), {
		Position = UDim2.new(1, -35, 0.5),
		Image = "rbxassetid://10734896206",
		Name = "Minimize"
	})
	
	SetChildren(ButtonsFolder, {
		CloseButton,
		MinimizeButton
	})
	
	local Minimized, SaveSize, WaitClick
	local Window, FirstTab = {}, false
	function Window:CloseBtn()
		local Dialog = Window:Dialog({
			Title = "إغلاق",  
			Text = "هل حقا بدك تقفل سكربت ؟", -- رساله قفل الواجهه
			Options = {
				{"نعم", function()  -- باتن الموافقه ايزي يعني
					ScreenGui:Destroy()
				end},
				{"لا"} -- باتن عدم الموافقه علي القفل
			}
		})
	end
	function Window:MinimizeBtn()  -- انشاء ايقونه الواجهه تكون صغيره كذا و حلوه
		if WaitClick then return end
		WaitClick = true
		
		if Minimized then
			MinimizeButton.Image = "rbxassetid://10734896206"
			CreateTween({MainFrame, "Size", SaveSize, 0.25, true})
			ControlSize1.Visible = true
			ControlSize2.Visible = true
			Minimized = false
		else
			MinimizeButton.Image = "rbxassetid://10734924532"
			SaveSize = MainFrame.Size
			ControlSize1.Visible = false
			ControlSize2.Visible = false
			CreateTween({MainFrame, "Size", UDim2.fromOffset(MainFrame.Size.X.Offset, 28), 0.25, true})
			Minimized = true
		end
		
		WaitClick = false
	end
	function Window:Minimize()
		MainFrame.Visible = not MainFrame.Visible
	end
	function Window:AddMinimizeButton(Configs)
        Configs = Configs or {}
		local Button = MakeDrag(Create("ImageButton", ScreenGui, {
			Size = UDim2.fromOffset(35, 35),
			Position = UDim2.fromScale(0.15, 0.15),
			BackgroundTransparency = 1,
			BackgroundColor3 = Theme["Color Hub 2"],
			AutoButtonColor = false
		}))
		
		local Stroke, Corner
		if Configs.Corner then
			Corner = Make("Corner", Button)
			SetProps(Corner, Configs.Corner)
		end
		if Configs.Stroke then
			Stroke = Make("Stroke", Button)
			SetProps(Stroke, Configs.Stroke)
		end
		
		SetProps(Button, Configs.Button)
		Button.Activated:Connect(Window.Minimize)
		
		return {
			Stroke = Stroke,
			Corner = Corner,
			Button = Button
		}
	end
	function Window:Set(Val1, Val2)
        if type(Val1) == "string" then Title.Text = Val1 end
        if type(Val2) == "string" then
            local SubTitleLabel = Title:FindFirstChild("SubTitle")
            if SubTitleLabel then SubTitleLabel.Text = '<font family="12187370000">'..Val2..'</font>' end
        end
	end
	function Window:Dialog(Configs)
		if MainFrame:FindFirstChild("Dialog") then return end
		if Minimized then
			Window:MinimizeBtn()
		end
		
		local DTitle = Configs[1] or Configs.Title or "Dialog"
		local DText = Configs[2] or Configs.Text or "This is a Dialog"
		local DOptions = Configs[3] or Configs.Options or {}
		
		local Frame = Create("Frame", {
			Active = true,
            BackgroundColor3 = Theme["Color Hub 2"],
            BackgroundTransparency = 1,
			Size = UDim2.fromOffset(250 * 1.08, 150 * 1.08),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5)
		}, {
			InsertTheme(Create("TextLabel", {
				Font = Enum.Font.GothamBold,
				Size = UDim2.new(1, 0, 0, 20),
				Text = DTitle,
				TextXAlignment = "Left",
				TextColor3 = Theme["Color Text"],
				TextSize = 15,
				Position = UDim2.fromOffset(15, 5),
				BackgroundTransparency = 1
			}), "Text"),
			InsertTheme(Create("TextLabel", {
				Font = Enum.Font.GothamMedium,
				Size = UDim2.new(1, -25),
				AutomaticSize = "Y",
				Text = DText,
				TextXAlignment = "Left",
				TextColor3 = Theme["Color Dark Text"],
				TextSize = 12,
				Position = UDim2.fromOffset(15, 25),
				BackgroundTransparency = 1,
				TextWrapped = true
			}), "DarkText")
		})Make("Gradient", Frame, {Rotation = 270})Make("Corner", Frame)
		
		local ButtonsHolder = Create("Frame", Frame, {
			Size = UDim2.fromScale(1, 0.35),
			Position = UDim2.fromScale(0, 1),
			AnchorPoint = Vector2.new(0, 1),
			BackgroundColor3 = Theme["Color Hub 2"],
			BackgroundTransparency = 1
		}, {
			Create("UIListLayout", {
				Padding = UDim.new(0, 10),
				VerticalAlignment = "Center",
				FillDirection = "Horizontal",
				HorizontalAlignment = "Center"
			})
		})
		
		local Screen = InsertTheme(Create("Frame", MainFrame, {
			BackgroundTransparency = 0.6,
			Active = true,
			BackgroundColor3 = Theme["Color Hub 2"],
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = Theme["Color Stroke"],
			Name = "Dialog"
		}), "Stroke")
		
		MainCorner:Clone().Parent = Screen
		Frame.Parent = Screen
		CreateTween({Frame, "Size", UDim2.fromOffset(250, 150), 0.2})
		CreateTween({Frame, "BackgroundTransparency", 0, 0.15})
		CreateTween({Screen, "BackgroundTransparency", 0.3, 0.15})
		
		local ButtonCount, Dialog = 1, {}
		function Dialog:Button(Configs)
			local Name = Configs[1] or Configs.Name or Configs.Title or ""
			local Callback = Configs[2] or Configs.Callback or function()end
			
			ButtonCount = ButtonCount + 1
			local Button = Make("Button", ButtonsHolder)
			Make("Corner", Button)
			SetProps(Button, {
				Text = Name,
				Font = Enum.Font.GothamBold,
				TextColor3 = Theme["Color Text"],
				TextSize = 12
			})
			
			for _,Button in pairs(ButtonsHolder:GetChildren()) do
				if Button:IsA("TextButton") then
					Button.Size = UDim2.new(1 / ButtonCount, -(((ButtonCount - 1) * 20) / ButtonCount), 0, 32) -- Fluent Library :)
				end
			end
			Button.Activated:Connect(Dialog.Close)
			Button.Activated:Connect(Callback)
		end
		function Dialog:Close()
			CreateTween({Frame, "Size", UDim2.fromOffset(250 * 1.08, 150 * 1.08), 0.2})
			CreateTween({Screen, "BackgroundTransparency", 1, 0.15})
			CreateTween({Frame, "BackgroundTransparency", 1, 0.15, true})
			Screen:Destroy()
		end
		ForEach(DOptions, function(_,Button)
			Dialog:Button(Button)
		end)
		return Dialog
	end
	function Window:SelectTab(TabSelect)
		if type(TabSelect) == "number" then
			redzlib.Tabs[TabSelect].func:Enable()
		else
			for _,Tab in pairs(redzlib.Tabs) do
				if Tab.Cont == TabSelect.Cont then
					Tab.func:Enable()
				end
			end
		end
	end
	
	
	
	
	
	
	local ContainerList = {}
	function Window:MakeTab(paste, Configs)
		if type(paste) == "table" then Configs = paste end
		local TName = Configs[1] or Configs.Title or "Tab!"
		local TIcon = Configs[2] or Configs.Icon or ""
		
		TIcon = redzlib:GetIcon(TIcon)
		if not TIcon:find("rbxassetid://") or TIcon:gsub("rbxassetid://", ""):len() < 6 then
			TIcon = false
		end
		
		local TabSelect = Make("Button", MainScroll, {
			Size = UDim2.new(1, 0, 0, 24)
		})Make("Corner", TabSelect)
		
		local LabelTitle = InsertTheme(Create("TextLabel", TabSelect, {
			Size = UDim2.new(1, TIcon and -25 or -15, 1),
			Position = UDim2.fromOffset(TIcon and 25 or 15),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			Text = TName,
			TextColor3 = Theme["Color Text"],
			TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTransparency = (FirstTab and 0.3) or 0,
			TextTruncate = "AtEnd"
		}), "Text")
		
		local LabelIcon = InsertTheme(Create("ImageLabel", TabSelect, {
			Position = UDim2.new(0, 8, 0.5),
			Size = UDim2.new(0, 13, 0, 13),
			AnchorPoint = Vector2.new(0, 0.5),
			Image = TIcon or "",
			BackgroundTransparency = 1,
			ImageTransparency = (FirstTab and 0.3) or 0
		}), "Text")
		local Glow = Instance.new("ImageLabel")
Glow.Parent = LabelIcon
Glow.Size = UDim2.new(2.2, 0, 2.2, 0)
Glow.Position = UDim2.new(-0.6, 0, -0.6, 0)
Glow.BackgroundTransparency = 1
Glow.Image = "rbxassetid://5028857084"
Glow.ImageColor3 = Theme["Color Theme"]
Glow.ImageTransparency = 1
Glow.ZIndex = LabelIcon.ZIndex - 1

local function IconEffect(img)
    LabelIcon.Image = img or ""
    CreateTween({Glow, "ImageTransparency", 0.15, 0.25})
    CreateTween({LabelIcon, "Size", UDim2.new(0, 16, 0, 16), 0.25})
    task.delay(0.25, function()
        CreateTween({Glow, "ImageTransparency", 1, 0.35})
        CreateTween({LabelIcon, "Size", UDim2.new(0, 13, 0, 13), 0.35})
    end)
end

		local Selected = InsertTheme(Create("Frame", TabSelect, {
			Size = FirstTab and UDim2.new(0, 4, 0, 4) or UDim2.new(0, 4, 0, 13),
			Position = UDim2.new(0, 1, 0.5),
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundColor3 = Theme["Color Theme"],
			BackgroundTransparency = FirstTab and 1 or 0
		}), "Theme")Make("Corner", Selected, UDim.new(0.5, 0))
		
		local Container = InsertTheme(Create("ScrollingFrame", {
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.new(0, 0, 1),
			AnchorPoint = Vector2.new(0, 1),
			ScrollBarThickness = 1.5,
			BackgroundTransparency = 1,
			ScrollBarImageTransparency = 0.2,
			ScrollBarImageColor3 = Theme["Color Theme"],
			AutomaticCanvasSize = "Y",
			ScrollingDirection = "Y",
			BorderSizePixel = 0,
			CanvasSize = UDim2.new(),
			Name = ("Container %i [ %s ]"):format(#ContainerList + 1, TName)
		}, {
			Create("UIPadding", {
				PaddingLeft = UDim.new(0, 10),
				PaddingRight = UDim.new(0, 10),
				PaddingTop = UDim.new(0, 10),
				PaddingBottom = UDim.new(0, 10)
			}), Create("UIListLayout", {
				Padding = UDim.new(0, 5)
			})
		}), "ScrollBar")
		
		table.insert(ContainerList, Container)
		
		if not FirstTab then Container.Parent = Containers end
		
		local function Tabs()
    if Container.Parent then return end
    for _, Frame in pairs(ContainerList) do
        if Frame:IsA("ScrollingFrame") and Frame ~= Container then
            Frame.Parent = nil
        end
    end
    Container.Parent = Containers
    Container.Size = UDim2.new(1, 0, 1, 150)
    ForEach(redzlib.Tabs, function(_, Tab)
        if Tab.Cont ~= Container then
            Tab.func:Disable()
        end
    end)
    if not IconBusy then
        IconBusy = true
        IconEffect(OpenIcon)
        task.delay(2, function()
            IconEffect(OriginalIcon)
            IconBusy = false
        end)
    end
    CreateTween({Container, "Size", UDim2.new(1, 0, 1, 0), 0.3})
    CreateTween({LabelTitle, "TextTransparency", 0, 0.35})
    CreateTween({LabelIcon, "ImageTransparency", 0, 0.35})
    CreateTween({Selected, "Size", UDim2.new(0, 4, 0, 13), 0.35})
    CreateTween({Selected, "BackgroundTransparency", 0, 0.35})
end

		TabSelect.Activated:Connect(Tabs)
		
		FirstTab = true
		local Tab = {}
		table.insert(redzlib.Tabs, {TabInfo = {Name = TName, Icon = TIcon}, func = Tab, Cont = Container})
		Tab.Cont = Container
		
		function Tab:Disable()
			Container.Parent = nil
			CreateTween({LabelTitle, "TextTransparency", 0.3, 0.35})
			CreateTween({LabelIcon, "ImageTransparency", 0.3, 0.35})
			CreateTween({Selected, "Size", UDim2.new(0, 4, 0, 4), 0.35})
			CreateTween({Selected, "BackgroundTransparency", 1, 0.35})
		end
		function Tab:Enable()
			Tabs()
		end
		function Tab:Visible(Bool)
            if Bool == nil then Bool = not TabSelect.Visible end
            TabSelect.Visible = Bool == true
            Container.Parent = (Bool == true) and Containers or nil
		end
		function Tab:Destroy() TabSelect:Destroy() Container:Destroy() end
		
		function Tab:AddSection(Configs, IconConfig)
    local SectionName = type(Configs) == "string" and Configs or Configs[1] or Configs.Name or Configs.Title or "Section"
    local Icon = nil
    
    if IconConfig then
        Icon = IconConfig.Image or IconConfig.Icon or IconConfig[1]
        if Icon and not Icon:find("rbxassetid://") then
            Icon = redzlib:GetIcon(Icon)
        end
    end
    
    local SectionFrame = Create("Frame", Container, {
        Size = UDim2.new(1, 0, 0, Icon and 32 or 20),
        BackgroundTransparency = 1,
        Name = "Option"
    })
    
    if Icon then
        local IconImage = Create("ImageLabel", SectionFrame, {
            Size = UDim2.new(0, 16, 0, 16),
            Position = UDim2.new(0, 5, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundTransparency = 1,
            Image = Icon
        })
        
        local SectionLabel = InsertTheme(Create("TextLabel", SectionFrame, {
            Font = Enum.Font.GothamBold,
            Text = SectionName,
            TextColor3 = Theme["Color Text"],
            Size = UDim2.new(1, -28, 1, 0),
            Position = UDim2.new(0, 26),
            BackgroundTransparency = 1,
            TextTruncate = "AtEnd",
            TextSize = 14,
            TextXAlignment = "Left"
        }), "Text")
    else
        local SectionLabel = InsertTheme(Create("TextLabel", SectionFrame, {
            Font = Enum.Font.GothamBold,
            Text = SectionName,
            TextColor3 = Theme["Color Text"],
            Size = UDim2.new(1, -25, 1, 0),
            Position = UDim2.new(0, 5),
            BackgroundTransparency = 1,
            TextTruncate = "AtEnd",
            TextSize = 14,
            TextXAlignment = "Left"
        }), "Text")
    end
    
    local Section = {}
    table.insert(redzlib.Options, {type = "Section", Name = SectionName, func = Section})
    function Section:Visible(Bool)
        if Bool == nil then SectionFrame.Visible = not SectionFrame.Visible return end
        SectionFrame.Visible = Bool
    end
    function Section:Destroy()
        SectionFrame:Destroy()
    end
    function Section:Set(New)
        if New then
            SectionLabel.Text = GetStr(New)
        end
    end
    return Section
end

		function Tab:AddParagraph(Configs)
			local PName = Configs[1] or Configs.Title or "Paragraph"
			local PDesc = Configs[2] or Configs.Text or ""
			
			local Frame, LabelFunc = ButtonFrame(Container, PName, PDesc, UDim2.new(1, -20))
			
			local Paragraph = {}
			function Paragraph:Visible(...) Funcs:ToggleVisible(Frame, ...) end
			function Paragraph:Destroy() Frame:Destroy() end
			function Paragraph:SetTitle(Val)
				LabelFunc:SetTitle(GetStr(Val))
			end
			function Paragraph:SetDesc(Val)
				LabelFunc:SetDesc(GetStr(Val))
			end
			function Paragraph:Set(Val1, Val2)
				if Val1 and Val2 then
					LabelFunc:SetTitle(GetStr(Val1))
					LabelFunc:SetDesc(GetStr(Val2))
				elseif Val1 then
					LabelFunc:SetDesc(GetStr(Val1))
				end
			end
			return Paragraph
		end
		function Tab:AddButton(Configs)
    local BName = Configs[1] or Configs.Name or Configs.Title or "Button!"
    local BDescription = Configs.Desc or Configs.Description or ""
    local Callback = Funcs:GetCallback(Configs, 2)
    local FButton, LabelFunc = ButtonFrame(Container, BName, BDescription, UDim2.new(1, -20))

    local ButtonIcon = Create("ImageLabel", FButton, {
        Size = UDim2.new(0, 14, 0, 14),
        Position = UDim2.new(1, -10, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundTransparency = 1,
        Image = "rbxassetid://10709791437"
    })

    local DefaultIcon = "rbxassetid://95269091947527"
    local ClickIcon = "rbxassetid://95269091947527"
    local Busy = false

    FButton.Activated:Connect(function()
        if Busy then return end
        Busy = true
        ButtonIcon.Image = ClickIcon
        local startPos = ButtonIcon.Position
        local t = 0
        local c
        c = game:GetService("RunService").RenderStepped:Connect(function(dt)
            t += dt
            local offset = math.sin(t * 40) * 3
            ButtonIcon.Position = startPos + UDim2.new(0, offset, 0, 0)
            if t >= 1 then
                c:Disconnect()
                ButtonIcon.Position = startPos
                ButtonIcon.Image = DefaultIcon
                Busy = false
            end
        end)
        Funcs:FireCallback(Callback)
    end)

    local Button = {}
    function Button:Visible(...)
        Funcs:ToggleVisible(FButton, ...)
    end
    function Button:Destroy()
        FButton:Destroy()
    end
    function Button:Callback(...)
        Funcs:InsertCallback(Callback, ...)
    end
    function Button:Set(Val1, Val2)
        if type(Val1) == "string" and type(Val2) == "string" then
            LabelFunc:SetTitle(Val1)
            LabelFunc:SetDesc(Val2)
        elseif type(Val1) == "string" then
            LabelFunc:SetTitle(Val1)
        elseif type(Val1) == "function" then
            Callback = Val1
        end
    end
    return Button
end

		function Tab:AddToggle(Configs)
			local TName = Configs[1] or Configs.Name or Configs.Title or "Toggle"
			local TDesc = Configs.Desc or Configs.Description or ""
			local Callback = Funcs:GetCallback(Configs, 3)
			local Flag = Configs[4] or Configs.Flag or false
			local Default = Configs[2] or Configs.Default or false
			if CheckFlag(Flag) then Default = GetFlag(Flag) end
			
			local Button, LabelFunc = ButtonFrame(Container, TName, TDesc, UDim2.new(1, -38))
			
			local ToggleHolder = InsertTheme(Create("Frame", Button, {
				Size = UDim2.new(0, 35, 0, 18),
				Position = UDim2.new(1, -10, 0.5),
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundColor3 = Theme["Color Stroke"]
			}), "Stroke")Make("Corner", ToggleHolder, UDim.new(0.5, 0))
			
			local Slider = Create("Frame", ToggleHolder, {
				BackgroundTransparency = 1,
				Size = UDim2.new(0.8, 0, 0.8, 0),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0.5, 0.5)
			})
			
			local Toggle = InsertTheme(Create("Frame", Slider, {
				Size = UDim2.new(0, 12, 0, 12),
				Position = UDim2.new(0, 0, 0.5),
				AnchorPoint = Vector2.new(0, 0.5),
				BackgroundColor3 = Theme["Color Theme"]
			}), "Theme")Make("Corner", Toggle, UDim.new(0.5, 0))
			
			local WaitClick
			local function SetToggle(Val)
				if WaitClick then return end
				
				WaitClick, Default = true, Val
				SetFlag(Flag, Default)
				Funcs:FireCallback(Callback, Default)
				if Default then
					CreateTween({Toggle, "Position", UDim2.new(1, 0, 0.5), 0.25})
					CreateTween({Toggle, "BackgroundTransparency", 0, 0.25})
					CreateTween({Toggle, "AnchorPoint", Vector2.new(1, 0.5), 0.25, Wait or false})
				else
					CreateTween({Toggle, "Position", UDim2.new(0, 0, 0.5), 0.25})
					CreateTween({Toggle, "BackgroundTransparency", 0.8, 0.25})
					CreateTween({Toggle, "AnchorPoint", Vector2.new(0, 0.5), 0.25, Wait or false})
				end
				WaitClick = false
			end;task.spawn(SetToggle, Default)
			
			Button.Activated:Connect(function()
				SetToggle(not Default)
			end)
			
			local Toggle = {}
			function Toggle:Visible(...) Funcs:ToggleVisible(Button, ...) end
			function Toggle:Destroy() Button:Destroy() end
			function Toggle:Callback(...) Funcs:InsertCallback(Callback, ...)() end
			function Toggle:Set(Val1, Val2)
				if type(Val1) == "string" and type(Val2) == "string" then
					LabelFunc:SetTitle(Val1)
					LabelFunc:SetDesc(Val2)
				elseif type(Val1) == "string" then
					LabelFunc:SetTitle(Val1, false, true)
				elseif type(Val1) == "boolean" then
					if WaitClick and Val2 then
						repeat task.wait() until not WaitClick
					end
					task.spawn(SetToggle, Val1)
				elseif type(Val1) == "function" then
					Callback = Val1
				end
			end
			return Toggle
		end
		function Tab:AddDropdown(Configs)
			local DName = Configs[1] or Configs.Name or Configs.Title or "Dropdown"
			local DDesc = Configs.Desc or Configs.Description or ""
			local DOptions = Configs[2] or Configs.Options or {}
			local OpDefault = Configs[3] or Configs.Default or {}
			local Flag = Configs[5] or Configs.Flag or false
			local DMultiSelect = Configs.MultiSelect or false
			local Callback = Funcs:GetCallback(Configs, 4)
			
			local Button, LabelFunc = ButtonFrame(Container, DName, DDesc, UDim2.new(1, -180))
			
			local SelectedFrame = InsertTheme(Create("Frame", Button, {
				Size = UDim2.new(0, 150, 0, 18),
				Position = UDim2.new(1, -10, 0.5),
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundColor3 = Theme["Color Stroke"]
			}), "Stroke")Make("Corner", SelectedFrame, UDim.new(0, 4))
			
			local ActiveLabel = InsertTheme(Create("TextLabel", SelectedFrame, {
				Size = UDim2.new(0.85, 0, 0.85, 0),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				TextScaled = true,
				TextColor3 = Theme["Color Text"],
				Text = "..."
			}), "Text")
			
			local Arrow = Create("ImageLabel", SelectedFrame, {
				Size = UDim2.new(0, 15, 0, 15),
				Position = UDim2.new(0, -5, 0.5),
				AnchorPoint = Vector2.new(1, 0.5),
				Image = "rbxassetid://10709791523",
				BackgroundTransparency = 1
			})
			
			local NoClickFrame = Create("TextButton", DropdownHolder, {
				Name = "AntiClick",
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				Visible = false,
				Text = ""
			})
			
			local DropFrame = Create("Frame", NoClickFrame, {
				Size = UDim2.new(SelectedFrame.Size.X, 0, 0),
				BackgroundTransparency = 0.1,
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				AnchorPoint = Vector2.new(0, 1),
				Name = "DropdownFrame",
				ClipsDescendants = true,
				Active = true
			})Make("Corner", DropFrame)Make("Stroke", DropFrame)Make("Gradient", DropFrame, {Rotation = 60})
			
			local ScrollFrame = InsertTheme(Create("ScrollingFrame", DropFrame, {
				ScrollBarImageColor3 = Theme["Color Theme"],
				Size = UDim2.new(1, 0, 1, 0),
				ScrollBarThickness = 1.5,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				CanvasSize = UDim2.new(),
				ScrollingDirection = "Y",
				AutomaticCanvasSize = "Y",
				Active = true
			}, {
				Create("UIPadding", {
					PaddingLeft = UDim.new(0, 8),
					PaddingRight = UDim.new(0, 8),
					PaddingTop = UDim.new(0, 5),
					PaddingBottom = UDim.new(0, 5)
				}), Create("UIListLayout", {
					Padding = UDim.new(0, 4)
				})
			}), "ScrollBar")
			
			local ScrollSize, WaitClick = 5
			local function Disable()
				WaitClick = true
				CreateTween({Arrow, "Rotation", 0, 0.2})
				CreateTween({DropFrame, "Size", UDim2.new(0, 152, 0, 0), 0.2, true})
				CreateTween({Arrow, "ImageColor3", Color3.fromRGB(255, 255, 255), 0.2})
				Arrow.Image = "rbxassetid://10709791523"
				NoClickFrame.Visible = false
				WaitClick = false
			end
			
			local function GetFrameSize()
				return UDim2.fromOffset(152, ScrollSize)
			end
			
			local function CalculateSize()
				local Count = 0
				for _,Frame in pairs(ScrollFrame:GetChildren()) do
					if Frame:IsA("Frame") or Frame.Name == "Option" then
						Count = Count + 1
					end
				end
				ScrollSize = (math.clamp(Count, 0, 10) * 25) + 10
				if NoClickFrame.Visible then
					NoClickFrame.Visible = true
					CreateTween({DropFrame, "Size", GetFrameSize(), 0.2, true})
				end
			end
			
			local function Minimize()
				if WaitClick then return end
				WaitClick = true
				if NoClickFrame.Visible then
					Arrow.Image = "rbxassetid://10709791523"
					CreateTween({Arrow, "ImageColor3", Color3.fromRGB(255, 255, 255), 0.2})
					CreateTween({DropFrame, "Size", UDim2.new(0, 152, 0, 0), 0.2, true})
					NoClickFrame.Visible = false
				else
					NoClickFrame.Visible = true
					Arrow.Image = "rbxassetid://10709790948"
					CreateTween({Arrow, "ImageColor3", Theme["Color Theme"], 0.2})
					CreateTween({DropFrame, "Size", GetFrameSize(), 0.2, true})
				end
				WaitClick = false
			end
			
			local function CalculatePos()
				local FramePos = SelectedFrame.AbsolutePosition
				local ScreenSize = ScreenGui.AbsoluteSize
				local ClampX = math.clamp((FramePos.X / UIScale), 0, ScreenSize.X / UIScale - DropFrame.Size.X.Offset)
				local ClampY = math.clamp((FramePos.Y / UIScale) , 0, ScreenSize.Y / UIScale)
				
				local NewPos = UDim2.fromOffset(ClampX, ClampY)
				local AnchorPoint = FramePos.Y > ScreenSize.Y / 1.4 and 1 or ScrollSize > 80 and 0.5 or 0
				DropFrame.AnchorPoint = Vector2.new(0, AnchorPoint)
				CreateTween({DropFrame, "Position", NewPos, 0.1})
			end
			
			local AddNewOptions, GetOptions, AddOption, RemoveOption, Selected, Select do
				local Default = type(OpDefault) ~= "table" and {OpDefault} or OpDefault
				local MultiSelect = DMultiSelect
				local Options = {}
				Selected = MultiSelect and {} or CheckFlag(Flag) and GetFlag(Flag) or Default[1]
				
				if MultiSelect then
					for index, Value in pairs(CheckFlag(Flag) and GetFlag(Flag) or Default) do
						if type(index) == "string" and (DOptions[index] or table.find(DOptions, index)) then
							Selected[index] = Value
						elseif DOptions[Value] then
							Selected[Value] = true
						end
					end
				end
				
				local function CallbackSelected()
					SetFlag(Flag, MultiSelect and Selected or tostring(Selected))
					Funcs:FireCallback(Callback, Selected)
				end
				
				local function UpdateLabel()
					if MultiSelect then
						local list = {}
						for index, Value in pairs(Selected) do
							if Value then
								table.insert(list, index)
							end
						end
						ActiveLabel.Text = #list > 0 and table.concat(list, ", ") or "..."
					else
						ActiveLabel.Text = tostring(Selected or "...")
					end
				end
				
				local function UpdateSelected()
					if MultiSelect then
						for _,v in pairs(Options) do
							local nodes, Stats = v.nodes, v.Stats
							CreateTween({nodes[2], "BackgroundTransparency", Stats and 0 or 0.8, 0.35})
							CreateTween({nodes[2], "Size", Stats and UDim2.fromOffset(4, 12) or UDim2.fromOffset(4, 4), 0.35})
							CreateTween({nodes[3], "TextTransparency", Stats and 0 or 0.4, 0.35})
						end
					else
						for _,v in pairs(Options) do
							local Slt = v.Value == Selected
							local nodes = v.nodes
							CreateTween({nodes[2], "BackgroundTransparency", Slt and 0 or 1, 0.35})
							CreateTween({nodes[2], "Size", Slt and UDim2.fromOffset(4, 14) or UDim2.fromOffset(4, 4), 0.35})
							CreateTween({nodes[3], "TextTransparency", Slt and 0 or 0.4, 0.35})
						end
					end
					UpdateLabel()
				end
				
				Select = function(Option)
					if MultiSelect then
						Option.Stats = not Option.Stats
						Option.LastCB = tick()
						
						Selected[Option.Name] = Option.Stats
						CallbackSelected()
					else
						Option.LastCB = tick()
						
						Selected = Option.Value
						CallbackSelected()
					end
					UpdateSelected()
				end
				
				AddOption = function(index, Value)
					local Name = tostring(type(index) == "string" and index or Value)
					
					if Options[Name] then return end
					Options[Name] = {
						index = index,
						Value = Value,
						Name = Name,
						Stats = false,
						LastCB = 0
					}
					
					if MultiSelect then
						local Stats = Selected[Name]
						Selected[Name] = Stats or false
						Options[Name].Stats = Stats
					end
					
					local Button = Make("Button", ScrollFrame, {
						Name = "Option",
						Size = UDim2.new(1, 0, 0, 21),
						Position = UDim2.new(0, 0, 0.5),
						AnchorPoint = Vector2.new(0, 0.5)
					})Make("Corner", Button, UDim.new(0, 4))
					
					local IsSelected = InsertTheme(Create("Frame", Button, {
						Position = UDim2.new(0, 1, 0.5),
						Size = UDim2.new(0, 4, 0, 4),
						BackgroundColor3 = Theme["Color Theme"],
						BackgroundTransparency = 1,
						AnchorPoint = Vector2.new(0, 0.5)
					}), "Theme")Make("Corner", IsSelected, UDim.new(0.5, 0))
					
					local OptioneName = InsertTheme(Create("TextLabel", Button, {
						Size = UDim2.new(1, 0, 1),
						Position = UDim2.new(0, 10),
						Text = Name,
						TextColor3 = Theme["Color Text"],
						Font = Enum.Font.GothamBold,
						TextXAlignment = "Left",
						BackgroundTransparency = 1,
						TextTransparency = 0.4
					}), "Text")
					
					Button.Activated:Connect(function()
						Select(Options[Name])
					end)
					
					Options[Name].nodes = {Button, IsSelected, OptioneName}
				end
				
				RemoveOption = function(index, Value)
					local Name = tostring(type(index) == "string" and index or Value)
					if Options[Name] then
						if MultiSelect then Selected[Name] = nil else Selected = nil end
						Options[Name].nodes[1]:Destroy()
						table.clear(Options[Name])
						Options[Name] = nil
					end
				end
				
				GetOptions = function()
					return Options
				end
				
				AddNewOptions = function(List, Clear)
					if Clear then
						ForEach(Options, RemoveOption)
					end
					ForEach(List, AddOption)
					CallbackSelected()
					UpdateSelected()
				end
				
				ForEach(DOptions, AddOption)
				CallbackSelected()
				UpdateSelected()
			end
			
			Button.Activated:Connect(Minimize)
			NoClickFrame.MouseButton1Down:Connect(Disable)
			NoClickFrame.MouseButton1Click:Connect(Disable)
			MainFrame:GetPropertyChangedSignal("Visible"):Connect(Disable)
			SelectedFrame:GetPropertyChangedSignal("AbsolutePosition"):Connect(CalculatePos)
			
			Button.Activated:Connect(CalculateSize)
			ScrollFrame.ChildAdded:Connect(CalculateSize)
			ScrollFrame.ChildRemoved:Connect(CalculateSize)
			CalculatePos()
			CalculateSize()
			
			local Dropdown = {}
			function Dropdown:Visible(...) Funcs:ToggleVisible(Button, ...) end
			function Dropdown:Destroy() Button:Destroy() end
			function Dropdown:Callback(...) Funcs:InsertCallback(Callback, ...)(Selected) end
			
			function Dropdown:Add(...)
                local NewOptions = {...}
                local Source = (type(NewOptions[1]) == "table") and NewOptions[1] or NewOptions
                for _, Name in pairs(Source) do AddOption(Name, Name) end
            end
            function Dropdown:Remove(Option)
                for index, Value in pairs(GetOptions()) do
                    if Option == index or Option == Value.Value or (type(Option) == "number" and Value.index == Option) then
                        RemoveOption(Value.index, Value.Value)
                        break
                    end
                end
            end
            function Dropdown:Select(Option)
                for index, Value in pairs(GetOptions()) do
                    if Option == index or Option == Value.Name or (type(Option) == "number" and Value.index == Option) then
                        Select(Value)
                        break
                    end
                end
            end
            function Dropdown:Set(Val1, Clear)
				if type(Val1) == "table" then
					AddNewOptions(Val1, not Clear)
				elseif type(Val1) == "function" then
					Callback = Val1
				end
			end
			return Dropdown
		end

		function Tab:Addsizedropdown()
			return Tab:AddDropdown({
				Name = "اختار حجم الواجهة",
				Options = {"صغيرة", "متوسطة", "كبيرة"},
				Default = "متوسطه",
				Callback = function(Value)
					if Value == "صغيرة" then
						MainFrame.Size = UDim2.fromOffset(450, 300)
					elseif Value == "متوسطة" then
						MainFrame.Size = UDim2.fromOffset(550, 380)
					elseif Value == "كبيرة" then
						MainFrame.Size = UDim2.fromOffset(630, 440)
					end
				end
			})
		end

function Tab:AddSideDropdown()
    return Tab:AddDropdown({
        Name = "مكان قائمة التابات",
        Options = {"يسار", "يمين"},
        Default = "يسار",
        Callback = function(Value)
            if Value == "يسار" then
                MainScroll.Position = UDim2.new(0, 0, 1, 0)
                MainScroll.AnchorPoint = Vector2.new(0, 1)
                
                Containers.Position = UDim2.new(1, 0, 1, 0)
                Containers.AnchorPoint = Vector2.new(1, 1)
            elseif Value == "يمين" then
                MainScroll.Position = UDim2.new(1, 0, 1, 0)
                MainScroll.AnchorPoint = Vector2.new(1, 1)
                
                Containers.Position = UDim2.new(0, 0, 1, 0)
                Containers.AnchorPoint = Vector2.new(0, 1)
            end
        end
    })
end
function Tab:AddInfoPlayer()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local Frame = Instance.new("Frame")
    Frame.Parent = Container
    Frame.Size = UDim2.new(1, -20, 0, 160)
    Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    Frame.BackgroundTransparency = 0.3
    Frame.BorderSizePixel = 0
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 18)

    local Stroke = Instance.new("UIStroke")
    Stroke.Parent = Frame
    Stroke.Thickness = 1.6
    Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    Stroke.Color = Color3.new(1, 1, 1)

    local Gradient = Instance.new("UIGradient")
    Gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Theme["Color Theme"]),
        ColorSequenceKeypoint.new(0.5, Theme["Color Stroke"]),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
    }
    Gradient.Parent = Stroke

    RunService.Heartbeat:Connect(function(dt)
        Gradient.Rotation = (Gradient.Rotation + 80 * dt) % 360
    end)

    local AvatarFrame = Instance.new("Frame")
    AvatarFrame.Parent = Frame
    AvatarFrame.Size = UDim2.new(0, 78, 0, 78)
    AvatarFrame.Position = UDim2.new(0, 16, 0.5, 0)
    AvatarFrame.AnchorPoint = Vector2.new(0, 0.5)
    AvatarFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    AvatarFrame.BackgroundTransparency = 0.3
    AvatarFrame.BorderSizePixel = 0
    Instance.new("UICorner", AvatarFrame).CornerRadius = UDim.new(1, 0)

    local AvatarStroke = Instance.new("UIStroke")
    AvatarStroke.Parent = AvatarFrame
    AvatarStroke.Thickness = 1.2
    AvatarStroke.Color = Theme["Color Theme"]

    local Avatar = Instance.new("ImageLabel")
    Avatar.Parent = AvatarFrame
    Avatar.Size = UDim2.new(1, -6, 1, -6)
    Avatar.Position = UDim2.new(0.5, 0, 0.5, 0)
    Avatar.AnchorPoint = Vector2.new(0.5, 0.5)
    Avatar.BackgroundTransparency = 1
    Instance.new("UICorner", Avatar).CornerRadius = UDim.new(1, 0)
    Avatar.Image = Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size180x180)

    local TextFrame = Instance.new("Frame")
    TextFrame.Parent = Frame
    TextFrame.Position = UDim2.new(0, 110, 0, 12)
    TextFrame.Size = UDim2.new(1, -125, 1, -24)
    TextFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    TextFrame.BackgroundTransparency = 0.3
    TextFrame.BorderSizePixel = 0
    Instance.new("UICorner", TextFrame).CornerRadius = UDim.new(0, 12)

    local TextStroke = Instance.new("UIStroke")
    TextStroke.Parent = TextFrame
    TextStroke.Thickness = 1
    TextStroke.Color = Theme["Color Stroke"]

    local Text = Instance.new("TextLabel")
    Text.Parent = TextFrame
    Text.Size = UDim2.new(1, -16, 1, -16)
    Text.Position = UDim2.new(0.5, 0, 0.5, 0)
    Text.AnchorPoint = Vector2.new(0.5, 0.5)
    Text.BackgroundTransparency = 1
    Text.TextWrapped = true
    Text.TextXAlignment = Enum.TextXAlignment.Center
    Text.TextYAlignment = Enum.TextYAlignment.Center
    Text.Font = Enum.Font.GothamBold
    Text.TextSize = 13
    Text.LineHeight = 1.1
    Text.TextColor3 = Color3.fromRGB(235, 235, 235)
    Text.ZIndex = 2

    local startTime = os.time()

    RunService.Heartbeat:Connect(function()
        local e = os.time() - startTime
        local h = math.floor(e / 3600)
        local m = math.floor((e % 3600) / 60)
        local s = e % 60
        Text.Text = "Welcome\n" .. LocalPlayer.DisplayName .. "\n@" .. LocalPlayer.Name .. "\nID: " .. LocalPlayer.UserId .. "\n" .. os.date("%d/%m/%Y") .. "\n" .. string.format("%02d:%02d:%02d", h, m, s) .. "\n" .. os.date("%H:%M:%S")
    end)

    local InfoPlayer = {}
    function InfoPlayer:Visible(...)
        Funcs:ToggleVisible(Frame, ...)
    end
    function InfoPlayer:Destroy()
        Frame:Destroy()
    end
    return InfoPlayer
end

function Tab:AddButtonTime(Configs)
    local BDescription = Configs[1] or Configs.Desc or Configs.Description or ""
    local Callback = Funcs:GetCallback(Configs, 2)
    local FButton, LabelFunc = ButtonFrame(Container, BDescription, "00:00:00", UDim2.new(1, -20))
    
    local ButtonIcon = Create("ImageLabel", FButton, {
        Size = UDim2.new(0, 14, 0, 14),
        Position = UDim2.new(1, -10, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundTransparency = 1,
        Image = "rbxassetid://10709791437"
    })
    
    local DefaultIcon = "rbxassetid://95269091947527"
    local ClickIcon = "rbxassetid://95269091947527"
    local Busy = false
    local StartTime = tick()
    
    task.spawn(function()
        while FButton and FButton.Parent do
            local elapsed = tick() - StartTime
            local h = math.floor(elapsed / 3600)
            local m = math.floor((elapsed % 3600) / 60)
            local s = math.floor(elapsed % 60)
            LabelFunc:SetDesc(string.format("%02d:%02d:%02d", h, m, s))
            task.wait(1)
        end
    end)
    
    FButton.Activated:Connect(function()
        if Busy then return end
        Busy = true
        ButtonIcon.Image = ClickIcon
        local startPos = ButtonIcon.Position
        local t = 0
        local c
        c = game:GetService("RunService").RenderStepped:Connect(function(dt)
            t += dt
            local offset = math.sin(t * 40) * 3
            ButtonIcon.Position = startPos + UDim2.new(0, offset, 0, 0)
            if t >= 1 then
                c:Disconnect()
                ButtonIcon.Position = startPos
                ButtonIcon.Image = DefaultIcon
                Busy = false
            end
        end)
        Funcs:FireCallback(Callback)
    end)
    
    local Button = {}
    function Button:Visible(...)
        Funcs:ToggleVisible(FButton, ...)
    end
    function Button:Destroy()
        FButton:Destroy()
    end
    function Button:Callback(...)
        Funcs:InsertCallback(Callback, ...)
    end
    function Button:ResetTime()
        StartTime = tick()
    end
    return Button
end

function Tab:AddButtonFPS(Configs)
    local BDescription = Configs[1] or Configs.Desc or Configs.Description or ""
    local Callback = Funcs:GetCallback(Configs, 2)
    local FButton, LabelFunc = ButtonFrame(Container, BDescription, "FPS: 0", UDim2.new(1, -20))
    
    local ButtonIcon = Create("ImageLabel", FButton, {
        Size = UDim2.new(0, 14, 0, 14),
        Position = UDim2.new(1, -10, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundTransparency = 1,
        Image = "rbxassetid://95967503310967"
    })
    
    local DefaultIcon = "rbxassetid://95269091947527"
    local ClickIcon = "rbxassetid://95269091947527"
    local Busy = false
    local RunService = game:GetService("RunService")
    local FPS = 0
    local LastUpdate = tick()
    local FrameCount = 0
    
    local Connection
    Connection = RunService.Heartbeat:Connect(function()
        if not FButton or not FButton.Parent then
            Connection:Disconnect()
            return
        end
        FrameCount = FrameCount + 1
        local Now = tick()
        if Now - LastUpdate >= 1 then
            FPS = FrameCount
            FrameCount = 0
            LastUpdate = Now
            LabelFunc:SetDesc("FPS: " .. FPS)
        end
    end)
    
    FButton.Activated:Connect(function()
        if Busy then return end
        Busy = true
        ButtonIcon.Image = ClickIcon
        local startPos = ButtonIcon.Position
        local t = 0
        local c
        c = game:GetService("RunService").RenderStepped:Connect(function(dt)
            t += dt
            local offset = math.sin(t * 40) * 3
            ButtonIcon.Position = startPos + UDim2.new(0, offset, 0, 0)
            if t >= 1 then
                c:Disconnect()
                ButtonIcon.Position = startPos
                ButtonIcon.Image = DefaultIcon
                Busy = false
            end
        end)
        Funcs:FireCallback(Callback)
    end)
    
    local Button = {}
    function Button:Visible(...)
        Funcs:ToggleVisible(FButton, ...)
    end
    function Button:Destroy()
        FButton:Destroy()
    end
    function Button:Callback(...)
        Funcs:InsertCallback(Callback, ...)
    end
    return Button
end










		function Tab:AddSlider(Configs)
			local SName = Configs[1] or Configs.Name or Configs.Title or "Slider!"
			local SDesc = Configs.Desc or Configs.Description or ""
			local Min = Configs[2] or Configs.MinValue or Configs.Min or 10
			local Max = Configs[3] or Configs.MaxValue or Configs.Max or 100
			local Increase = Configs[4] or Configs.Increase or 1
			local Callback = Funcs:GetCallback(Configs, 6)
			local Flag = Configs[7] or Configs.Flag or false
			local Default = Configs[5] or Configs.Default or 25
			if CheckFlag(Flag) then Default = GetFlag(Flag) end
			Min, Max = Min / Increase, Max / Increase
			
			local Button, LabelFunc = ButtonFrame(Container, SName, SDesc, UDim2.new(1, -180))
			
			local SliderHolder = Create("TextButton", Button, {
				Size = UDim2.new(0.45, 0, 1),
				Position = UDim2.new(1),
				AnchorPoint = Vector2.new(1, 0),
				AutoButtonColor = false,
				Text = "",
				BackgroundTransparency = 1
			})
			
			local SliderBar = InsertTheme(Create("Frame", SliderHolder, {
				BackgroundColor3 = Theme["Color Stroke"],
				Size = UDim2.new(1, -20, 0, 6),
				Position = UDim2.new(0.5, 0, 0.5),
				AnchorPoint = Vector2.new(0.5, 0.5)
			}), "Stroke")Make("Corner", SliderBar)
			
			local Indicator = InsertTheme(Create("Frame", SliderBar, {
				BackgroundColor3 = Theme["Color Theme"],
				Size = UDim2.fromScale(0.3, 1),
				BorderSizePixel = 0
			}), "Theme")Make("Corner", Indicator)
			
			local SliderIcon = Create("Frame", SliderBar, {
				Size = UDim2.new(0, 6, 0, 12),
				BackgroundColor3 = Color3.fromRGB(220, 220, 220),
				Position = UDim2.fromScale(0.3, 0.5),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 0.2
			})Make("Corner", SliderIcon)
			
			local LabelVal = InsertTheme(Create("TextLabel", SliderHolder, {
				Size = UDim2.new(0, 14, 0, 14),
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(0, 0, 0.5),
				BackgroundTransparency = 1,
				TextColor3 = Theme["Color Text"],
				Font = Enum.Font.FredokaOne,
				TextSize = 12
			}), "Text")
			
			local UIScale = Create("UIScale", LabelVal)
			
			local BaseMousePos = Create("Frame", SliderBar, {
				Position = UDim2.new(0, 0, 0.5, 0),
				Visible = false
			})
			
			local function UpdateLabel(NewValue)
				local Number = tonumber(NewValue * Increase)
				Number = math.floor(Number * 100) / 100
				
				Default, LabelVal.Text = Number, tostring(Number)
				Funcs:FireCallback(Callback, Default)
			end
			
			local function ControlPos()
				local MousePos = Player:GetMouse()
				local APos = MousePos.X - BaseMousePos.AbsolutePosition.X
				local ConfigureDpiPos = APos / SliderBar.AbsoluteSize.X
				
				SliderIcon.Position = UDim2.new(math.clamp(ConfigureDpiPos, 0, 1), 0, 0.5, 0)
			end
			
			local function UpdateValues()
				Indicator.Size = UDim2.new(SliderIcon.Position.X.Scale, 0, 1, 0)
				local SliderPos = SliderIcon.Position.X.Scale
				local NewValue = math.floor(((SliderPos * Max) / Max) * (Max - Min) + Min)
				UpdateLabel(NewValue)
			end
			
			SliderHolder.MouseButton1Down:Connect(function()
				CreateTween({SliderIcon, "Transparency", 0, 0.3})
				Container.ScrollingEnabled = false
				while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do task.wait()
					ControlPos()
				end
				CreateTween({SliderIcon, "Transparency", 0.2, 0.3})
				Container.ScrollingEnabled = true
				SetFlag(Flag, Default)
			end)
			
			LabelVal:GetPropertyChangedSignal("Text"):Connect(function()
				UIScale.Scale = 0.3
				CreateTween({UIScale, "Scale", 1.2, 0.1})
				CreateTween({LabelVal, "Rotation", math.random(-1, 1) * 5, 0.15, true})
				CreateTween({UIScale, "Scale", 1, 0.2})
				CreateTween({LabelVal, "Rotation", 0, 0.1})
			end)
			
			function SetSlider(NewValue)
				if type(NewValue) ~= "number" then return end
				
				local Min, Max = Min * Increase, Max * Increase
				
				local SliderPos = (NewValue - Min) / (Max - Min)
				
				SetFlag(Flag, NewValue)
				CreateTween({ SliderIcon, "Position", UDim2.fromScale(math.clamp(SliderPos, 0, 1), 0.5), 0.3, true })
			end;SetSlider(Default)
			
			SliderIcon:GetPropertyChangedSignal("Position"):Connect(UpdateValues)UpdateValues()
			
			local Slider = {}
			function Slider:Set(NewVal1, NewVal2)
				if NewVal1 and NewVal2 then
					LabelFunc:SetTitle(NewVal1)
					LabelFunc:SetDesc(NewVal2)
				elseif type(NewVal1) == "string" then
					LabelFunc:SetTitle(NewVal1)
				elseif type(NewVal1) == "function" then
					Callback = NewVal1
				elseif type(NewVal1) == "number" then
					SetSlider(NewVal1)
				end
			end
			function Slider:Callback(...) Funcs:InsertCallback(Callback, ...)(tonumber(Default)) end
			function Slider:Visible(...) Funcs:ToggleVisible(Button, ...) end
			function Slider:Destroy() Button:Destroy() end
			return Slider
		end

		
		
		
		
		
		
		
		
		
		function Tab:AddTextBox(Configs)
			local TName = Configs[1] or Configs.Name or Configs.Title or "Text Box"
			local TDesc = Configs.Desc or Configs.Description or ""
			local TDefault = Configs[2] or Configs.Default or ""
			local TPlaceholderText = Configs[5] or Configs.PlaceholderText or "Input"
			local TClearText = Configs[3] or Configs.ClearText or false
			local Callback = Funcs:GetCallback(Configs, 4)
			
			if type(TDefault) ~= "string" or TDefault:gsub(" ", ""):len() < 1 then
				TDefault = false
			end
			
			local Button, LabelFunc = ButtonFrame(Container, TName, TDesc, UDim2.new(1, -38))
			
			local SelectedFrame = InsertTheme(Create("Frame", Button, {
				Size = UDim2.new(0, 150, 0, 18),
				Position = UDim2.new(1, -10, 0.5),
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundColor3 = Theme["Color Stroke"]
			}), "Stroke")Make("Corner", SelectedFrame, UDim.new(0, 4))
			
			local TextBoxInput = InsertTheme(Create("TextBox", SelectedFrame, {
				Size = UDim2.new(0.85, 0, 0.85, 0),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				TextScaled = true,
				TextColor3 = Theme["Color Text"],
				ClearTextOnFocus = TClearText,
				PlaceholderText = TPlaceholderText,
				Text = ""
			}), "Text")
			
			local Pencil = Create("ImageLabel", SelectedFrame, {
				Size = UDim2.new(0, 12, 0, 12),
				Position = UDim2.new(0, -5, 0.5),
				AnchorPoint = Vector2.new(1, 0.5),
				Image = "rbxassetid://15637081879",
				BackgroundTransparency = 1
			})
			
			local TextBox = {}
			local function Input()
				local Text = TextBoxInput.Text
				if Text:gsub(" ", ""):len() > 0 then
					if TextBox.OnChanging then Text = TextBox.OnChanging(Text) or Text end
					Funcs:FireCallback(Callback, Text)
					TextBoxInput.Text = Text
				end
			end
			
			TextBoxInput.FocusLost:Connect(Input)Input()
			
			TextBoxInput.FocusLost:Connect(function()
				CreateTween({Pencil, "ImageColor3", Color3.fromRGB(255, 255, 255), 0.2})
			end)
			TextBoxInput.Focused:Connect(function()
				CreateTween({Pencil, "ImageColor3", Theme["Color Theme"], 0.2})
			end)
			
			TextBox.OnChanging = false
			function TextBox:Visible(...) Funcs:ToggleVisible(Button, ...) end
			function TextBox:Destroy() Button:Destroy() end
			return TextBox
		end
			
			
			
			
			
			
			
			
		function Tab:AddImageUsers(Configs)

    local Title = Configs.Title or "Users"
    local Background = Configs.Background or ""

    local Image1 = Configs.Image1 or ""
    local Image2 = Configs.Image2 or ""
    local Image3 = Configs.Image3 or ""

    local Copy1 = Configs.Copy1 or ""
    local Copy2 = Configs.Copy2 or ""
    local Copy3 = Configs.Copy3 or ""

    -- الإطار الأساسي بخلفية سوداء
    local Holder = Create("Frame", Container, {
        Size = UDim2.new(1,0,0,220),
        BackgroundColor3 = Color3.fromRGB(0,0,0), -- خلفية سوداء
        BorderColor3 = Color3.fromRGB(255,255,255), -- حواف بيضاء
        BorderSizePixel = 2
    })

    Create("UICorner", Holder, {
        CornerRadius = UDim.new(0,12)
    })

    -- صورة الخلفية
    local BgImage = Create("ImageLabel", Holder, {
        Size = UDim2.new(1,0,0,120),
        BackgroundTransparency = 1,
        Image = Background
    })
    Create("UICorner", BgImage, {
        CornerRadius = UDim.new(0,12)
    })

    local function MakeUser(Pos, Img, CopyText)

        -- الصورة الدائرية للمستخدم
        local Image = Create("ImageLabel", Holder, {
            Size = UDim2.new(0,60,0,60),
            Position = Pos,
            BackgroundTransparency = 1,
            Image = Img
        })

        Create("UICorner", Image, {
            CornerRadius = UDim.new(1,0)
        })

        -- زر النسخ باللون الأسود مع نص أبيض وحواف بيضاء
        local Button = Create("TextButton", Holder, {
            Size = UDim2.new(0,70,0,28),
            Position = UDim2.new(Pos.X.Scale, Pos.X.Offset-5, 0, 150),
            BackgroundColor3 = Color3.fromRGB(0,0,0), -- زر أسود
            Text = "Copy",
            Font = Enum.Font.GothamBold,
            TextSize = 14,
            TextColor3 = Color3.fromRGB(255,255,255), -- نص أبيض
            BorderColor3 = Color3.fromRGB(255,255,255), -- حواف بيضاء
            BorderSizePixel = 1
        })

        Create("UICorner", Button, {
            CornerRadius = UDim.new(0,6)
        })

        Button.MouseButton1Click:Connect(function()
            CopyToClipboard(CopyText)
        end)

    end

    -- إضافة المستخدمين الثلاثة
    MakeUser(UDim2.new(0.2,-30,0,80), Image1, Copy1)
    MakeUser(UDim2.new(0.5,-30,0,80), Image2, Copy2)
    MakeUser(UDim2.new(0.8,-30,0,80), Image3, Copy3)

end
			
			
			
			
			
			
			
			
			
			
			
			function Tab:AddButton(Configs)

    local BName = Configs[1] or Configs.Name or Configs.Title or "Button!"
    local BDescription = Configs.Desc or Configs.Description or ""
    local Callback = Funcs:GetCallback(Configs, 2)


    local IconImage = Configs.Icon or ""
    local IconTransparency = Configs.IconTransparency or 0

    local FButton, LabelFunc = ButtonFrame(Container, BName, BDescription, UDim2.new(1, -20))


    local LeftIcon = Create("ImageLabel", FButton, {
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(0, 8, 0.5),
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundTransparency = 1,
        Image = IconImage,
        ImageTransparency = IconTransparency
    })


    local ButtonIcon = Create("ImageLabel", FButton, {
        Size = UDim2.new(0, 14, 0, 14),
        Position = UDim2.new(1, -10, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundTransparency = 1,
        Image = "rbxassetid://95967503310967"
    })

    local DefaultIcon = "rbxassetid://95269091947527"
    local ClickIcon = "rbxassetid://95269091947527"
    local Busy = false

    FButton.Activated:Connect(function()
        if Busy then return end
        Busy = true
        ButtonIcon.Image = ClickIcon

        task.delay(0.5,function()
            ButtonIcon.Image = DefaultIcon
            Busy = false
        end)

        Funcs:FireCallback(Callback)
    end)

    local Button = {}

    function Button:SetIcon(ImageId)
        LeftIcon.Image = ImageId
    end

    function Button:SetTransparency(Value)
        LeftIcon.ImageTransparency = Value
    end

    function Button:Destroy()
        FButton:Destroy()
    end

    return Button
end
			
			
			
		function Tab:AddMusicPlayer(Configs)
    local Title = Configs[1] or Configs.Name or Configs.Title or "Song"
    local Desc = Configs.Desc or Configs.Description or ""
    local Logo = Configs[2] or Configs.Logo or ""
    local SongId = Configs[3] or Configs.SongId or ""

    local Holder = Create("Frame", Container, {
        Size = UDim2.new(1, 0, 0, 80),
        Name = "Option",
        BackgroundTransparency = 1
    })

    -- الإطار الأساسي
    local FrameHolder = InsertTheme(Create("Frame", Holder, {
        Size = UDim2.new(1, 0, 0, 65),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1),
        BackgroundColor3 = Color3.fromRGB(15, 0, 0) -- أسود مائل للأحمر
    }), "Frame")
    Make("Corner", FrameHolder)

    -- 🔴 الحواف (أحمر متدرج)
    local Stroke = Instance.new("UIStroke")
    Stroke.Thickness = 1.6
    Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    Stroke.Color = Color3.fromRGB(255, 0, 0)
    Stroke.Parent = FrameHolder

    local Gradient = Instance.new("UIGradient")
    Gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 0, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 0, 0))
    }
    Gradient.Parent = Stroke

    -- 🔥 Glow أحمر
    local Glow = Instance.new("ImageLabel")
    Glow.Parent = FrameHolder
    Glow.Size = UDim2.new(1.15, 0, 1.25, 0)
    Glow.Position = UDim2.new(-0.075, 0, -0.125, 0)
    Glow.BackgroundTransparency = 1
    Glow.Image = "rbxassetid://5028857084"
    Glow.ImageColor3 = Color3.fromRGB(255, 0, 0)
    Glow.ImageTransparency = 0.85
    Glow.ZIndex = FrameHolder.ZIndex - 1

    -- الصورة
    local ImageLabel = Create("ImageLabel", FrameHolder, {
        Size = UDim2.new(0, 40, 0, 40),
        Position = UDim2.new(0, 7, 0, 7),
        Image = Logo,
        BackgroundTransparency = 1
    })
    Make("Corner", ImageLabel, UDim.new(1, 0))
    Make("Stroke", ImageLabel)

    -- اسم الأغنية
    local LTitle = InsertTheme(Create("TextLabel", FrameHolder, {
        Size = UDim2.new(1, -60, 0, 15),
        Position = UDim2.new(0, 52, 0, 7),
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(255, 80, 80), -- أحمر فاتح
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        TextSize = 10,
        Text = Title
    }), "Text")

    -- الوصف
    local LDesc = InsertTheme(Create("TextLabel", FrameHolder, {
        Size = UDim2.new(1, -60, 0, 0),
        Position = UDim2.new(0, 52, 0, 22),
        TextWrapped = true,
        AutomaticSize = "Y",
        Font = Enum.Font.Gotham,
        TextColor3 = Color3.fromRGB(220, 220, 220),
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        TextSize = 8,
        Text = Desc
    }), "DarkText")

    -- 🔴 زر التشغيل
    local PlayButton = Create("TextButton", FrameHolder, {
        Size = UDim2.new(0, 60, 0, 20),
        Position = UDim2.new(1, -70, 0, 22),
        Text = "Play",
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundColor3 = Color3.fromRGB(180, 0, 0) -- أحمر
    })
    Make("Corner", PlayButton, UDim.new(0, 5))

    -- الصوت
    local Song = Instance.new("Sound")
    Song.SoundId = "rbxassetid://"..SongId
    Song.Looped = true
    Song.Parent = SoundService

    PlayButton.Activated:Connect(function()
        if Song.IsPlaying then
            Song:Stop()
            PlayButton.Text = "Play"
        else
            Song:Play()
            PlayButton.Text = "Stop"
        end
    end)

    return {
        Destroy = function() Holder:Destroy() end,
        Visible = function(...) Funcs:ToggleVisible(Holder, ...) end
    }
end
			
			
			
			
		function Tab:AddPlayerTracker(Configs)

    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    local PlayerData = {}

    -- إعدادات الحجم
    local MaxPlayers = 28
    local PlayerHeight = 60
    local Padding = 6

    -- الفريم الرئيسي
    local MainFrame = Instance.new("Frame")
    MainFrame.Parent = Container
    MainFrame.BackgroundColor3 = Color3.fromRGB(20, 0, 0)

    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

    local UIList = Instance.new("UIListLayout", MainFrame)
    UIList.Padding = UDim.new(0, Padding)

    -- تحديث الحجم حسب اللاعبين
    local function UpdateSize()
        local count = 0
        for _, _ in pairs(PlayerData) do
            count += 1
        end

        local visibleCount = math.clamp(count, 1, MaxPlayers)
        local newHeight = (visibleCount * PlayerHeight) + (visibleCount * Padding)

        MainFrame.Size = UDim2.new(1, -10, 0, newHeight + 10)
    end

    -- فورمات الوقت
    local function FormatTime(sec)
        local h = math.floor(sec / 3600)
        local m = math.floor((sec % 3600) / 60)
        local s = sec % 60
        return string.format("%02d:%02d:%02d", h, m, s)
    end

    -- إنشاء UI لاعب
    local function CreatePlayerUI(player)

        if PlayerData[player.UserId] then return end

        PlayerData[player.UserId] = {
            Time = 0,
            Joins = 1,
            Leaves = 0,
            Active = true
        }

        local Data = PlayerData[player.UserId]

        local Frame = Instance.new("Frame")
        Frame.Parent = MainFrame
        Frame.Size = UDim2.new(1, -10, 0, PlayerHeight)
        Frame.BackgroundColor3 = Color3.fromRGB(40, 0, 0)

        Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)

        local Image = Instance.new("ImageLabel")
        Image.Parent = Frame
        Image.Size = UDim2.new(0, 50, 0, 50)
        Image.Position = UDim2.new(0, 5, 0, 5)
        Image.BackgroundTransparency = 1
        Image.Image = "https://www.roblox.com/headshot-thumbnail/image?userId="..player.UserId.."&width=420&height=420&format=png"

        local Name = Instance.new("TextLabel")
        Name.Parent = Frame
        Name.Position = UDim2.new(0, 60, 0, 5)
        Name.Size = UDim2.new(0.5, 0, 0, 20)
        Name.Text = player.Name
        Name.TextColor3 = Color3.fromRGB(255, 80, 80)
        Name.BackgroundTransparency = 1

        local TimeLabel = Instance.new("TextLabel")
        TimeLabel.Parent = Frame
        TimeLabel.Position = UDim2.new(0, 60, 0, 25)
        TimeLabel.Size = UDim2.new(0.5, 0, 0, 20)
        TimeLabel.Text = "00:00:00"
        TimeLabel.TextColor3 = Color3.fromRGB(255,255,255)
        TimeLabel.BackgroundTransparency = 1

        local Info = Instance.new("TextLabel")
        Info.Parent = Frame
        Info.Position = UDim2.new(0.6, 0, 0, 15)
        Info.Size = UDim2.new(0.4, -10, 0, 30)
        Info.BackgroundTransparency = 1
        Info.TextColor3 = Color3.fromRGB(200,200,200)

        -- تحديث الوقت
        task.spawn(function()
            while true do
                task.wait(1)

                if Data.Active then
                    Data.Time += 1
                end

                TimeLabel.Text = FormatTime(Data.Time)
                Info.Text = "دخل: "..Data.Joins.." | خرج: "..Data.Leaves
            end
        end)

        Data.UI = Frame

        -- تحديث الحجم
        UpdateSize()
    end

    -- دخول لاعب
    local function OnPlayerAdded(player)
        if PlayerData[player.UserId] then
            PlayerData[player.UserId].Joins += 1
            PlayerData[player.UserId].Active = true
        else
            CreatePlayerUI(player)
        end

        UpdateSize()
    end

    -- خروج لاعب
    local function OnPlayerRemoving(player)
        if PlayerData[player.UserId] then
            PlayerData[player.UserId].Leaves += 1
            PlayerData[player.UserId].Active = false
        end

        UpdateSize()
    end

    Players.PlayerAdded:Connect(OnPlayerAdded)
    Players.PlayerRemoving:Connect(OnPlayerRemoving)

    for _, player in pairs(Players:GetPlayers()) do
        CreatePlayerUI(player)
    end

end
			
		function Tab:AddPlayerSelector(Configs)
    local Title = Configs.Title or "اختر لاعب"
    local Placeholder = Configs.Placeholder or "اكتب اول 3 احرف..."
    local Callback = Configs.Callback or function() end

    local Players = game:GetService("Players")
    local SelectedPlayer = nil

    -- الإطار الرئيسي (خلفية داكنة حمراء)
    local Holder = Create("Frame", Container, {
        Size = UDim2.new(1,0,0,95),
        BackgroundColor3 = Color3.fromRGB(60,0,0), -- أحمر غامق
        BackgroundTransparency = 0.1
    })
    Make("Corner", Holder, UDim.new(0,12))

    -- صورة اللاعب (حدود أحمر فاتح)
    local Avatar = Create("ImageLabel", Holder, {
        Size = UDim2.new(0,60,0,60),
        Position = UDim2.new(0,10,0.5,-30),
        BackgroundTransparency = 0.2,
        BackgroundColor3 = Color3.fromRGB(180,0,0),
        Image = ""
    })
    Make("Corner", Avatar, UDim.new(0,8))

    -- مربع البحث (أحمر داكن)
    local TextBox = Create("TextBox", Holder, {
        Size = UDim2.new(1,-90,0,35),
        Position = UDim2.new(0,80,0,15),
        PlaceholderText = Placeholder,
        Text = "",
        BackgroundColor3 = Color3.fromRGB(120,0,0), -- أحمر متوسط
        BackgroundTransparency = 0.1,
        TextColor3 = Color3.fromRGB(255,200,200), -- نص أحمر فاتح
        ClearTextOnFocus = false,
        Font = Enum.Font.GothamBold,
        TextSize = 14
    })
    Make("Corner", TextBox, UDim.new(0,8))

    -- نص الاختيار (أحمر فاتح)
    local SelectedLabel = Create("TextLabel", Holder, {
        Size = UDim2.new(1,-90,0,25),
        Position = UDim2.new(0,80,0,55),
        BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(255,150,150), -- نص أحمر فاتح
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        Text = "لم يتم اختيار لاعب"
    })

    --------------------------------------------------

    local function updateAvatar(player)
        local thumbType = Enum.ThumbnailType.HeadShot
        local thumbSize = Enum.ThumbnailSize.Size420x420
        local content = Players:GetUserThumbnailAsync(player.UserId, thumbType, thumbSize)
        Avatar.Image = content
    end

    TextBox:GetPropertyChangedSignal("Text"):Connect(function()
        local text = string.lower(TextBox.Text)

        if #text >= 3 then
            for _,plr in pairs(Players:GetPlayers()) do
                if string.find(string.lower(plr.Name), text, 1, true) then
                    SelectedPlayer = plr
                    updateAvatar(plr)
                    SelectedLabel.Text = "تم اختيار: "..plr.Name
                    Callback(plr)
                    break
                end
            end
        end
    end)

    return Holder
end
			
			
			
			
			
			
	function Tab:AddDiscordInvite(Configs)
    local Title = Configs[1] or Configs.Name or Configs.Title or "Discord"
    local Desc = Configs.Desc or Configs.Description or ""
    local Logo = Configs[2] or Configs.Logo or ""
    local Invite = Configs[3] or Configs.Invite or ""

    local InviteHolder = Create("Frame", Container, {
        Size = UDim2.new(1, 0, 0, 80),
        Name = "Option",
        BackgroundTransparency = 1
    })

    local InviteLabel = Create("TextLabel", InviteHolder, {
        Size = UDim2.new(1, 0, 0, 15),
        Position = UDim2.new(0, 5),
        TextColor3 = Theme["Color Theme"],
        Font = Enum.Font.GothamBold,
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        TextSize = 10,
        Text = Invite
    })

    local FrameHolder = InsertTheme(Create("Frame", InviteHolder, {
        Size = UDim2.new(1, 0, 0, 65),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1),
        BackgroundColor3 = Theme["Color Hub 2"]
    }), "Frame")
    Make("Corner", FrameHolder)

    local Stroke = Instance.new("UIStroke")
    Stroke.Thickness = 1.6
    Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    Stroke.Color = Color3.new(1, 1, 1)
    Stroke.Parent = FrameHolder

    local Gradient = Instance.new("UIGradient")
    Gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Theme["Color Theme"]),
        ColorSequenceKeypoint.new(0.5, Theme["Color Stroke"]),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
    }
    Gradient.Parent = Stroke

    local Glow = Instance.new("ImageLabel")
    Glow.Parent = FrameHolder
    Glow.Size = UDim2.new(1.15, 0, 1.25, 0)
    Glow.Position = UDim2.new(-0.075, 0, -0.125, 0)
    Glow.BackgroundTransparency = 1
    Glow.Image = "rbxassetid://5028857084"
    Glow.ImageColor3 = Theme["Color Theme"]
    Glow.ImageTransparency = 1
    Glow.ZIndex = FrameHolder.ZIndex - 1

    local ImageLabel = Create("ImageLabel", FrameHolder, {
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(0, 7, 0, 7),
        Image = Logo,
        BackgroundTransparency = 1
    })
    Make("Corner", ImageLabel, UDim.new(0, 4))
    Make("Stroke", ImageLabel)

    local LTitle = InsertTheme(Create("TextLabel", FrameHolder, {
        Size = UDim2.new(1, -52, 0, 15),
        Position = UDim2.new(0, 44, 0, 7),
        Font = Enum.Font.GothamBold,
        TextColor3 = Theme["Color Text"],
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        TextSize = 10,
        Text = Title
    }), "Text")

    local LDesc = InsertTheme(Create("TextLabel", FrameHolder, {
        Size = UDim2.new(1, -52, 0, 0),
        Position = UDim2.new(0, 44, 0, 22),
        TextWrapped = true,
        AutomaticSize = "Y",
        Font = Enum.Font.Gotham,
        TextColor3 = Theme["Color Dark Text"],
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        TextSize = 8,
        Text = Desc
    }), "DarkText")

    local JoinButton = Create("TextButton", FrameHolder, {
        Size = UDim2.new(1, -14, 0, 16),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -7),
        Text = "Join",
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundColor3 = Theme["Color Theme"]
    })
    Make("Corner", JoinButton, UDim.new(0, 5))

    local JoinStroke = Instance.new("UIStroke")
    JoinStroke.Parent = JoinButton
    JoinStroke.Thickness = 1.2
    JoinStroke.Color = Theme["Color Stroke"]
    JoinStroke.Transparency = 0.2

    local JoinGradient = Instance.new("UIGradient")
    JoinGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Theme["Color Stroke"]),
        ColorSequenceKeypoint.new(0.5, Theme["Color Theme"]),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
    }
    JoinGradient.Parent = JoinButton

    local Pulse = Instance.new("ImageLabel")
    Pulse.Parent = JoinButton
    Pulse.Size = UDim2.new(1.8, 0, 2.2, 0)
    Pulse.Position = UDim2.new(-0.4, 0, -0.6, 0)
    Pulse.BackgroundTransparency = 1
    Pulse.Image = "rbxassetid://5028857084"
    Pulse.ImageColor3 = Theme["Color Stroke"]
    Pulse.ImageTransparency = 0.6
    Pulse.ZIndex = JoinButton.ZIndex - 1

    local ClickDelay
    JoinButton.Activated:Connect(function()
        CopyToClipboard(Invite)
        if ClickDelay then return end
        ClickDelay = true
        SetProps(JoinButton, {
            Text = "Copied to Clipboard",
            BackgroundColor3 = Color3.fromRGB(90, 90, 90),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
        task.wait(5)
        SetProps(JoinButton, {
            Text = "Join",
            BackgroundColor3 = Theme["Color Theme"],
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
        ClickDelay = false
    end)

    RunService.Heartbeat:Connect(function(dt)
        Gradient.Rotation = (Gradient.Rotation + 80 * dt) % 360
        JoinGradient.Rotation = (JoinGradient.Rotation + 120 * dt) % 360
        Pulse.ImageTransparency = 0.35 + math.sin(tick() * 2) * 0.25
    end)

    local DiscordInvite = {}
    function DiscordInvite:Destroy()
        InviteHolder:Destroy()
    end
    function DiscordInvite:Visible(...)
        Funcs:ToggleVisible(InviteHolder, ...)
    end
    return DiscordInvite
end
return Tab
end
	
	CloseButton.Activated:Connect(Window.CloseBtn)
	MinimizeButton.Activated:Connect(Window.MinimizeBtn)
local function AutoApplyRotatingBorders(Speed)
   Speed = Speed or 80
   
   local function AddBorder(Target, Thickness)
       if Target:FindFirstChildOfClass("UIStroke") then return end
       
       local Stroke = Instance.new("UIStroke")
       Stroke.Parent = Target
       Stroke.Thickness = Thickness or 1.6
       Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
       Stroke.Color = Color3.new(1, 1, 1)
       
       local Gradient = Instance.new("UIGradient")
       Gradient.Color = ColorSequence.new{
           ColorSequenceKeypoint.new(0, Theme["Color Theme"]),
           ColorSequenceKeypoint.new(0.5, Theme["Color Stroke"]),
           ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
       }
       Gradient.Parent = Stroke
       
       RunService.Heartbeat:Connect(function(dt)
           Gradient.Rotation = (Gradient.Rotation + Speed * dt) % 360
       end)
       
       return Stroke
   end
   
   AddBorder(MainFrame, 2)
   
   local function ScanElement(Element)
       if Element:IsA("Frame") or Element:IsA("TextButton") or Element:IsA("ImageButton") then
           local HasCorner = Element:FindFirstChildOfClass("UICorner")
           local HasStroke = Element:FindFirstChildOfClass("UIStroke")
           
           if HasCorner and not HasStroke then
               local Thickness = 1.4
               AddBorder(Element, Thickness)
           end
       end
       
       for _, Child in ipairs(Element:GetChildren()) do
           ScanElement(Child)
       end
   end
   
   ScanElement(MainFrame)
   
   MainFrame.DescendantAdded:Connect(function(NewElement)
       task.wait(0.1)
       if NewElement:IsA("Frame") or NewElement:IsA("TextButton") or NewElement:IsA("ImageButton") then
           if NewElement:FindFirstChildOfClass("UICorner") and not NewElement:FindFirstChildOfClass("UIStroke") then
               AddBorder(NewElement, 1.4)
           end
       end
   end)
end

AutoApplyRotatingBorders(80)

	return Window
end
if success == false or (type(config) == "table" and config.Status == "False") then 
    if game.CoreGui:FindFirstChild("LanguageSelectorHub") then
        game.CoreGui.LanguageSelectorHub:Destroy()
    end
    return 
end


return redzlib