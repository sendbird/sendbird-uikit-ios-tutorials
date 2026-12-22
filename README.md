# Sendbird UIKit iOS tutorials

This repository contains the source code for the Sendbird UIKit iOS tutorials.

Each folder contains the source code for the tutorial at the specific stage. The `before` folder contains the source codes you should have before the tutorial. On the other hand, the `after` folder contains the source codes after completing the application.

- [integrate-with-existing-app](https://sendbird.com/docs/chat/uikit/v3/ios/tutorial/integrate-with-existing-app)

## Configure your application

Create or select a test application in the [Sendbird Dashboard](https://dashboard.sendbird.com). In the tutorial project, replace `YOUR_APP_ID` in `UIKitTutorials/AppDelegate.swift` with its App ID.

Guest login and SDK user list queries are **off by default for new applications**. Enable only what you need for the sample, and only in a **test application**. Never enable these settings in production for a sample.

| Feature | Default | When to enable it |
| --- | --- | --- |
| Guest login | Deny login | Select **Read & Write** to sign in with just a user ID and create new users automatically. |
| SDK user list queries | Off | Turn on **Allow retrieving user list** if the sample lists users when creating a channel or inviting members. |

For guest login, use a new user ID or one that has never been issued an access or session token. Users who have been issued a token still need one to sign in.

### Option 1. Use the Sendbird CLI

Use a verified Sendbird account and [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later. CLI 0.7.0 requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x).

```sh
npm install -g @sendbird/cli@latest
sendbird login
sendbird org list
sendbird app list
```

Replace `YOUR_ORG_ID` and `YOUR_APP_ID` below with your organization ID and the same test App ID you used in the sample. Check both IDs before running any command. If an AI assistant is helping, it should explain which settings it needs to change and ask for your approval first.

Run only the commands you need. To preview a change, replace `--yes` with `--dry-run`.

```sh
# Allow sign-in without a token.
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 0 --yes

# Allow the Chat SDK to retrieve the user list.
sendbird app sdk-acl set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --allow-user-list-from-sdk true --yes
```

### Option 2. Use the Sendbird Dashboard

Select the same test application in the [Sendbird Dashboard](https://dashboard.sendbird.com) and go to **Settings > Application > Security**.

- For guest login, select **Read & Write** under **Access token permission** and click **Save**.
- For SDK user list queries, turn on **Allow retrieving user list** under **Access control list** and click **Save**.

### After testing

Restore the settings you changed. To return to the defaults, select **Deny login** and turn off **Allow retrieving user list**, saving each section separately. Or run the corresponding commands for the same test application.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 2 --yes
sendbird app sdk-acl set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --allow-user-list-from-sdk false --yes
```

---

## Related resources

- [Sendbird UIKit iOS documentation](https://sendbird.com/docs/chat/uikit/v3/ios/overview)
- [Sendbird UIKit iOS SDK](https://github.com/sendbird/sendbird-uikit-ios)
