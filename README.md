# Saras Procurement (Flutter)

Flutter migration of the native Android app **`com.tecxpert.saras_pro`**  
App name: **Saras Procurement** · Version aligned with native: **7.5.6 (79)**

## Status

| Area | Status |
|------|--------|
| Package / app identity | Done (`com.tecxpert.saras_pro`) |
| Native Login (union + credentials + session prefs) | Done |
| Splash → Login / Dashboard routing | Done |
| Full Dashboard menus (Entry / Report / Masters) | Done (role-based visibility) |
| DBT Entry (vendor flow) | Done |
| Forgot / Reset password | Done |
| Change Language | Done (pref saved) |
| Full pending checklist | See `MIGRATION_STATUS.md` |

Native Android reference: `android_native/Saras_pro_oct2025_lates/`

## Setup

```bash
flutter pub get
dart run build_runner build
flutter run
```

## Login flow (matches native)

1. `GetAPPLocation` from fixed base URL  
2. User selects union → saves `PREF_BASE_URL` as `http://saras.rajasthan.gov.in:{code}/MilkProcurement.asmx/`  
3. Version check + forgot-password flag via `GetFixedParameter`  
4. Multi-login setting check → `CheckLoginDetails` with device identity  
5. Session fields saved to SharedPreferences (same keys as `PrefConstants`)  
6. Navigate by `User_APP_Type` (V/A/M/F/B → Dashboard)

## Environment

See `.env` / `.env.example` for API base URLs and `APP_KEY`.
