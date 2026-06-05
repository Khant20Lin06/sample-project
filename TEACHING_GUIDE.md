# Simple Teaching Guide

ဒီ sample project က `lib.zip` ထဲက architecture ကို အပြည့်အစုံမဟုတ်ဘဲ သင်ပေးလို့လွယ်တဲ့ အပိုင်း 4 ခုပဲ ခွဲထုတ်ထားတာပါ။

## 1. Project Structure

ဒီ project မှာ folder ကို 3 ပိုင်းနဲ့ စဉ်းစားရင် အလွယ်ဆုံး နားလည်ပါတယ်။

- `lib/app`
  App စတင်တာ, theme, router, page redirect တွေထားတဲ့နေရာ
- `lib/core`
  project တစ်ခုလုံးသုံးမယ့် shared code တွေထားတဲ့နေရာ
  ဥပမာ `api_constants.dart`, `frappe_api_client.dart`, `secure_storage_service.dart`
- `lib/features`
  feature အလိုက် code ခွဲထားတဲ့နေရာ
  ဒီ sample မှာ `auth` နဲ့ `items` နှစ်ခုပဲရှိတယ်

feature တစ်ခုအတွင်းကို ထပ်ပြီး 3 ပိုင်းခွဲထားတယ်။

- `data`
  server ကို request ပို့တဲ့ code
- `domain`
  model / entity / usecase လို business meaning ရှိတဲ့ code
- `presentation`
  controller, state, page, UI code

## 2. Connect URL Flow

User က app ကိုဖွင့်လိုက်တာနဲ့ အရင်ဆုံး router က `server url သိပြီးသားလား` စစ်တယ်။

- မသိသေးရင် `/setup` page ကိုပို့တယ်
- setup page မှာ user က `https://your-server.com` ထည့်တယ်
- app က `/api/method/ping` ကိုခေါ်ပြီး server အလုပ်လုပ်လား စစ်တယ်
- OK ဖြစ်ရင် URL ကို local storage ထဲ save လုပ်တယ်

ဒီ flow ကိုကြည့်ချင်ရင်:

- [lib/app/router/app_router.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/app/router/app_router.dart)
- [lib/features/auth/presentation/pages/server_setup_page.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/features/auth/presentation/pages/server_setup_page.dart)
- [lib/core/storage/secure_storage_service.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/core/storage/secure_storage_service.dart)

## 3. Login Flow

login flow ကို `4 step` နဲ့ပဲ ရှင်းပြလို့ရတယ်။

1. Login page က username / password ယူတယ်
2. `AuthController` က `LoginUseCase` ကိုခေါ်တယ်
3. `AuthRemoteDataSource` က `/api/method/login` ကို request ပို့တယ်
4. server ပြန်လာတဲ့ cookie ကို save လုပ်ပြီး authenticated state ပြောင်းတယ်

ဒီ flow ကိုကြည့်ချင်ရင်:

- [lib/features/auth/presentation/pages/login_page.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/features/auth/presentation/pages/login_page.dart)
- [lib/features/auth/presentation/controllers/auth_controller.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/features/auth/presentation/controllers/auth_controller.dart)
- [lib/features/auth/data/datasources/auth_remote_ds.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/features/auth/data/datasources/auth_remote_ds.dart)

## 4. CRUD Item Flow

CRUD ကို `List -> Detail -> Form -> Delete` အဖြစ်ပဲ နားလည်ရင်ရပါတယ်။

- list page က item list ကို `/api/resource/Item` ကနေယူတယ်
- detail page က item တစ်ခုချင်း detail ယူတယ်
- form page က create / update တစ်မျိုးတည်း code နဲ့လုပ်တယ်
- delete button က item ကို server ကနေဖျက်တယ်

ဒီ flow ကိုကြည့်ချင်ရင်:

- [lib/features/items/presentation/pages/item_list_page.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/features/items/presentation/pages/item_list_page.dart)
- [lib/features/items/presentation/pages/item_detail_page.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/features/items/presentation/pages/item_detail_page.dart)
- [lib/features/items/presentation/pages/item_form_page.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/features/items/presentation/pages/item_form_page.dart)
- [lib/features/items/presentation/controllers/items_controller.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/features/items/presentation/controllers/items_controller.dart)
- [lib/features/items/data/datasources/item_remote_ds.dart](C:/Users/Admin/OneDrive/Desktop/sample%20project/lib/features/items/data/datasources/item_remote_ds.dart)

## 5. Beginner ကို ဘယ်လိုသင်မလဲ

code မသိသေးတဲ့သူကို တန်းပြီး file အကုန်မပြပါနဲ့။ ဒီအစဉ်နဲ့သင်ရင်ပိုလွယ်ပါတယ်။

1. `Screen` အရင်ပြ
   setup page, login page, item list page ကို run ပြပြီး “ဒီ screen က ဘာလုပ်တာလဲ” ကိုအရင်ရှင်း
2. `Button နှိပ်ရင် ဘာဖြစ်လဲ` ကိုလိုက်ပြ
   ဥပမာ login button နှိပ်ရင် page -> controller -> usecase -> repository -> remote datasource
3. `Server call` ကိုနောက်မှရှင်း
   beginner အတွက် “button နှိပ်ရင် internet request ထွက်သွားတယ်” ဆိုတာအရင်နားလည်ဖို့အရေးကြီးတယ်
4. `Folder structure` ကိုအဆုံးမှာပြန်ချိတ်
   အဲဒီအချိန်ကျမှ data / domain / presentation ကဘာကြောင့်ခွဲထားတာလဲဆိုတာနားလည်လွယ်တယ်

## 6. Teaching Tips

- `One screen, one story` နဲ့သင်ပါ
  တစ်ခါတည်း routes, providers, controllers, datasource အကုန်မရှင်းနဲ့
- `draw flow` လုပ်ပေးပါ
  `UI -> Controller -> DataSource -> API -> Response -> UI` ဆိုပြီး စာရွက်ပေါ်ဆွဲပြ
- `copy and change` exercise ပေးပါ
  `Item` ကိုနားလည်သွားရင် `Customer` feature တစ်ခုသူကိုယ်တိုင်ပြန်ဆောက်ခိုင်း
- `why` ကိုအမြဲပြောပါ
  ဥပမာ “storage service ဘာလို့လိုတာလဲ” ဆိုရင် “app ပိတ်ပြီးပြန်ဖွင့်ရင် url နဲ့ session မပျောက်အောင်” လို့ပဲရှင်း
