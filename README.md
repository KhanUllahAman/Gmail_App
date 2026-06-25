# Gmail Clone - Flutter App

Screenshot jaisa exact Gmail clone, GetX state management ke saath.

## Project Structure

```
lib/
├── main.dart                        # App entry point
├── controllers/
│   └── email_controller.dart        # GetX controller - fake JSON data + state
├── models/
│   └── email_model.dart             # Email data model
└── views/
    ├── inbox_screen.dart            # Screen 1: Inbox listing (screenshot 1)
    └── email_detail_screen.dart     # Screen 2: Email detail (screenshot 2)
```

## Features

- ✅ Exact Gmail UI - screenshot se match karta hai
- ✅ GetX state management
- ✅ Google Fonts (Roboto - Arial/Helvetica/Sans-serif family)
- ✅ Responsive UI
- ✅ Fake JSON data mapping (7 emails)
- ✅ Faysal Bank email par click karne se detail page open hoga
- ✅ Back navigation
- ✅ Promotions banner
- ✅ Bottom navigation bar
- ✅ Compose FAB button
- ✅ Star icons
- ✅ Avatar circles with initials
- ✅ Reply / Forward / Emoji buttons
- ✅ Social media icons in footer
- ✅ Unsubscribe button
- ✅ Top action bar (delete, mark unread, etc.)

## Setup & Run

```bash
# Dependencies install karein
flutter pub get

# App chalayein
flutter run
```

## Dependencies

```yaml
get: ^4.6.6          # State management
google_fonts: ^6.1.0  # Roboto font
```

## Fake JSON Data

`email_controller.dart` mein `fakeJsonData` list hai jisme 7 emails hain:

1. no-reply - Meezan Mobile Login Alert (Jun 4)
2. **Faysal Bank** - Important Notice (Jun 3) ← Click karne par detail opens
3. noreply - Tasdeeq App new device (May 18)
4. noreply - Tasdeeq OTP (May 18)
5. Telegram - Recovery Code (May 16)
6. ibanking - Bank Alfalah 3D Secure (May 14)
7. Pizza Max - Exclusive offer (May 14)

## Navigation Flow

```
InboxScreen → (Faysal Bank click) → EmailDetailScreen
EmailDetailScreen → (Back button) → InboxScreen
```

## Email Content (Faysal Bank)

Subject: Important Notice: Your Personal Finance Account

> Dear Valued Customer,
> We hope this message finds you well.
> We would like to inform you that your Personal Finance facility has been 
> dismissed due to exceeding the outstanding limit on your account.
> For further details and more information regarding this matter, we kindly 
> request you to contact our helpline at your earliest convenience.
> 📞 Helpline: 111-06-06-06
> Warm Regards, Faysal Bank Limited Customer Services
