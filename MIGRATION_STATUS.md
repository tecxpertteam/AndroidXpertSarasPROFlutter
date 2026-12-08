# Saras Procurement — Flutter Migration Status

Native source: `android_native/Saras_pro_oct2025_lates/`  
Package: `com.tecxpert.saras_pro` · App name: **Saras Procurement**

---

## Done

| # | Area | Notes |
|---|------|--------|
| 1 | App identity | Package, app name, version `7.5.6+79`, cleartext HTTP |
| 2 | Core architecture | Clean Architecture, Riverpod, Dio, GoRouter, `.env` |
| 3 | Login | Union list, dynamic base URL, device id, session prefs |
| 4 | Splash routing | `LOGIN_STATUS` + `User_APP_Type` |
| 5 | Dashboard menus | Entry / Report / Masters + role visibility + settings flags |
| 6 | DBT Entry (vendor) | Full save/delete/payment-cycle/farmer qty flow |
| 7 | Forgot Password | OTP generate + reset (this pass) |
| 8 | Reset Password | Old/new password (this pass) |
| 9 | Change Language | Persist `PREF_LANGUAGE` en/hi (this pass) |
| 10 | DBT Entry Admin | VLC list + Multiple Screen Admin branch |
| 11 | Approved DBT Entry | Bulk get/edit/submit + day-wise approve |
| 12 | DBT Register | Summary list + skip payment cycle / dates |
| 13 | Purchase-register photo | Camera upload + SaveAttachmentData on DBT save |
| 14 | Day-wise DBT Approve | Reco status + dual confirm + DayWiseDBTApproveData |
| 15 | DBT Register export + monthly | CSV share + `DbtMonthFarmerMilkPurchaseRegister`; summary PDF/XLS → #86 |
| 16 | DBT Vs Reco | Filters + `MPIncentiveEntryVsReco` + CSV export; PDF/XLS → #70 |
| 17 | Farmer Registration | List + add/edit form + masters + IFSC + CSV; list PDF/XLS → #83 |
| 18 | Farmer Collection Report | Dates + MP filter + `MPGetLedger` + rate cols + CSV; PDF/XLS → #71 |
| 19 | DBT Approve Report | Native stub completed via monthly `DbtMonthFarmerMilkPurchaseRegister`; PDF/XLS → #84 |
| 20 | Update DCS Masters | Admin VLC list + edit (`VSPVLCMasterGetData` / `SaveData`) |
| 21 | Jan-Aadhaar Validate / Invalidate | Member OTP verify + unverify (`JanAadhar*` + MP save) |
| 22 | DCS Collection Entry | Manual `DCSEntryActivity` — shift list merge + save (`MilkcollectionDCSMobile*`) |
| 23 | BMC Collection Entry (legacy trip) | `BMC_Collection_Entry` routes + qty/FAT/SNF + FATKG/SNFKG save; kept at `/bmc-collection-entry-legacy` |
| 24 | Farmer Shift Wise Collection | Manual `FarmerShiftWiseCollectionActivity` — active list, fat/snf get, summary, `VLCDATAUPLOADER` save/delete; IoT path → #62 |
| 25 | Product/Medicine Request | List + add/edit/delete (`MCCSaleRequest*` + farmer ALL filter) |
| 26 | Farmer Sale | Same UI as Product/Medicine via `SaleRequestKind`; `MPSale*` register/get/save/delete |
| 27 | Service Request | List + add/edit/delete (`ServiceRequest*`; Type + Remarks) |
| 28 | Cattle Details + Register | Entry save form + report list (`FarmerCattleGetList` / `SaveData`; type F); Register CSV/PDF/XLS → #82 |
| 29 | DCS Demand + Approved Demand | Entry list/add/edit (`GetDCSDemandReport` / `DCSDemandSaveData` / item price) + report (`GetDCSDemandApprovedQTYReport`; CSV); Approved PDF/XLS → #79; Demand list PDF/XLS → #85 |
| 30 | BMC Truck Sheet | Report date + `MilkcollectionBMCDCSGetData` (own BMC / trips / DCS / local sale; CSV); type M; PDF/XLS → #73 |
| 31 | DCS BMC Register | Four modes DCS / DISPATCH / QC / Own BMC FAT-SNF (`MilkcollectionBMCDCSGetRegister*` + OwnBMC + Retesting; CSV); type M; PDF/XLS → #74 |
| 32 | Ledger Report | From + payment-cycle To → `GetVendorCustomerLedger` (+ CSV); vendor when `PREF_SHOW_FARMER`; PDF/XLS → #72 |
| 33 | Society Collection | Date range → `GetLedger` (empty MCCCode; milk type/qty/FAT/SNF/amount; CSV); PDF/XLS → #75 |
| 34 | Farmer Sale Register | From + payment-cycle To → `MPSaleProductStatus` (OP/Receive/Sale/Balance; CSV); distinct from Farmer Sale entry; PDF/XLS → #77 |
| 35 | Product Status | Date range → `MCCSaleRequestProductStatus` (Sale/Request/Balance; CSV); distinct from Farmer Sale Register; PDF/XLS → #78 |
| 36 | Farmer Milk Purchase Register | Type F date range → `FarmerMilkPurchaseRegister` (`Key`+`MPCode` only; daily qty/FAT/SNF/amount; CSV); not DBT monthly; PDF/XLS → #80 |
| 37 | Farmer Cycle Wise Payment | Type F date range → `CyclewiseFarmerMilkPurchaseRegister` (farmer/cycle/qty/FAT/SNF/amount; CSV); PDF/XLS → #81 |
| 38 | Farmer Profile View | Type F read-only → `VSPVLCMasterGetFarmerData` (`PREF_MP_CODE`); not registration `MPMasterGetData` |
| 39 | Transporter BMC Report | Type B date + route → `GetUserBulkRoute` / `GetMultipleBMC` (trips + CSV); distinct from BMC Truck Sheet; PDF/XLS → #76 |
| 40 | Milk Bill Print | From (+ display To) → `GetMilkPurchaseBill` list; tap → `FileUploads/FileDownload` PDF share |
| 41 | DCS Sale Bill Print | From (+ display To) → `GetDCSSaleBill` list; tap → `FileDownload` PDF share |
| 42 | Tanker Testing Report | Type B date range → `GetTankerDetail` (list + CSV); PDF/XLS → #69 |
| 43 | Customer Care | Dashboard menu → `GetCustomerCareDetail` bottom sheet + dial |
| 44 | Active user session + force-update polish | POS `ActiveUserSession` on login; Session Expired → force logout; blocking Play Store dialog |
| 45 | DCS Profile | Dashboard avatar → `VSPVLCMasterGetData` view + photo/`DCSUpdateVendorImage`; AMCU deferred |
| 46 | Dashboard banner carousel | Type V `GetLedgerDashboard` cards (+ Society Collection); others branded placeholders |
| 47 | Notifications inbox | POS `NotificationGetRegister` / `GetData` / `GetAttachment` + marquee; push FCM deferred |
| 48 | Hindi localization | `gen-l10n` en/hi ARB; locale from `PREF_LANGUAGE`; login/dashboard + feature AppBars & shared chrome; auth/password, farmer registration, Jan Aadhaar, purchase-register photo; DCS profile detail fields + map snackbars; common report headers (code/qty/amount/doc no/trip/route, DBT approve qty cards, bill print columns, tanker from-date snackbar) |
| 49 | CameraX flows | `image_picker` camera replaces native `CameraViewActivity` / `NewCameraActivity` at DBT purchase-register photo, Approved DBT, DCS Profile; AMCU camera deferred with AMCU feature; `CAMERA` in AndroidManifest |
| 50 | Terminal Settings | Dashboard menu → weighing scale + milk analyzer baud/parity prefs (`ActivityTerminalSettings`); BLE pairing CTA → #61 |
| 51 | Offline caching | `JsonCacheStore` + unions, customer care, transporter routes, DCS demand item codes; dashboard flags keep last-known prefs; offline banner; native had no first-class offline layer |
| 52 | Track Tanker | `GetTankerLocation` + history list + open in Google Maps (`url_launcher`); 2‑min poll while ignition ON; type B Report menu (native Entity card GONE; no embedded Maps SDK) |
| 53 | CSV headers + niche UI Hindi | All report CSV exporters take `AppLocalizations` via `CsvLabels`; column/meta headers en/hi; niche screens (DBT register/approve/entry, farmer profile, shift summary, service type, customer care Call, empty-state hints) + mapper cases |
| 54 | Track Tanker embedded Maps | `google_maps_flutter` MapView parity with native `TankerTrackingActivity`: marker + blue geodesic polyline while ignition ON, live info overlay, history sheet; external Maps kept via AppBar/card; Android/iOS API key same as native |
| 55 | AMCU on DCS Profile | `ActivityAddAMCU` — `GetAMCUList` / `GetWeighingBrandsList` / `DCSUpdateAMCUImage` + camera upload; milk analyzer + weighing availability/brand/serial/extras; headings via `GetFixedParameter`; entry from DCS Profile |
| 56 | BMC Collection Entry (BMCDCS day sheet) | Manual `CollectionEntryActivity` core — `MilkcollectionBMCDCSGet/Save/PostData` + bulk routes; header/own BMC/loose sale/trips/cluster DCS; Status lock + SampleReceiveNo row lock; gauge/silo #59; PDF #60; IoT deferred |
| 57 | Verify Aadhaar (Face RD) | `AadhaarVerificationActivity` — Verhoeff validate + consent + Face RD intent (`in.gov.uidai.rdservice.face.CAPTURE`) via MethodChannel + Sewadwaar XML auth (`BASE_URL_AADHAAR`); Masters menu enabled for V/F (native card was GONE) |
| 58 | Push FCM (receive-only) | Native `FirebaseMessagingService` parity — `google-services.json` + `firebase_messaging` / local notifications; channel `10463`/`OAP`; data `title`/`msg` + image path; token cached in `PREF_DEVICE_TOKEN` only (native never POSTs); tap → inbox if logged in |
| 59 | BMC gauge / silo | BMCDCS `Apply Gaze` via `GetFixedParameterBMCDCS` → `PREF_GAUGE`; `GetBMCSiloDetail` silo picker + `GetBMCSiloQtyFromGaze` qty fill; save/post includes `Silo_Capacity` / `Gaze_Reading` / `Gaze_Reading_Code` |
| 60 | BMC day-sheet PDF | `CollectionEntryActivity.createPdf` Dispatch Voucher — header + trips (Gaze/Qty/FAT/SNF/Temp) + DCS Collection table; name dialog + `share_plus` PDF share |
| 61 | BLE device pairing | `ActivityConnectionScreen` — scan bonded + BLE (`flutter_blue_plus`), save `PREF_WEIGHT_DEVICE` / `PREF_PRINTER_DEVICE` + adapter flag + type; Terminal Settings Bluetooth CTA; farmer-shift when `PREF_DCS_MILK_COLLECTION_TYPE=1` |
| 62 | IoT live milk collection (BLE) | `ActivityMilkCollectionDashboardBle` MVP — Nordic UART MUX session + live qty/FAT/SNF, tare, `MPSaveData`, shift summary/delete |
| 63 | IoT classic MUX + slip print | `ActivityMilkCollectionDashboard` SPP RFCOMM via MethodChannel — classic MUX live lines + terminal prefs config + tare; classic printer `printSlip` after save (BLE path too); logo bitmap unused in native (text slip only) |
| 64 | IoT field hardening | Shift windows via `GetFixedParameterDCSMilkCollection` + `isShiftStillValid` on save; MUX reconnect dialog; analyzer brands REIL / Fatscan / EKO digit-pack (+ Essae weight already) |
| 65 | RP user VLC list | Type `R` — `ActRPVLCList` / `GetRPVLCList` + payment cycle; splash/login → RP home; row opens DBT Register; logout; zone type `Z` still on generic home |
| 66 | Zone user report | Type `Z` — `ZoneUserReportActivity` Summary + Route-wise (`MilkcollectionBMCDCSGetZoneReport` / `…RouteWise`), AsOnDate, pagination, search, unpost, CSV; splash/login → zone home |
| 67 | VLC Zone List | Type `Z` — `VLCZoneListActivity` / `GetVLCListOfZone`; search; row → DCS Profile (`vlc` query); entry from Zone Report |
| 68 | Zone PDF / Excel | `ZoneUserReportActivity` Summary + Route-wise PDF (`pdf`) + SpreadsheetML `.xls` share + name dialog; CSV kept in export menu |
| 69 | Tanker Testing PDF / Excel | `ActivityTenkerTestingReport` PDF + SpreadsheetML `.xls` share + name dialog; CSV kept in export menu |
| 70 | DBT Vs Reco PDF / Excel | `DBTVsReco` PDF + SpreadsheetML `.xls` (DCS/Zone columns) + name dialog; CSV kept in export menu |
| 71 | Farmer Collection PDF / Excel | `FarmerCollectionReportActivity` PDF + SpreadsheetML `.xls` (optional rate cols) + name dialog; CSV kept in export menu |
| 72 | Ledger Report PDF / Excel | `LedgerActivity` PDF + SpreadsheetML `.xls` (SNo/Doc/Source/Narr/Amount) + name dialog; CSV kept in export menu |
| 73 | BMC Truck Sheet PDF / Excel | `BMCCollectionReportActivity` PDF (trips + DCS + own/local) + SpreadsheetML `.xls` (CSV-aligned; native Excel was commented out); name dialog |
| 74 | DCS BMC Register PDF / Excel | `DCSBMCRegister` PDF + SpreadsheetML `.xls` for DCS / DISPATCH / QC / Own BMC modes; name dialog; CSV kept |
| 75 | Society Collection PDF / Excel | `ActSocietyCollection` PDF + SpreadsheetML `.xls` (Date/Shift/Milk Type/Qty/FAT/SNF/Amount) + name dialog; CSV kept |
| 76 | Transporter BMC PDF / Excel | `TransporterBMC_Collection_ReportActivity` PDF + SpreadsheetML `.xls` (native PDF-only; Excel added); name dialog; CSV kept |
| 77 | Farmer Sale Register PDF / Excel | `FarmerSaleRegister` PDF + SpreadsheetML `.xls` (Item/UOM/OP/Receive/Sale/Balance) + name dialog; CSV kept |
| 78 | Product Status PDF / Excel | `ProductStatusReportActivity` PDF + SpreadsheetML `.xls` (Item/UOM/Sale/Request/Balance) + name dialog; CSV kept |
| 79 | DCS Approved Demand PDF / Excel | `DCSApprovedDemandActivity` PDF + SpreadsheetML `.xls` (Doc/Item/UOM/Qty/Approve/Rate/Amount) + name dialog; CSV kept |
| 80 | Farmer Milk Purchase Register PDF / Excel | `ActivityFarmerMilkPurchaseRegister` PDF + SpreadsheetML `.xls` (Date/Shift/Qty/Avg FAT/SNF/Amount) + name dialog; CSV kept |
| 81 | Farmer Cycle Wise Payment PDF / Excel | `ActivityFarmerCycleWisePayment` PDF + SpreadsheetML `.xls` (Farmer/Cycle/Qty/FAT/SNF/Amount) + name dialog; CSV kept |
| 82 | Cattle Register CSV / PDF / Excel | `ActivityCattleDetailRegister` CSV + PDF + SpreadsheetML `.xls` (Line/Type/Count/Breed/Status) + name dialog |
| 83 | Farmer Registration list PDF / Excel | `FarmerDetailsActivity` list PDF + SpreadsheetML `.xls` (full CSV columns incl. JA bank) + name dialog; CSV kept |
| 84 | DBT Monthly / Approve Report PDF / Excel | `DbtApproveReportActivity` / farmer monthly PDF + SpreadsheetML `.xls` (Farmer/Month/Qty/Amount/Status) + name dialog; CSV kept |
| 85 | DCS Demand list PDF / Excel | `DCSDemadReportActivity` list PDF + SpreadsheetML `.xls` (Doc/Item/UOM/Qty/Rate/Amount/Status) + name dialog; CSV kept |
| 86 | DBT Register summary PDF / Excel | `DBTRegisterActivity` summary PDF + SpreadsheetML `.xls` (DCS/MP/Qty/Amount/bank/status) + name dialog; CSV + monthly kept |
| 87 | Release polish — R/Z routing + dead IoT l10n | Shared `postLoginDestinationFor` + unit tests (V/A/M/F/B/R/Z); remove unused IoT “coming soon” ARB keys |
| 88 | DCS other list (Add DCS) | Native `DCSListActivity` / `GetVLCListOfOthersBMC` picker + AppBar add on DCS Collection Entry; add missing M/E shift rows |
| 89 | BMC day-sheet Submit gate | `GetFixedParameter` (`Android Milk Collection BMC DCS` / `Add Post functionality`) — hide Submit when desc ≠ `1` |
| 90 | BMC day-sheet time + FAT/SNF | `GetFixedParameterBMCDCS` BMC Start/End hours + server time lock; FAT/SNF min/max; today-only date |
| 91 | BMC day-sheet tolerance + local sale | `Tollerance Qty` balance check + own BMC ≥ local sale (×1.028); milk-not-picked allows empty trips |
| 92 | BMC day-sheet save gates | Phone↔server ≤1 min; arrive/dispatch required; Last BMC seal; sample nos 1..n contiguous |
| 93 | BMC tanker list (non-gauge) | `GetAllTankerList` search picker for trip vehicle when Apply Gaze is off |
| 94 | Welcome screen | Native `WelcomeScreenActivity` — splash → welcome → login when logged out; assets + Let’s Go CTA |

---

## Pending — Auth / Login

| Item | Native | Priority |
|------|--------|----------|
| ~~Forgot Password~~ | `ForgotPasswordActivity` | Done |
| ~~Reset Password~~ | `ResetPasswordActivity` | Done |
| ~~Active user session call (`checkActiveUserSession`)~~ | Done — POS `ActiveUserSession` on login + `SessionManager` force-logout | Done |
| ~~Force-update dialog polish / Play Store~~ | Done — blocking dialog + Play Store CTA; login disabled while forced | Done |
| ~~Customer Care bottom sheet~~ | Done — `GetCustomerCareDetail` + dial sheet | Done |
| ~~RP user home (type R)~~ | Done — `ActRPVLCList` / `GetRPVLCList` → DBT Register (#65) |
| ~~Zone user report (type Z)~~ | Done — `ZoneUserReportActivity` Summary/Route-wise + unpost + CSV (#66); VLC zone list (#67); PDF/XLS (#68) |
| ~~VLC Zone List~~ | Done — `VLCZoneListActivity` / `GetVLCListOfZone` → DCS Profile (#67) |
| ~~Zone PDF / Excel~~ | Done — PDF + SpreadsheetML `.xls` share (#68) |

---

## Pending — DBT family

| Item | Native | Priority |
|------|--------|----------|
| ~~DBT Entry Admin~~ (type A) | `DBTEntryAdmin` | Done (core) |
| ~~Approved DBT Entry~~ (`PREF_DESCRIPTION=1`) | `ApprovedDbtEntry` | Done (core + purchase-register photo) |
| ~~Approve DBT Entry~~ / day-wise UI | `DbtApproveActivity` | Done (`PREF_DBT_DCS_APPROVE=1` → day-wise; else bulk approve) |
| ~~DBT Register~~ | `DBTRegisterActivity` | Done (list + CSV + PDF/XLS #86 + farmer monthly) |
| ~~DBT Vs Reco~~ | `DBTVsReco` | Done (core list + CSV + PDF/XLS #70) |
| ~~DBT Approve Report~~ | `DbtApproveReportActivity` | Done (native stub → monthly register API + CSV + PDF/XLS #84; card when `PREF_DBT_DCS_APPROVE=1`) |
| ~~Purchase-register photo upload~~ | Camera + `saveImageData` | Done (vendor + bulk; image_picker) |

---

## Pending — Entry tab modules

| Item | Native |
|------|--------|
| ~~Farmer Shift Wise Collection~~ | Done — manual `FarmerShiftWiseCollectionActivity` (`MPGet*` + `VLCDATAUPLOADER`) |
| ~~BLE device pairing~~ | Done — `ActivityConnectionScreen` scan/save MACs (#61) |
| ~~IoT live milk collection (BLE)~~ | Done — `ActivityMilkCollectionDashboardBle` live MUX + `MPSaveData` (#62) |
| ~~IoT classic MUX + slip print~~ | Done — SPP MethodChannel MUX + `printSlip` (#63) |
| ~~IoT field hardening~~ | Done — shift windows + reconnect + analyzer brands (#64) |
| ~~Product/Medicine Request~~ | Done — `ViewProductMedicineActivity` / `AddProductMedicineActivity` (`MCCSaleRequest*`) |
| ~~Farmer Sale~~ | Done — `ViewSaleActivity` / `SaleRegisterActivity` (`MPSale*`; shared sale-request UI) |
| ~~Service Request~~ | Done — `ViewServiceRequestActivity` / `AddServiceRequestActivity` (`ServiceRequest*`) |
| ~~Cattle Details~~ | Done — `CattleDetailActivity` (`FarmerCattleSaveData`) |
| ~~BMC Collection Entry~~ | Done — BMCDCS day sheet + gauge/silo + PDF + #89–#93 (Submit, time/limits, tolerance, save gates, tanker picker); legacy trip at `/bmc-collection-entry-legacy`; IoT deferred |
| ~~DCS Collection Entry~~ | Done — `DCSEntryActivity` (manual qty/FAT/SNF) + Add DCS / `DCSListActivity` (#88) |
| ~~Track Tanker~~ | Done — `GetTankerLocation` + embedded Maps + external open; type B Report; native Entity card stays GONE for V |
| ~~DCS Demand~~ | Done — `DCSDemadReportActivity` / `AddDCSDemandActivity` (`GetItemCodeList` / `GetItemPrice` / `DCSDemandSaveData`; CSV + PDF/XLS #85) |

---

## Pending — Report tab modules

| Item | Native |
|------|--------|
| ~~Farmer Collection Report~~ | Done — `FarmerCollectionReportActivity` (`MPGetLedger` + rate flag + CSV + PDF/XLS #71) |
| ~~BMC Truck Sheet~~ | Done — `BMCCollectionReportActivity` (`MilkcollectionBMCDCSGetData`; CSV + PDF/XLS #73; type M) |
| ~~DCS BMC Register~~ | Done — `DCSBMCRegister` (DCS / Trip / Retesting / Own BMC; CSV + PDF/XLS #74; type M) |
| ~~Ledger Report~~ | Done — `LedgerActivity` (`GetVendorCustomerLedger` + payment cycle; CSV + PDF/XLS #72) |
| ~~Society Collection~~ | Done — `ActSocietyCollection` (`GetLedger`; CSV + PDF/XLS #75) |
| ~~Farmer Sale Register~~ | Done — `FarmerSaleRegister` (`MPSaleProductStatus` + payment cycle; CSV + PDF/XLS #77) |
| ~~Product Status~~ | Done — `ProductStatusReportActivity` (`MCCSaleRequestProductStatus`; CSV + PDF/XLS #78) |
| ~~DCS Approved Demand~~ | Done — `DCSApprovedDemandActivity` (`GetDCSDemandApprovedQTYReport`; CSV + PDF/XLS #79) |
| ~~Farmer Milk Purchase Register~~ | Done — `ActivityFarmerMilkPurchaseRegister` (`FarmerMilkPurchaseRegister`; CSV + PDF/XLS #80; type F) |
| ~~Farmer Cycle Wise Payment~~ | Done — `ActivityFarmerCycleWisePayment` (`CyclewiseFarmerMilkPurchaseRegister`; CSV + PDF/XLS #81; type F) |
| ~~Cattle Register~~ | Done — `ActivityCattleDetailRegister` (`FarmerCattleGetList`; CSV + PDF/XLS #82) |
| ~~Farmer Profile View~~ | Done — `ActivityFarmerProfile` (`VSPVLCMasterGetFarmerData`; type F read-only) |
| ~~Transporter BMC Report~~ | Done — `TransporterBMC_Collection_ReportActivity` (`GetUserBulkRoute` + `GetMultipleBMC`; CSV + PDF/XLS #76; type B) |
| ~~Milk Bill Print~~ | Done — `BillPrint` (`GetMilkPurchaseBill` + `FileDownload` PDF share) |
| ~~DCS Sale Bill Print~~ | Done — `DCSBillPrintActivity` (`GetDCSSaleBill` + `FileDownload` PDF share) |
| ~~Tanker Testing Report~~ | Done — `ActivityTenkerTestingReport` (`GetTankerDetail`; CSV + PDF/XLS #69; type B) |

---

## Pending — Masters tab modules

| Item | Native |
|------|--------|
| ~~Farmer Registration / Details~~ | Done — `FarmerDetailsActivity` / `FarmerRegisteration` (list + form + masters + IFSC; CSV + PDF/XLS #83) |
| ~~Update DCS Masters~~ | Done — `AdminDCSMasterActivity` / `UpdateDCSActivity` |
| ~~Validate Janaadhaar~~ | Done — `VerifyJanAadhaarActivity` (members + OTP + save) |
| ~~Invalidate Janaadhaar~~ | Done — `ValidInvalidJanAadhar` |
| ~~Verify Aadhaar~~ | Done — Face RD capture + Sewadwaar bio auth (`AadhaarVerificationActivity`) |

---

## Pending — Platform / polish

| Item | Notes |
|------|--------|
| ~~Hindi localization (`values-hi-rIN`)~~ | Done — ARB en/hi + locale provider; login/dashboard, AppBars/common chrome, forms/dialogs, DCS profile + farmer profile fields, shared report column headers; **CSV export headers** localized; validation/API **client** toasts via `localizeAppMessage` + `showSnackBar`; dynamic server error strings still English |
| ~~Notifications inbox~~ | Done — list/detail/attachments (POS); dashboard marquee |
| ~~Push FCM (device token)~~ | Done — receive-only (`google-services.json` + channel `10463`); token cached locally, not POSTed (same as native) |
| ~~Banner carousel on dashboard~~ | Done — type V `GetLedgerDashboard` + branded placeholders (native mipmaps) |
| ~~DCS Profile from dashboard avatar~~ | Done — `DCS_Profile` (`VSPVLCMasterGetData` + `DCSUpdateVendorImage` + AMCU details) |
| ~~CameraX flows~~ | Done — Flutter `image_picker` camera for purchase-register photo, Approved DBT, DCS Profile + AMCU/weighing photos |
| ~~Bluetooth / printer / weighing scale~~ | Done — Terminal Settings + BLE pairing (#61) + BLE MUX (#62) + classic SPP MUX/print (#63) |
| ~~Offline caching~~ | Done — unions + customer care + transporter routes + demand item codes; last-known dashboard flags; offline banner; transactional reports still require network |
| ~~Unit / widget tests for features~~ | Done — visibility (A/M/F/B/V), session expired, locale prefs, date utils, dashboard labels en/hi, ChangeLanguage smoke; post-login R/Z routing (#87) |
| ~~Dead IoT deferred l10n~~ | Done — removed unused `iotLiveCollectionComingSoon` / `classicMuxDeferred` / `iotPrintDeferred` (#87) |

---

## Suggested next order

1. Optional further polish / device QA / Play Store packaging
2. Report/list PDF/XLS export batch complete (#66–#86); release polish #87 done

Update this file as each module lands.
