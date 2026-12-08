# Native ↔ Flutter screen parity

Audit of `android_native/Saras_pro_oct2025_lates` vs Flutter routes (`lib/core/routes/`).  
Camera helpers (`CameraViewActivity` / `NewCameraActivity`) use Flutter `image_picker` — not listed as screens.

**Legend:** Mapped = present and wired · Partial = core present, gap noted · Missing = no Flutter screen · N/A = unused in native menus

---

## Summary

| Status | Count |
|--------|------:|
| Mapped | ~57 |
| Partial | 1 (legacy BMC trip unlinked — same as native) |
| Missing (unused native) | 2 |
| Intentional skip | 1 (Verified interstitial) |

**Open gaps to close next (in order):**

1. `VerifiedActivity` interstitial — Flutter verifies in-place (optional UX)
2. Legacy BMC trip entry — route exists, not on menu (same as native)
3. Verify Aadhaar — Flutter shows for V; native Masters card was GONE (intentional extra)

---

## 1. Auth / shell

| # | Native | Flutter | Status | Types |
|---|--------|---------|--------|-------|
| 1 | SplashActivity | SplashScreen `/` | Mapped | all |
| 2 | WelcomeScreenActivity | WelcomeScreen `/welcome` | Mapped (#94) | — |
| 3 | LoginActivity | LoginScreen `/login` | Mapped | all |
| 4 | DashBoardActivity | DashboardScreen `/home` | Mapped | V A M F B |
| 5 | ForgotPasswordActivity | ForgotPasswordScreen | Mapped | — |
| 6 | ResetPasswordActivity | ResetPasswordScreen | Mapped | — |
| 7 | ChangeLanguageActivity | ChangeLanguageScreen | Mapped | — |

**Routing check:** V/A/M/F/B → home · R → RP list · Z → zone · other → unsupported. Tested in `post_login_destination_test.dart`.

---

## 2. Entry

| # | Native | Flutter | Status | Types |
|---|--------|---------|--------|-------|
| 8 | DBTEntryActivity | DbtEntryScreen | Mapped | V |
| 9 | DBTEntryAdmin | DbtEntryAdminScreen | Mapped | A |
| 10 | ApprovedDbtEntry | ApprovedDbtEntryScreen | Mapped | V (flag) |
| 11 | DbtApproveActivity | DbtApproveScreen | Mapped | V (day-wise) |
| 12 | FarmerShiftWiseCollectionActivity | FarmerShiftCollectionScreen | Mapped | V |
| 13 | ActivityConnectionScreen | BleConnectionScreen | Mapped | V |
| 14 | ActivityMilkCollectionDashboardBle | IotMilkCollectionScreen | Mapped | V |
| 15 | ActivityMilkCollectionDashboard | IotMilkCollectionScreen (classic) | Mapped | V |
| 16 | ActivityTerminalSettings | TerminalSettingsScreen | Mapped | V |
| 17 | DCSEntryActivity | DcsCollectionEntryScreen | Mapped (#88 add-DCS) | M |
| 18 | DCSListActivity | DcsOtherListScreen `/dcs-other-list` | Mapped (#88) | M |
| 19 | DCS_Collection_entry | — | N/A unused | — |
| 20 | CollectionEntryActivity | BmcDcsCollectionEntryScreen | Mapped (#89–#93) | M |
| 21 | BMCListActivity | — | N/A unused | — |
| 22 | BMC_Collection_Entry | BmcCollectionEntryScreen (legacy route) | Partial / unlinked | — |
| 23 | ViewProductMedicineActivity | ProductMedicineListScreen | Mapped | V F |
| 24 | AddProductMedicineActivity | ProductMedicineFormScreen | Mapped | V F |
| 25 | ViewSaleActivity | ProductMedicineListScreen (sale) | Mapped | V |
| 26 | SaleRegisterActivity | ProductMedicineFormScreen (sale) | Mapped | V |
| 27 | ViewServiceRequestActivity | ServiceRequestListScreen | Mapped | V F |
| 28 | AddServiceRequestActivity | ServiceRequestFormScreen | Mapped | V F |
| 29 | CattleDetailActivity | CattleDetailScreen | Mapped | F |
| 30 | DCSDemadReportActivity | DcsDemandListScreen | Mapped | V |
| 31 | AddDCSDemandActivity | DcsDemandFormScreen | Mapped | V |

---

## 3. Report

| # | Native | Flutter | Status | Types |
|---|--------|---------|--------|-------|
| 32 | DBTRegisterActivity | DbtRegisterScreen | Mapped | V A F R |
| 33 | DBTVsReco | DbtVsRecoScreen | Mapped | A |
| 34 | DbtApproveReportActivity | DbtFarmerMonthlyScreen (approve title) | Mapped | V |
| 35 | FarmerCollectionReportActivity | FarmerCollectionReportScreen | Mapped | V |
| 36 | BMCCollectionReportActivity | BmcTruckSheetScreen | Mapped | M |
| 37 | DCSBMCRegister | DcsBmcRegisterScreen | Mapped | M |
| 38 | LedgerActivity | LedgerReportScreen | Mapped | V |
| 39 | ActSocietyCollection | SocietyCollectionScreen | Mapped | V |
| 40 | FarmerSaleRegister | FarmerSaleRegisterScreen | Mapped | V |
| 41 | ProductStatusReportActivity | ProductStatusScreen | Mapped | V |
| 42 | DCSApprovedDemandActivity | DcsApprovedDemandScreen | Mapped | V |
| 43 | ActivityFarmerMilkPurchaseRegister | FarmerMilkPurchaseScreen | Mapped | F |
| 44 | ActivityFarmerCycleWisePayment | FarmerCyclePaymentScreen | Mapped | F |
| 45 | ActivityCattleDetailRegister | CattleRegisterScreen | Mapped | F |
| 46 | ActivityFarmerProfile | FarmerProfileScreen | Mapped | F |
| 47 | TransporterBMC_Collection_ReportActivity | TransporterBmcReportScreen | Mapped | B |
| 48 | BillPrint | MilkBillPrintScreen | Mapped | V |
| 49 | DCSBillPrintActivity | DcsSaleBillPrintScreen | Mapped | V |
| 50 | ActivityTenkerTestingReport | TankerTestingScreen | Mapped | B |
| 51 | TankerTrackingActivity | TrackTankerScreen | Mapped | B |

---

## 4. Masters

| # | Native | Flutter | Status | Types |
|---|--------|---------|--------|-------|
| 52 | FarmerDetailsActivity | FarmerListScreen | Mapped | V |
| 53 | FarmerRegisteration | FarmerFormScreen | Mapped | V |
| 54 | AdminDCSMasterActivity | DcsListScreen | Mapped | A |
| 55 | UpdateDCSActivity | DcsEditScreen | Mapped | A |
| 56 | VerifyJanAadhaarActivity | VerifyJanAadhaarScreen | Mapped | V |
| 57 | ValidInvalidJanAadhar | InvalidateJanAadhaarScreen | Mapped | V |
| 58 | AadhaarVerificationActivity | VerifyAadhaarScreen | Mapped | V (Flutter shows; native card GONE) |
| 59 | VerifiedActivity | *(in-place)* | Intentional | — |

---

## 5. Platform

| # | Native | Flutter | Status |
|---|--------|---------|--------|
| 60 | DCS_Profile | DcsProfileScreen | Mapped |
| 61 | ActivityAddAMCU | AmcuDetailsScreen | Mapped |
| 62 | ActNotficationRegister | NotificationListScreen | Mapped |
| 63 | ActNotificationDetail | NotificationDetailScreen | Mapped |

---

## 6. Type-specific homes

| # | Native | Flutter | Status | Type |
|---|--------|---------|--------|------|
| 64 | ActRPVLCList | RpVlcListScreen | Mapped | R |
| 65 | ZoneUserReportActivity | ZoneReportScreen | Mapped | Z |
| 66 | VLCZoneListActivity | VlcZoneListScreen | Mapped | Z |

---

## Tab / menu parity (native DashBoardActivity)

| Type | Tabs | Match |
|------|------|-------|
| V | Entry + Report + Masters | Yes |
| A | Entry + Report + Masters | Yes |
| M | Entry + Report (+ empty Masters) | Yes |
| F | Entry + Report (no Masters) | Yes |
| B | Report only | Yes |
| R / Z | Dedicated homes (no dashboard) | Yes |

---

## Next screen to review

Remaining: intentional Verified interstitial skip, unused native (`DCS_Collection_entry` / `BMCListActivity`), legacy BMC trip unlinked (same as native).

Update this file as each gap closes.
