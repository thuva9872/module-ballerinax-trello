// Copyright (c) 2025, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied.  See the License for the
// specific language governing permissions and limitations
// under the License.

import ballerina/http;

service / on new http:Listener(9090) {

    // ─── Actions ──────────────────────────────────────────────

    resource function get actions/[string id]() returns Action {
        return {id: id, 'type: "commentCard"};
    }

    resource function put actions/[string id]() returns Action {
        return {id: id, 'type: "commentCard"};
    }

    resource function delete actions/[string id]() returns Action {
        return {id: id, 'type: "commentCard"};
    }

    resource function get actions/[string id]/board() returns Board {
        return {id: "mock-board-id", name: "Mock Board"};
    }

    resource function get actions/[string id]/card() returns Card {
        return {id: "mock-card-id", name: "Mock Card"};
    }

    resource function get actions/[string id]/list() returns TrelloList {
        return {id: "mock-list-id", name: "Mock List"};
    }

    resource function get actions/[string id]/member() returns Member {
        return {id: "mock-member-id", fullName: "Mock Member"};
    }

    resource function get actions/[string id]/memberCreator() returns Member {
        return {id: "mock-member-id", fullName: "Mock Creator"};
    }

    resource function get actions/[string id]/organization() returns Organization {
        return {id: "mock-org-id", name: "mock_org"};
    }

    resource function put actions/[string id]/text() returns Action {
        return {id: id, 'type: "commentCard"};
    }

    // ─── Action Reactions ─────────────────────────────────────

    resource function get actions/[string idAction]/reactions() returns Emoji[] {
        return [{}];
    }

    resource function post actions/[string idAction]/reactions() returns Emoji {
        return {};
    }

    resource function get actions/[string idAction]/reactions/[string id]() returns Emoji {
        return {};
    }

    resource function delete actions/[string idAction]/reactions/[string id]() returns Emoji {
        return {};
    }

    resource function get actions/[string idAction]/reactionsSummary() returns ReactionsSummary[] {
        return [{}];
    }

    // ─── Batch ────────────────────────────────────────────────

    resource function get batch() returns Card[] {
        return [{id: "mock-card-id", name: "Mock Card"}];
    }

    // ─── Boards ───────────────────────────────────────────────

    resource function get boards/[string id]() returns Board {
        return {
            id: "68539f4be9c2176c10e6a77d",
            name: "Testing",
            desc: "Mock description",
            closed: false,
            idOrganization: "670e109943e32996b82be42f",
            pinned: false,
            url: "https://trello.com/b/" + id,
            shortUrl: "https://trello.com/b/" + id,
            prefs: {},
            labelNames: {}
        };
    }

    resource function put boards/[string id]() returns Board {
        return {id: "68539f4be9c2176c10e6a77d", name: "Updated Board"};
    }

    resource function delete boards/[string id]() {
    }

    resource function post boards() returns Board {
        return {id: "new-board-id", name: "New Board"};
    }

    resource function get boards/[string id]/[string 'field]() returns Board {
        return {id: "68539f4be9c2176c10e6a77d", name: "Testing"};
    }

    resource function get boards/[string boardId]/actions() returns Action[] {
        return [{id: "mock-action-id", 'type: "createBoard"}];
    }

    resource function get boards/[string boardId]/boardStars() returns BoardStars[] {
        return [{id: "mock-star-id", idBoard: boardId}];
    }

    resource function get boards/[string id]/cards() returns Card[] {
        return [{id: "mock-card-id", name: "Mock Card"}];
    }

    resource function get boards/[string id]/cards/[string filter]() returns Card[] {
        return [{id: "mock-card-id", name: "Mock Card"}];
    }

    resource function get boards/[string id]/checklists() returns Checklist[] {
        return [{id: "mock-checklist-id"}];
    }

    resource function get boards/[string id]/customFields() returns CustomField[] {
        return [{id: "mock-cf-id", 'type: "text"}];
    }

    resource function get boards/[string id]/labels() returns Label[] {
        return [{id: "mock-label-id", name: "Bug", color: "red"}];
    }

    resource function post boards/[string id]/labels() returns Label {
        return {id: "new-label-id", name: "New Label", color: "blue"};
    }

    resource function get boards/[string id]/lists() returns TrelloList[] {
        return [{id: "mock-list-id", name: "To Do", idBoard: id}];
    }

    resource function post boards/[string id]/lists() returns TrelloList {
        return {id: "new-list-id", name: "New List", idBoard: id};
    }

    resource function get boards/[string id]/lists/[string filter]() returns TrelloList[] {
        return [{id: "mock-list-id", name: "To Do", idBoard: id}];
    }

    resource function get boards/[string id]/members() returns Member[] {
        return [{id: "mock-member-id", fullName: "Mock Member"}];
    }

    resource function put boards/[string id]/members() returns Member[] {
        return [{id: "mock-member-id", fullName: "Mock Member"}];
    }

    resource function put boards/[string id]/members/[string idMember]() returns Member {
        return {id: idMember, fullName: "Mock Member"};
    }

    resource function delete boards/[string id]/members/[string idMember]() returns Member {
        return {id: idMember, fullName: "Mock Member"};
    }

    resource function get boards/[string id]/memberships() returns Memberships[] {
        return [{id: "mock-membership-id", memberType: "normal"}];
    }

    resource function put boards/[string id]/memberships/[string idMembership]() returns Memberships[] {
        return [{id: idMembership, memberType: "admin"}];
    }

    resource function put boards/[string id]/myPrefs/emailPosition() returns BoardMyPrefs {
        return {showSidebar: true, emailPosition: "bottom"};
    }

    resource function put boards/[string id]/myPrefs/idEmailList() returns BoardMyPrefs {
        return {showSidebar: true, idEmailList: ()};
    }

    resource function put boards/[string id]/myPrefs/showSidebar() returns BoardMyPrefs {
        return {showSidebar: true};
    }

    resource function put boards/[string id]/myPrefs/showSidebarActivity() returns BoardMyPrefs {
        return {showSidebar: true, showSidebarActivity: true};
    }

    resource function put boards/[string id]/myPrefs/showSidebarBoardActions() returns BoardMyPrefs {
        return {showSidebar: true, showSidebarBoardActions: true};
    }

    resource function put boards/[string id]/myPrefs/showSidebarMembers() returns BoardMyPrefs {
        return {showSidebar: true, showSidebarMembers: true};
    }

    resource function post boards/[string id]/calendarKey/generate() returns Board {
        return {id: id, name: "Board"};
    }

    resource function post boards/[string id]/emailKey/generate() returns Board {
        return {id: id, name: "Board"};
    }

    resource function post boards/[string id]/idTags() returns Board {
        return {id: id, name: "Board"};
    }

    resource function post boards/[string id]/markedAsViewed() returns Board {
        return {id: id, name: "Board"};
    }

    resource function get boards/[string id]/boardPlugins() returns Plugin[] {
        return [{id: "mock-plugin-id", name: "Mock Plugin"}];
    }

    resource function post boards/[string id]/boardPlugins() returns Plugin {
        return {id: "mock-plugin-id", name: "Mock Plugin"};
    }

    resource function delete boards/[string id]/boardPlugins/[string idPlugin]() returns Plugin {
        return {id: idPlugin, name: "Mock Plugin"};
    }

    resource function get boards/[string id]/plugins() returns Plugin[] {
        return [{id: "mock-plugin-id", name: "Mock Plugin"}];
    }

    // ─── Cards ────────────────────────────────────────────────

    resource function post cards() returns Card {
        return {
            id: "63c2d4d8f66e6c21e5e37ab7",
            name: "My New Trello Card",
            desc: "A mock card",
            closed: false,
            due: ()
        };
    }

    resource function get cards/[string id]() returns Card {
        return {
            id: id,
            name: "Mock Trello Card",
            desc: "A mock card",
            closed: false,
            idList: "68539f5c1899d49ed12e804e",
            idBoard: "6731e178ded80bd4c6da4665",
            due: ()
        };
    }

    resource function put cards/[string id]() returns Card {
        return {
            id: id,
            name: "Updated Card Name",
            desc: "Mock updated description",
            closed: false,
            due: ()
        };
    }

    resource function delete cards/[string id]() returns Card {
        return {id: id, name: "Deleted Card"};
    }

    resource function get cards/[string id]/actions() returns Action[] {
        return [{id: "mock-action-id", 'type: "commentCard"}];
    }

    resource function get cards/[string id]/attachments() returns Attachment[] {
        return [{id: "mock-attach-id", name: "file.png"}];
    }

    resource function post cards/[string id]/attachments() returns Attachment {
        return {id: "new-attach-id", name: "uploaded.png"};
    }

    resource function get cards/[string id]/attachments/[string idAttachment]() returns Attachment {
        return {id: idAttachment, name: "file.png"};
    }

    resource function delete cards/[string id]/attachments/[string idAttachment]() returns Attachment {
        return {id: idAttachment, name: "file.png"};
    }

    resource function get cards/[string id]/board() returns Board {
        return {id: "mock-board-id", name: "Mock Board"};
    }

    resource function get cards/[string id]/checkItemStates() returns CheckItemState[] {
        return [{idCheckItem: "mock-ci-id", state: "complete"}];
    }

    resource function get cards/[string id]/checklists() returns Checklist[] {
        return [{id: "mock-checklist-id"}];
    }

    resource function post cards/[string id]/checklists() returns Checklist {
        return {id: "new-checklist-id"};
    }

    resource function get cards/[string id]/checkItem/[string idCheckItem]() returns CheckItem {
        return {id: idCheckItem, name: "Check Item", state: "incomplete"};
    }

    resource function put cards/[string id]/checkItem/[string idCheckItem]() returns CheckItem {
        return {id: idCheckItem, name: "Updated Check Item", state: "complete"};
    }

    resource function delete cards/[string id]/checkItem/[string idCheckItem]() returns CheckItem {
        return {id: idCheckItem, name: "Check Item", state: "incomplete"};
    }

    resource function get cards/[string id]/list() returns TrelloList {
        return {id: "mock-list-id", name: "Mock List"};
    }

    resource function get cards/[string id]/members() returns Member[] {
        return [{id: "mock-member-id", fullName: "Mock Member"}];
    }

    resource function get cards/[string id]/membersVoted() returns Member[] {
        return [{id: "mock-member-id", fullName: "Mock Voter"}];
    }

    resource function post cards/[string id]/membersVoted() returns Member {
        return {id: "mock-member-id", fullName: "Mock Voter"};
    }

    resource function delete cards/[string id]/membersVoted/[string idMember]() returns Member {
        return {id: idMember, fullName: "Mock Voter"};
    }

    resource function get cards/[string id]/pluginData() returns PluginData[] {
        return [{id: "mock-pd-id"}];
    }

    resource function get cards/[string id]/stickers() returns Sticker[] {
        return [{id: "mock-sticker-id", image: "star"}];
    }

    resource function post cards/[string id]/stickers() returns Sticker {
        return {id: "new-sticker-id", image: "star"};
    }

    resource function get cards/[string id]/stickers/[string idSticker]() returns Sticker {
        return {id: idSticker, image: "star"};
    }

    resource function put cards/[string id]/stickers/[string idSticker]() returns Sticker {
        return {id: idSticker, image: "heart"};
    }

    resource function delete cards/[string id]/stickers/[string idSticker]() returns Sticker {
        return {id: idSticker, image: "star"};
    }

    resource function put cards/[string id]/actions/[string idAction]/comments() returns Action {
        return {id: idAction, 'type: "commentCard"};
    }

    resource function delete cards/[string id]/actions/[string idAction]/comments() returns Action {
        return {id: idAction, 'type: "commentCard"};
    }

    resource function post cards/[string id]/actions/comments() returns Action {
        return {id: "new-comment-id", 'type: "commentCard"};
    }

    resource function post cards/[string id]/idLabels() returns string[] {
        return ["mock-label-id"];
    }

    resource function post cards/[string id]/idMembers() returns Member[] {
        return [{id: "mock-member-id", fullName: "Mock Member"}];
    }

    resource function post cards/[string id]/labels() returns Label {
        return {id: "new-label-id", name: "New Label", color: "green"};
    }

    resource function post cards/[string id]/markAssociatedNotificationsRead() returns Card {
        return {id: id, name: "Mock Card"};
    }

    resource function delete cards/[string id]/idLabels/[string idLabel]() returns Label {
        return {id: idLabel, name: "Label"};
    }

    resource function delete cards/[string id]/idMembers/[string idMember]() returns Member[] {
        return [{id: idMember, fullName: "Member"}];
    }

    resource function get cards/[string id]/customFieldItems() returns CustomFieldItems[] {
        return [{id: "mock-cfi-id"}];
    }

    resource function put cards/[string idCard]/customField/[string idCustomField]/item() returns Card {
        return {id: idCard, name: "Mock Card"};
    }

    resource function put cards/[string idCard]/customFields() returns CustomField[] {
        return [{id: "mock-cf-id"}];
    }

    resource function put cards/[string idCard]/checklist/[string idChecklist]/checkItem/[string idCheckItem]() returns CheckItem {
        return {id: idCheckItem, name: "Check Item", state: "complete"};
    }

    resource function delete cards/[string id]/checklists/[string idChecklist]() returns Checklist[] {
        return [{id: idChecklist}];
    }

    // ─── Checklists ───────────────────────────────────────────

    resource function post checklists() returns Checklist {
        return {id: "new-checklist-id"};
    }

    resource function get checklists/[string id]() returns Checklist {
        return {id: id};
    }

    resource function put checklists/[string id]() returns Checklist {
        return {id: id};
    }

    resource function delete checklists/[string id]() returns Checklist {
        return {id: id};
    }

    resource function get checklists/[string id]/[string 'field]() returns Checklist {
        return {id: id};
    }

    resource function put checklists/[string id]/[string 'field]() returns Checklist {
        return {id: id};
    }

    resource function get checklists/[string id]/board() returns Board {
        return {id: "mock-board-id", name: "Mock Board"};
    }

    resource function get checklists/[string id]/cards() returns Card[] {
        return [{id: "mock-card-id", name: "Mock Card"}];
    }

    resource function get checklists/[string id]/checkItems() returns CheckItem[] {
        return [{id: "mock-ci-id", name: "Item 1", state: "incomplete"}];
    }

    resource function post checklists/[string id]/checkItems() returns CheckItem {
        return {id: "new-ci-id", name: "New Item", state: "incomplete"};
    }

    resource function get checklists/[string id]/checkItems/[string idCheckItem]() returns CheckItem {
        return {id: idCheckItem, name: "Item 1", state: "incomplete"};
    }

    resource function delete checklists/[string id]/checkItems/[string idCheckItem]() returns CheckItem {
        return {id: idCheckItem, name: "Item 1", state: "incomplete"};
    }

    // ─── Custom Fields ────────────────────────────────────────

    resource function post customFields() returns CustomField {
        return {id: "new-cf-id", 'type: "text"};
    }

    resource function get customFields/[string id]() returns CustomField {
        return {id: id, 'type: "text"};
    }

    resource function put customFields/[string id]() returns CustomField {
        return {id: id, 'type: "text"};
    }

    resource function delete customFields/[string id]() returns CustomField {
        return {id: id, 'type: "text"};
    }

    resource function get customFields/[string id]/options() returns CustomFieldOption[] {
        return [{id: "mock-cfo-id", idCustomField: id}];
    }

    resource function post customFields/[string id]/options() returns CustomFieldOption {
        return {id: "new-cfo-id", idCustomField: id};
    }

    resource function get customFields/[string id]/options/[string idOption]() returns CustomFieldOption {
        return {id: idOption, idCustomField: id};
    }

    resource function delete customFields/[string id]/options/[string idOption]() returns CustomFieldOption {
        return {id: idOption, idCustomField: id};
    }

    // ─── Emoji ────────────────────────────────────────────────

    resource function get emoji() returns Emoji {
        return {};
    }

    // ─── Enterprises ──────────────────────────────────────────

    resource function get enterprises/[string id]() returns Enterprise {
        return {id: id, name: "Mock Enterprise"};
    }

    resource function get enterprises/[string id]/auditlog() returns EnterpriseAuditLog[] {
        return [{}];
    }

    resource function get enterprises/[string id]/admins() returns EnterpriseAdmin[] {
        return [{id: "mock-admin-id", fullName: "Admin"}];
    }

    resource function get enterprises/[string id]/signupUrl() returns InlineResponse200 {
        return {signupUrl: "https://trello.com/signup"};
    }

    resource function get enterprises/[string id]/members/query() returns Membership[] {
        return [{admin: false, licensed: true}];
    }

    resource function get enterprises/[string id]/members() returns Member[] {
        return [{id: "mock-member-id", fullName: "Mock Member"}];
    }

    resource function get enterprises/[string id]/members/[string idMember]() returns Member {
        return {id: idMember, fullName: "Mock Member"};
    }

    resource function get enterprises/[string id]/transferrable/organization/[string idOrg]() returns TransferrableOrganization {
        return {transferrable: true};
    }

    resource function get enterprises/[string id]/transferrable/bulk/[string idOrganizations]() returns Organization[] {
        return [{id: "mock-org-id", name: "mock_org"}];
    }

    resource function put enterprises/[string id]/enterpriseJoinRequest/bulk() returns Enterprise {
        return {id: id, name: "Mock Enterprise"};
    }

    resource function get enterprises/[string id]/claimableOrganizations() returns ClaimableOrganizations {
        return {};
    }

    resource function get enterprises/[string id]/pendingOrganizations() returns PendingOrganizations[] {
        return [];
    }

    resource function post enterprises/[string id]/tokens() returns Token[] {
        return [{id: "mock-token-id"}];
    }

    resource function put enterprises/[string id]/organizations() returns Organization[] {
        return [{id: "mock-org-id", name: "mock_org"}];
    }

    resource function put enterprises/[string id]/members/[string idMember]/licensed() returns Member {
        return {id: idMember, fullName: "Mock Member"};
    }

    resource function put enterprises/[string id]/members/[string idMember]/deactivated() returns Member {
        return {id: idMember, fullName: "Mock Member"};
    }

    resource function put enterprises/[string id]/admins/[string idMember]() returns Member {
        return {id: idMember, fullName: "Mock Admin"};
    }

    resource function delete enterprises/[string id]/admins/[string idMember]() returns Member {
        return {id: idMember, fullName: "Mock Admin"};
    }

    resource function delete enterprises/[string id]/organizations/[string idOrg]() returns Organization {
        return {id: idOrg, name: "mock_org"};
    }

    // ─── Labels ───────────────────────────────────────────────

    resource function post labels() returns Label {
        return {id: "new-label-id", name: "New Label", color: "green"};
    }

    resource function get labels/[string id]() returns Label {
        return {id: id, name: "Bug", color: "red"};
    }

    resource function put labels/[string id]() returns Label {
        return {id: id, name: "Updated Label", color: "blue"};
    }

    resource function delete labels/[string id]() returns Label {
        return {id: id, name: "Deleted Label"};
    }

    resource function put labels/[string id]/[string 'field]() returns Label {
        return {id: id, name: "Updated Label"};
    }

    // ─── Lists ────────────────────────────────────────────────

    resource function get lists/[string id]() returns TrelloList {
        return {id: id, name: "My New Trello List", idBoard: "68539f4be9c2176c10e6a77d", closed: false};
    }

    resource function put lists/[string id]() returns TrelloList {
        return {id: id, name: "Updated List", idBoard: "68539f4be9c2176c10e6a77d"};
    }

    resource function post lists() returns TrelloList {
        return {name: "My New Trello List", idBoard: "68539f4be9c2176c10e6a77d", closed: false};
    }

    resource function post lists/[string id]/archiveAllCards() returns Card[] {
        return [{id: "mock-card-id", name: "Archived Card"}];
    }

    resource function post lists/[string id]/moveAllCards() returns Card[] {
        return [{id: "mock-card-id", name: "Moved Card"}];
    }

    resource function put lists/[string id]/closed() returns TrelloList {
        return {id: id, name: "List", idBoard: "68539f4be9c2176c10e6a77d"};
    }

    resource function put lists/[string id]/idBoard() returns TrelloList {
        return {id: id, name: "List", idBoard: "68539f4be9c2176c10e6a77d"};
    }

    resource function put lists/[string id]/[string 'field]() returns TrelloList {
        return {id: id, name: "Updated List", idBoard: "68539f4be9c2176c10e6a77d"};
    }

    resource function get lists/[string id]/actions() returns Action[] {
        return [{id: "mock-action-id", 'type: "createList"}];
    }

    resource function get lists/[string id]/board() returns Board {
        return {id: "68539f4be9c2176c10e6a77d", name: "Mock Board"};
    }

    resource function get lists/[string id]/cards() returns Card[] {
        return [{id: "mock-card-id", name: "Mock Card"}];
    }

    // ─── Members ──────────────────────────────────────────────

    resource function get members/[string id]() returns Member {
        return {id: "mock-member-id", fullName: "Mock Member", username: "mockmember"};
    }

    resource function put members/[string id]() returns Member {
        return {id: "mock-member-id", fullName: "Updated Member"};
    }

    resource function get members/[string id]/actions() returns Member[] {
        return [{id: "mock-member-id", fullName: "Mock Member"}];
    }

    resource function get members/[string id]/boardBackgrounds() returns BoardBackground[] {
        return [{id: "mock-bg-id", 'type: "default"}];
    }

    resource function post members/[string id]/boardBackgrounds() returns BoardBackground[] {
        return [{id: "new-bg-id", 'type: "custom"}];
    }

    resource function get members/[string id]/boardBackgrounds/[string idBackground]() returns BoardBackground {
        return {id: idBackground, 'type: "default"};
    }

    resource function put members/[string id]/boardBackgrounds/[string idBackground]() returns BoardBackground {
        return {id: idBackground, 'type: "custom"};
    }

    resource function delete members/[string id]/boardBackgrounds/[string idBackground]() returns BoardBackground {
        return {id: idBackground, 'type: "default"};
    }

    resource function get members/[string id]/boardStars() returns BoardStars[] {
        return [{id: "mock-star-id", idBoard: "mock-board-id"}];
    }

    resource function post members/[string id]/boardStars() returns BoardStars[] {
        return [{id: "new-star-id", idBoard: "mock-board-id"}];
    }

    resource function get members/[string id]/boardStars/[string idStar]() returns BoardStars {
        return {id: idStar, idBoard: "mock-board-id"};
    }

    resource function put members/[string id]/boardStars/[string idStar]() returns BoardStars {
        return {id: idStar, idBoard: "mock-board-id"};
    }

    resource function delete members/[string id]/boardStars/[string idStar]() returns BoardStars {
        return {id: idStar, idBoard: "mock-board-id"};
    }

    resource function get members/[string id]/boards() returns Board[] {
        return [{id: "mock-board-id", name: "Mock Board"}];
    }

    resource function get members/[string id]/boardsInvited() returns Board[] {
        return [{id: "mock-board-id", name: "Invited Board"}];
    }

    resource function get members/[string id]/cards() returns Card[] {
        return [{id: "mock-card-id", name: "Mock Card"}];
    }

    resource function get members/[string id]/customBoardBackgrounds() returns BoardBackground[] {
        return [{id: "mock-cbg-id", 'type: "custom"}];
    }

    resource function post members/[string id]/customBoardBackgrounds() returns BoardBackground {
        return {id: "new-cbg-id", 'type: "custom"};
    }

    resource function get members/[string id]/customBoardBackgrounds/[string idBackground]() returns BoardBackground {
        return {id: idBackground, 'type: "custom"};
    }

    resource function put members/[string id]/customBoardBackgrounds/[string idBackground]() returns BoardBackground {
        return {id: idBackground, 'type: "custom"};
    }

    resource function delete members/[string id]/customBoardBackgrounds/[string idBackground]() returns BoardBackground {
        return {id: idBackground, 'type: "custom"};
    }

    resource function get members/[string id]/customEmoji() returns CustomEmoji[] {
        return [{id: "mock-emoji-id", name: "custom_emoji"}];
    }

    resource function post members/[string id]/customEmoji() returns CustomEmoji {
        return {id: "new-emoji-id", name: "new_emoji"};
    }

    resource function get members/[string id]/customEmoji/[string idEmoji]() returns CustomEmoji {
        return {id: idEmoji, name: "custom_emoji"};
    }

    resource function get members/[string id]/customStickers() returns CustomSticker[] {
        return [{id: "mock-sticker-id"}];
    }

    resource function post members/[string id]/customStickers() returns CustomSticker {
        return {id: "new-sticker-id"};
    }

    resource function get members/[string id]/customStickers/[string idSticker]() returns CustomSticker {
        return {id: idSticker};
    }

    resource function delete members/[string id]/customStickers/[string idSticker]() returns CustomSticker {
        return {id: idSticker};
    }

    resource function get members/[string id]/notifications() returns Notification[] {
        return [{id: "mock-notif-id"}];
    }

    resource function get members/[string id]/organizations() returns Organization[] {
        return [{id: "mock-org-id", name: "mock_org"}];
    }

    resource function get members/[string id]/organizationsInvited() returns Organization[] {
        return [{id: "mock-org-id", name: "invited_org"}];
    }

    resource function get members/[string id]/savedSearches() returns SavedSearch[] {
        return [{id: "mock-ss-id", name: "My Search", query: "is:open"}];
    }

    resource function post members/[string id]/savedSearches() returns SavedSearch {
        return {id: "new-ss-id", name: "New Search", query: "is:open"};
    }

    resource function get members/[string id]/savedSearches/[string idSearch]() returns SavedSearch {
        return {id: idSearch, name: "My Search", query: "is:open"};
    }

    resource function put members/[string id]/savedSearches/[string idSearch]() returns SavedSearch {
        return {id: idSearch, name: "Updated Search", query: "is:closed"};
    }

    resource function delete members/[string id]/savedSearches/[string idSearch]() returns SavedSearch {
        return {id: idSearch, name: "My Search", query: "is:open"};
    }

    resource function get members/[string id]/tokens() returns Token[] {
        return [{id: "mock-token-id"}];
    }

    resource function post members/[string id]/avatar() returns Member {
        return {id: id, fullName: "Mock Member"};
    }

    resource function post members/[string id]/oneTimeMessagesDismissed() returns Member {
        return {id: id, fullName: "Mock Member"};
    }

    resource function get members/[string id]/notificationsChannelSettings() returns NotificationChannelSettings[] {
        return [{id: "mock-ncs-id"}];
    }

    resource function put members/[string id]/notificationsChannelSettings() returns NotificationChannelSettings {
        return {id: "mock-ncs-id"};
    }

    resource function get members/[string id]/notificationsChannelSettings/[string channel]() returns NotificationChannelSettings {
        return {id: "mock-ncs-id"};
    }

    resource function put members/[string id]/notificationsChannelSettings/[string channel]() returns NotificationChannelSettings {
        return {id: "mock-ncs-id"};
    }

    resource function put members/[string id]/notificationsChannelSettings/[string channel]/[string blockedKeys]() returns NotificationChannelSettings {
        return {id: "mock-ncs-id"};
    }

    // ─── Notifications ────────────────────────────────────────

    resource function get notifications/[string id]() returns Notification {
        return {id: id};
    }

    resource function put notifications/[string id]() returns Notification {
        return {id: id};
    }

    resource function post notifications/all/read() returns Notification {
        return {id: "mock-notif-id"};
    }

    resource function put notifications/[string id]/unread() returns Notification {
        return {id: id};
    }

    resource function get notifications/[string id]/board() returns Board {
        return {id: "mock-board-id", name: "Mock Board"};
    }

    resource function get notifications/[string id]/card() returns Card {
        return {id: "mock-card-id", name: "Mock Card"};
    }

    resource function get notifications/[string id]/list() returns TrelloList {
        return {id: "mock-list-id", name: "Mock List"};
    }

    resource function get notifications/[string id]/member() returns Member {
        return {id: "mock-member-id", fullName: "Mock Member"};
    }

    resource function get notifications/[string id]/memberCreator() returns Member {
        return {id: "mock-member-id", fullName: "Mock Creator"};
    }

    resource function get notifications/[string id]/organization() returns Organization {
        return {id: "mock-org-id", name: "mock_org"};
    }

    // ─── Organizations ────────────────────────────────────────

    resource function post organizations() returns Organization {
        return {id: "new-org-id", name: "new_org", displayName: "New Org"};
    }

    resource function get organizations/[string id]() returns Organization {
        return {id: id, name: "mock_org", displayName: "Mock Org"};
    }

    resource function put organizations/[string id]() returns Organization {
        return {id: id, name: "updated_org"};
    }

    resource function delete organizations/[string id]() returns Organization {
        return {id: id, name: "mock_org"};
    }

    resource function get organizations/[string id]/actions() returns Action[] {
        return [{id: "mock-action-id", 'type: "createOrganization"}];
    }

    resource function get organizations/[string id]/boards() returns Board[] {
        return [{id: "mock-board-id", name: "Org Board"}];
    }

    resource function get organizations/[string id]/exports() returns Export[] {
        return [{id: "mock-export-id"}];
    }

    resource function post organizations/[string id]/exports() returns Export {
        return {id: "new-export-id"};
    }

    resource function get organizations/[string id]/members() returns Member[] {
        return [{id: "mock-member-id", fullName: "Org Member"}];
    }

    resource function put organizations/[string id]/members() returns Member[] {
        return [{id: "mock-member-id", fullName: "Org Member"}];
    }

    resource function put organizations/[string id]/members/[string idMember]() returns Member {
        return {id: idMember, fullName: "Updated Member"};
    }

    resource function delete organizations/[string id]/members/[string idMember]() returns Member {
        return {id: idMember, fullName: "Member"};
    }

    resource function put organizations/[string id]/members/[string idMember]/deactivated() returns Member {
        return {id: idMember, fullName: "Member"};
    }

    resource function get organizations/[string id]/memberships() returns Memberships[] {
        return [{id: "mock-ms-id", memberType: "normal"}];
    }

    resource function get organizations/[string id]/memberships/[string idMembership]() returns Memberships {
        return {id: idMembership, memberType: "normal"};
    }

    resource function get organizations/[string id]/pluginData() returns PluginData[] {
        return [{id: "mock-pd-id"}];
    }

    resource function get organizations/[string id]/tags() returns Tag[] {
        return [{id: "mock-tag-id", name: "Tag1"}];
    }

    resource function post organizations/[string id]/tags() returns Tag {
        return {id: "new-tag-id", name: "New Tag"};
    }

    resource function delete organizations/[string id]/tags/[string idTag]() returns Tag {
        return {id: idTag, name: "Tag1"};
    }

    resource function post organizations/[string id]/logo() returns Organization {
        return {id: id, name: "mock_org"};
    }

    resource function delete organizations/[string id]/logo() returns Organization {
        return {id: id, name: "mock_org"};
    }

    resource function delete organizations/[string id]/members/[string idMember]/all() returns Member {
        return {id: idMember, fullName: "Member"};
    }

    resource function delete organizations/[string id]/prefs/associatedDomain() returns Organization {
        return {id: id, name: "mock_org"};
    }

    resource function delete organizations/[string id]/prefs/orgInviteRestrict() returns Organization {
        return {id: id, name: "mock_org"};
    }

    resource function get organizations/[string id]/newBillableGuests/[string idBoard]() returns Member {
        return {id: "mock-member-id", fullName: "Mock Member"};
    }

    // ─── Plugins ──────────────────────────────────────────────

    resource function get plugins/[string id]() returns Plugin {
        return {id: id, name: "Mock Plugin"};
    }

    resource function put plugins/[string id]() returns Plugin {
        return {id: id, name: "Updated Plugin"};
    }

    resource function post plugins/[string idPlugin]/listing() returns PluginListing {
        return {id: "new-listing-id", name: "Listing"};
    }

    resource function get plugins/[string id]/compliance/memberPrivacy() returns Plugin {
        return {id: id, name: "Mock Plugin"};
    }

    resource function put plugins/[string idPlugin]/listings/[string idListing]() returns PluginListing {
        return {id: idListing, name: "Updated Listing"};
    }

    // ─── Search ───────────────────────────────────────────────

    resource function get search() returns InlineResponseItems20014 {
        return {options: {}, boards: [], cards: [], organizations: [], members: []};
    }

    resource function get search/members() returns Member[] {
        return [{id: "mock-member-id", fullName: "Search Result"}];
    }

    // ─── Tokens ───────────────────────────────────────────────

    resource function get tokens/[string token]() returns Token {
        return {id: "mock-token-id", identifier: "Mock Token"};
    }

    resource function delete tokens/[string token]() returns Token {
        return {id: "mock-token-id"};
    }

    resource function get tokens/[string token]/member() returns Member {
        return {id: "mock-member-id", fullName: "Token Member"};
    }

    resource function get tokens/[string token]/webhooks() returns Webhook[] {
        return [{id: "mock-wh-id", active: true, callbackURL: "https://example.com/webhook"}];
    }

    resource function post tokens/[string token]/webhooks() returns Webhook {
        return {id: "new-wh-id", active: true, callbackURL: "https://example.com/webhook"};
    }

    resource function get tokens/[string token]/webhooks/[string idWebhook]() returns Webhook {
        return {id: idWebhook, active: true};
    }

    resource function put tokens/[string token]/webhooks/[string idWebhook]() returns Webhook {
        return {id: idWebhook, active: true};
    }

    resource function delete tokens/[string token]/webhooks/[string idWebhook]() returns Webhook {
        return {id: idWebhook, active: true};
    }

    // ─── Webhooks ─────────────────────────────────────────────

    resource function post webhooks() returns Webhook {
        return {id: "new-webhook-id", active: true, callbackURL: "https://example.com/webhook"};
    }

    resource function get webhooks/[string id]() returns Webhook {
        return {id: id, active: true, callbackURL: "https://example.com/webhook"};
    }

    resource function put webhooks/[string id]() returns Webhook {
        return {id: id, active: false};
    }

    resource function delete webhooks/[string id]() returns Webhook {
        return {id: id, active: true};
    }
}
