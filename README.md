# Sendbird UIKit iOS tutorials

This repository contains the source code for the Sendbird UIKit iOS tutorials.

Each folder contains the source code for the tutorial at the specific stage. The `before` folder contains the source codes you should have before the tutorial. On the other hand, the `after` folder contains the source codes after completing the application.

- [integrate-with-existing-app](https://sendbird.com/docs/chat/uikit/v3/ios/tutorial/integrate-with-existing-app)

## Configure your application

Create or select a test application in the [Sendbird Dashboard](https://dashboard.sendbird.com). In the tutorial project, replace `YOUR_APP_ID` in `UIKitTutorials/AppDelegate.swift` with its App ID.

You don't need to change any security setting. Keep **Access token permission** on **Deny login** and **Allow retrieving user list** off, which are the defaults for new applications. The sample signs in with an access token and offers only its own two test users as chat partners.

### 1. Create two test users

Create `sample-alice` and `sample-bob` with an access token each, in one of these ways. An access token works like a password: keep it out of your code, Git, and chats.

**Sendbird Dashboard** — Select your application in the [Sendbird Dashboard](https://dashboard.sendbird.com), go to **Users**, and click **Create user+**. Enter the user ID and a nickname, select **Issue access token**, and click **Create**. Copy the access token of each user.

**Claude Code or Codex** — With the [Sendbird Client Plugin](https://tools.docs.sendbird.com/plugins/client) and the Sendbird CLI plugin installed, ask:

```text
In test app `YOUR_APP_ID`, create `sample-alice` and `sample-bob`. For existing users, ask before issuing new tokens. Save each access token to a separate private file outside this repository and tell me the paths. Keep tokens out of chat and Git. Leave the code and app settings unchanged.
```

**Sendbird CLI** — Use a verified Sendbird account and [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later. CLI 0.7.0 requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x).

```sh
npm install -g @sendbird/cli@latest
sendbird login
sendbird org list
sendbird app list
```

Replace `YOUR_ORG_ID` and `YOUR_APP_ID` with the IDs from the lists, and run both commands. Each one saves the new user, including the access token, to a new private file.

```sh
sendbird chat user create --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --user-id sample-alice --nickname sample-alice --issue-access-token true --secret-output ~/sample-alice.json --yes
sendbird chat user create --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --user-id sample-bob --nickname sample-bob --issue-access-token true --secret-output ~/sample-bob.json --yes
```

The token is the `access_token` value in each file. Delete the files when you finish testing.

### 2. Sign in

- **integrate-with-existing-app**: Enter `sample-alice` and its access token on the login screen. Tap **Chat with delivery person** to open a channel with `sample-bob`, the ID in `deliveryPersonId` of `OrderStatusViewController.swift`.
- **apply-brand-color**: The user ID is set to `sample-alice` in `AppDelegate.swift`. In Xcode, go to **Product** > **Scheme** > **Edit Scheme** > **Run** > **Arguments**, and add the environment variable `SENDBIRD_ACCESS_TOKEN` with the user's access token as its value. Leave **Shared** off for the scheme so that the token doesn't get into Git, and run the app from Xcode. To start a channel, pick `sample-bob`.

To use other user IDs, change them in `SampleUsers.swift` of the apply-brand-color project.

### In production

Your app gets the access token from your own server. The server checks who the user is and issues the token with the [Platform API](https://sendbird.com/docs/chat/platform-api/v3/user/creating-users/create-a-user). Never put a Platform API token in the app. Get the users that a user can chat with from your server, too.

### If something doesn't work

- **Sign-in fails**: Check that the access token belongs to that user ID and that both are from the application whose App ID you use. A user ID without a token can't sign in while **Access token permission** is **Deny login**.
- **The CLI can't save the token**: `--secret-output` writes only to a new file. Use a path that doesn't exist yet.
- **Creating a channel fails**: Create both test users first. The sample shows their IDs even if they aren't in your application yet.

---

## Related resources

- [Sendbird UIKit iOS documentation](https://sendbird.com/docs/chat/uikit/v3/ios/overview)
- [Sendbird UIKit iOS SDK](https://github.com/sendbird/sendbird-uikit-ios)
