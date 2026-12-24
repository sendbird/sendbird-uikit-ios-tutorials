//
//  SampleUsers.swift
//  UIKitTutorials
//

import Foundation
import SendbirdUIKit
import SendbirdChatSDK

/// The test users that the sample offers when you create a channel or invite members.
///
/// The sample does not request the application's user list, so **Allow retrieving user list** can stay off
/// in the Sendbird Dashboard. In production, get the users that a user can chat with from your own server.
enum SampleUsers {
    /// Replace them with the user IDs of test users in your own application. Never put an access token here.
    static let userIds = ["sample-alice", "sample-bob"]

    /// The test users without the current user.
    static var selectable: [SBUUser] {
        userIds
            .filter { $0 != SBUGlobals.currentUser?.userId }
            .map { SBUUser(userId: $0, nickname: $0) }
    }

    /// Makes the screens that create a channel or invite members show the test users. Call it once, before showing a screen.
    static func useInUserSelection() {
        SBUViewControllerSet.CreateChannelViewController = SampleCreateChannelViewController.self
        SBUViewControllerSet.InviteUserViewController = SampleInviteUserViewController.self
    }
}

private class SampleCreateChannelViewController: SBUCreateChannelViewController {
    override func createViewModel(users: [SBUUser]? = nil, type: ChannelCreationType = .group) {
        super.createViewModel(users: users ?? SampleUsers.selectable, type: type)
    }
}

private class SampleInviteUserViewController: SBUInviteUserViewController {
    override func createViewModel(
        channel: BaseChannel? = nil,
        channelURL: String? = nil,
        channelType: ChannelType = .group,
        users: [SBUUser]? = nil
    ) {
        super.createViewModel(
            channel: channel,
            channelURL: channelURL,
            channelType: channelType,
            users: users ?? SampleUsers.selectable
        )
    }
}
