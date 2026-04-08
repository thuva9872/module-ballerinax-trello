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

import ballerina/test;
import ballerina/log;

configurable boolean isLiveServer = false;
configurable string key = "1234567890abcdef1234567890abcdef";
configurable string token = "abcdef1234567890abcdef1234567890abcdef1234567890abcdef1234567890";

string mockBaseUrl = "http://localhost:9090";
string liveBaseUrl = "https://api.trello.com/1";
string baseUrl = isLiveServer ? liveBaseUrl : mockBaseUrl;

// Mutable test resource IDs — populated by setup() for live tests, defaults for mock
string testBoardID = "mock-board-id";
string testListID = "mock-list-id";
string testCardID = "mock-card-id";
string testActionID = "mock-action-id";
string testChecklistID = "mock-checklist-id";
string testCheckItemID = "mock-ci-id";
string testLabelID = "mock-label-id";
string testMemberID = "mock-member-id";
string testOrgID = "mock-org-id";
string testWebhookID = "mock-webhook-id";
string testNotifID = "mock-notif-id";
string testEnterpriseID = "mock-enterprise-id";
string testCustomFieldID = "mock-cf-id";
string testPluginID = "mock-plugin-id";
string testTokenValue = "mock-token-value";

// Dedicated resources for destructive (delete) tests
string testDeleteCardID = "mock-del-card-id";
string testDeleteActionID = "mock-del-action-id";
string testDeleteChecklistID = "mock-del-checklist-id";
string testDeleteCheckItemID = "mock-del-ci-id";
string testDeleteLabelID = "mock-del-label-id";
string testDeleteCardCheckItemID = "mock-del-card-ci-id";
string testDeleteCardChecklistID = "mock-del-card-cl-id";
string testDeleteCommentID = "mock-del-comment-id";
ApiKeysConfig apiKeyConfig = {key, token};

Client trello = check new (apiKeyConfig, {}, baseUrl);

// ─── Setup & Teardown ────────────────────────────────────

@test:BeforeSuite
function setup() returns error? {
    if isLiveServer {
        log:printInfo("Setting up live test resources...");

        // Create board
        PostBoardsQueries boardQ = {name: "Ballerina Trello Test Board"};
        Board board = check trello->/boards.post({}, boardQ);
        testBoardID = board.id;
        log:printInfo("Created board: " + testBoardID);

        // Create list on the board
        PostListsQueries listQ = {idBoard: testBoardID, name: "Test List"};
        TrelloList list = check trello->/lists.post({}, listQ);
        testListID = list.id ?: "";
        log:printInfo("Created list: " + testListID);

        // Create card on the list
        PostCardsQueries cardQ = {idList: testListID, name: "Test Card"};
        Card card = check trello->/cards.post({}, cardQ);
        testCardID = card.id ?: "";
        log:printInfo("Created card: " + testCardID);

        // Create label on the board
        PostLabelsQueries labelQ = {name: "Test Label", color: "green", idBoard: testBoardID};
        Label label = check trello->/labels.post({}, labelQ);
        testLabelID = label.id ?: "";
        log:printInfo("Created label: " + testLabelID);

        // Create checklist on the card
        PostChecklistsQueries clQ = {idCard: testCardID, name: "Test Checklist"};
        Checklist checklist = check trello->/checklists.post({}, clQ);
        testChecklistID = checklist.id ?: "";
        log:printInfo("Created checklist: " + testChecklistID);

        // Create check item on the checklist
        PostChecklistsIdCheckitemsQueries ciQ = {name: "Test Check Item"};
        CheckItem item = check trello->/checklists/[testChecklistID]/checkItems.post({}, ciQ);
        testCheckItemID = item.id ?: "";
        log:printInfo("Created check item: " + testCheckItemID);

        // Post a comment on the card (creates an action)
        PostCardsIdActionsCommentsQueries commentQ = {text: "Test comment for setup"};
        Action comment = check trello->/cards/[testCardID]/actions/comments.post({}, commentQ);
        testActionID = comment.id ?: "";
        log:printInfo("Created action (comment): " + testActionID);

        // Resolve actual member ID from "me"
        InlineResponse2001 me = check trello->/members/["me"];
        testMemberID = me.id ?: "";
        log:printInfo("Member ID: " + testMemberID);

        // Set token value for token tests
        testTokenValue = token;

        // Get organization ID from the board
        Board boardInfo = check trello->/boards/[testBoardID];
        testOrgID = boardInfo.idOrganization ?: "";
        log:printInfo("Organization ID: " + testOrgID);

        // --- Create dedicated resources for deletion tests ---

        // Card for deletion
        PostCardsQueries delCardQ = {idList: testListID, name: "Card to Delete"};
        Card delCard = check trello->/cards.post({}, delCardQ);
        testDeleteCardID = delCard.id ?: "";
        log:printInfo("Created delete card: " + testDeleteCardID);

        // Comment (action) for deletion
        PostCardsIdActionsCommentsQueries delCommentQ = {text: "Comment to delete"};
        Action delComment = check trello->/cards/[testCardID]/actions/comments.post({}, delCommentQ);
        testDeleteActionID = delComment.id ?: "";
        log:printInfo("Created delete action: " + testDeleteActionID);

        // Label for deletion
        PostLabelsQueries delLabelQ = {name: "Label to Delete", color: "red", idBoard: testBoardID};
        Label delLabel = check trello->/labels.post({}, delLabelQ);
        testDeleteLabelID = delLabel.id ?: "";
        log:printInfo("Created delete label: " + testDeleteLabelID);

        // Checklist for deletion
        PostChecklistsQueries delClQ = {idCard: testCardID, name: "Checklist to Delete"};
        Checklist delChecklist = check trello->/checklists.post({}, delClQ);
        testDeleteChecklistID = delChecklist.id ?: "";
        log:printInfo("Created delete checklist: " + testDeleteChecklistID);

        // Check item for deletion
        PostChecklistsIdCheckitemsQueries delCiQ = {name: "Check Item to Delete"};
        CheckItem delCheckItem = check trello->/checklists/[testChecklistID]/checkItems.post({}, delCiQ);
        testDeleteCheckItemID = delCheckItem.id ?: "";
        log:printInfo("Created delete check item: " + testDeleteCheckItemID);

        // Check item for card API deletion (separate from checklist API deletion)
        PostChecklistsIdCheckitemsQueries delCardCiQ = {name: "Check Item for Card Delete"};
        CheckItem delCardCheckItem = check trello->/checklists/[testChecklistID]/checkItems.post({}, delCardCiQ);
        testDeleteCardCheckItemID = delCardCheckItem.id ?: "";
        log:printInfo("Created card delete check item: " + testDeleteCardCheckItemID);

        // Checklist for card API deletion (separate from checklist API deletion)
        PostChecklistsQueries delCardClQ = {idCard: testCardID, name: "Checklist for Card Delete"};
        Checklist delCardChecklist = check trello->/checklists.post({}, delCardClQ);
        testDeleteCardChecklistID = delCardChecklist.id ?: "";
        log:printInfo("Created card delete checklist: " + testDeleteCardChecklistID);

        // Comment for card comment deletion
        PostCardsIdActionsCommentsQueries delComment2Q = {text: "Comment for card comment delete"};
        Action delComment2 = check trello->/cards/[testCardID]/actions/comments.post({}, delComment2Q);
        testDeleteCommentID = delComment2.id ?: "";
        log:printInfo("Created delete comment: " + testDeleteCommentID);

        log:printInfo("Live test setup complete.");
    }
}

@test:AfterSuite
function cleanup() {
    if isLiveServer {
        log:printInfo("Cleaning up live test resources...");
        // Deleting the board cascades to its lists, cards, labels, checklists
        error? err = trello->/boards/[testBoardID].delete({});
        if err is error {
            log:printWarn("Board cleanup returned an error (board may still be deleted): " + err.message());
        }
        log:printInfo("Deleted board: " + testBoardID);
    }
}

// ─── Actions ──────────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetAction() returns error? {
    Action result = check trello->/actions/[testActionID];
    test:assertNotEquals(result.id, (), "Action ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testUpdateAction() returns error? {
    PutActionsIdQueries queries = {text: "Updated comment"};
    Action result = check trello->/actions/[testActionID].put({}, queries);
    test:assertNotEquals(result.id, (), "Action ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testDeleteAction() returns error? {
    _ = check trello->/actions/[testDeleteActionID].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetActionBoard() returns error? {
    Board result = check trello->/actions/[testActionID]/board;
    test:assertNotEquals(result.id, (), "Board ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetActionCard() returns error? {
    Card result = check trello->/actions/[testActionID]/card;
    test:assertNotEquals(result.id, (), "Card ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetActionList() returns error? {
    TrelloList result = check trello->/actions/[testActionID]/list;
    test:assertNotEquals(result.id, (), "List ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetActionMember() returns error? {
    Member result = check trello->/actions/[testActionID]/member;
    test:assertNotEquals(result.id, (), "Member ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetActionOrganization() returns error? {
    Organization result = check trello->/actions/[testActionID]/organization;
    test:assertNotEquals(result.id, (), "Organization ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testUpdateActionText() returns error? {
    PutActionsIdTextQueries queries = {value: "new text"};
    _ = check trello->/actions/[testActionID]/text.put({}, queries);
}

// ─── Action Reactions ─────────────────────────────────────

@test:Config {groups: ["mock_tests"]}
function testGetActionReactions() returns error? {
    Emoji[] result = check trello->/actions/[testActionID]/reactions;
    test:assertTrue(result.length() > 0, "Should return at least one reaction");
}

@test:Config {groups: ["mock_tests"]}
function testPostActionReaction() returns error? {
    Emoji result = check trello->/actions/[testActionID]/reactions.post({});
}

@test:Config {groups: ["mock_tests"]}
function testGetActionReactionById() returns error? {
    Emoji result = check trello->/actions/[testActionID]/reactions/["mock-reaction-id"];
}

@test:Config {groups: ["mock_tests"]}
function testDeleteActionReaction() returns error? {
    _ = check trello->/actions/[testActionID]/reactions/["mock-reaction-id"].delete({});
}

@test:Config {groups: ["mock_tests"]}
function testGetActionReactionsSummary() returns error? {
    ReactionsSummary[] result = check trello->/actions/[testActionID]/reactionsSummary;
}

// ─── Batch ────────────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetBatch() returns error? {
    GetBatchQueries queries = {urls: string `/boards/${testBoardID}`};
    _ = check trello->/batch({}, queries);
}

// ─── Boards ───────────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetBoardById() returns error? {
    Board result = check trello->/boards/[testBoardID];
    test:assertNotEquals(result.id, (), "Board ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testUpdateBoard() returns error? {
    PutBoardsIdQueries queries = {name: "Updated Board"};
    Board result = check trello->/boards/[testBoardID].put({}, queries);
    test:assertNotEquals(result.id, (), "Board ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteBoard() returns error? {
    _ = check trello->/boards/[testBoardID].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testCreateBoard() returns error? {
    PostBoardsQueries queries = {name: "Temp Board For Test"};
    Board result = check trello->/boards.post({}, queries);
    test:assertNotEquals(result.id, (), "Board ID should not be empty");
    // Clean up the extra board in live mode
    if isLiveServer {
        error? err = trello->/boards/[result.id].delete({});
        if err is error {
            log:printWarn("Cleanup of temp board failed: " + err.message());
        }
    }
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetBoardCardsFilter() returns error? {
    Card[] result = check trello->/boards/[testBoardID]/cards/["open"];
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPostBoardLabels() returns error? {
    PostBoardsIdLabelsQueries queries = {name: "New Label", color: "blue"};
    Label result = check trello->/boards/[testBoardID]/labels.post({}, queries);
    test:assertNotEquals(result.id, (), "Label ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPostBoardList() returns error? {
    PostBoardsIdListsQueries queries = {name: "New List"};
    TrelloList result = check trello->/boards/[testBoardID]/lists.post({}, queries);
    test:assertNotEquals(result.name, (), "List name should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetBoardListsFilter() returns error? {
    TrelloList[] result = check trello->/boards/[testBoardID]/lists/["open"];
}

@test:Config {groups: ["mock_tests"]}
function testPutBoardMember() returns error? {
    PutBoardsIdMembersIdmemberQueries queries = {'type: "normal"};
    Member result = check trello->/boards/[testBoardID]/members/[testMemberID].put({}, queries);
    test:assertNotEquals(result.id, (), "Member ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteBoardMember() returns error? {
    _ = check trello->/boards/[testBoardID]/members/[testMemberID].delete({});
}

@test:Config {groups: ["mock_tests"]}
function testPutBoardMembership() returns error? {
    PutBoardsIdMembershipsIdmembershipQueries queries = {'type: "normal"};
    Memberships[] result = check trello->/boards/[testBoardID]/memberships/["mock-ms-id"].put({}, queries);
    test:assertTrue(result.length() > 0, "Should return memberships");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutBoardMyPrefsShowSidebar() returns error? {
    PutBoardsIdMyPrefsShowsidebarQueries queries = {value: true};
    _ = check trello->/boards/[testBoardID]/myPrefs/showSidebar.put({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutBoardMyPrefsShowSidebarActivity() returns error? {
    PutBoardsIdMyPrefsShowsidebaractivityQueries queries = {value: true};
    _ = check trello->/boards/[testBoardID]/myPrefs/showSidebarActivity.put({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutBoardMyPrefsShowSidebarBoardActions() returns error? {
    PutBoardsIdMyPrefsShowsidebarboardactionsQueries queries = {value: true};
    _ = check trello->/boards/[testBoardID]/myPrefs/showSidebarBoardActions.put({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutBoardMyPrefsShowSidebarMembers() returns error? {
    PutBoardsIdMyPrefsShowsidebarmembersQueries queries = {value: true};
    _ = check trello->/boards/[testBoardID]/myPrefs/showSidebarMembers.put({}, queries);
}

@test:Config {groups: ["mock_tests"]}
function testPostBoardCalendarKeyGenerate() returns error? {
    _ = check trello->/boards/[testBoardID]/calendarKey/generate.post({});
}

@test:Config {groups: ["mock_tests"]}
function testPostBoardEmailKeyGenerate() returns error? {
    _ = check trello->/boards/[testBoardID]/emailKey/generate.post({});
}

// ─── Cards ────────────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testCreateNewCard() returns error? {
    PostCardsQueries queries = {
        idList: testListID,
        name: "My New Trello Card"
    };
    Card result = check trello->/cards.post({}, queries);
    test:assertEquals(result.name, "My New Trello Card", msg = "Unexpected card name.");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetCardById() returns error? {
    Card result = check trello->/cards/[testCardID]({});
    test:assertNotEquals(result.id, (), "Card ID cannot be empty.");
    test:assertNotEquals(result.name, (), "Card name cannot be empty.");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testUpdateCardName() returns error? {
    PutCardsIdQueries queries = {name: "Updated Card Name"};
    Card result = check trello->/cards/[testCardID].put({}, queries);
    test:assertEquals(result.name, "Updated Card Name", "Card name was not updated correctly.");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testDeleteCard() returns error? {
    _ = check trello->/cards/[testDeleteCardID].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetCardActions() returns error? {
    Action[] result = check trello->/cards/[testCardID]/actions;
    test:assertTrue(result.length() > 0, "Should return actions");
}

@test:Config {groups: ["mock_tests"]}
function testGetCardAttachments() returns error? {
    InlineResponseItems2001[] result = check trello->/cards/[testCardID]/attachments;
    test:assertTrue(result.length() > 0, "Should return attachments");
}

@test:Config {groups: ["mock_tests"]}
function testPostCardAttachment() returns error? {
    PostCardsIdAttachmentsQueries queries = {name: "test.png"};
    InlineResponseItems2002 result = check trello->/cards/[testCardID]/attachments.post({}, queries);
}

@test:Config {groups: ["mock_tests"]}
function testGetCardAttachmentById() returns error? {
    InlineResponseItems2003 result = check trello->/cards/[testCardID]/attachments/["mock-attach-id"];
}

@test:Config {groups: ["mock_tests"]}
function testDeleteCardAttachment() returns error? {
    _ = check trello->/cards/[testCardID]/attachments/["mock-attach-id"].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetCardBoard() returns error? {
    Board result = check trello->/cards/[testCardID]/board;
    test:assertNotEquals(result.id, (), "Board ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetCardChecklists() returns error? {
    Checklist[] result = check trello->/cards/[testCardID]/checklists;
    test:assertTrue(result.length() > 0, "Should return checklists");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPostCardChecklist() returns error? {
    PostCardsIdChecklistsQueries queries = {name: "New Checklist"};
    Checklist result = check trello->/cards/[testCardID]/checklists.post({}, queries);
    test:assertNotEquals(result.id, (), "Checklist ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetCardCheckItem() returns error? {
    CheckItem result = check trello->/cards/[testCardID]/checkItem/[testCheckItemID];
    test:assertNotEquals(result.id, (), "CheckItem ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutCardCheckItem() returns error? {
    CheckItem result = check trello->/cards/[testCardID]/checkItem/[testCheckItemID].put({});
    test:assertNotEquals(result.id, (), "CheckItem ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testDeleteCardCheckItem() returns error? {
    _ = check trello->/cards/[testCardID]/checkItem/[testDeleteCardCheckItemID].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetCardList() returns error? {
    TrelloList result = check trello->/cards/[testCardID]/list;
    test:assertNotEquals(result.id, (), "List ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetCardMembers() returns error? {
    Member[] result = check trello->/cards/[testCardID]/members;
}

@test:Config {groups: ["mock_tests"]}
function testGetCardMembersVoted() returns error? {
    Member[] result = check trello->/cards/[testCardID]/membersVoted;
    test:assertTrue(result.length() > 0, "Should return members voted");
}

@test:Config {groups: ["mock_tests"]}
function testPostCardMemberVoted() returns error? {
    Cardsidmembersvoted1Queries queries = {value: "mock-member-id"};
    Member result = check trello->/cards/[testCardID]/membersVoted.post({}, queries);
    test:assertNotEquals(result.id, (), "Member ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteCardMemberVoted() returns error? {
    _ = check trello->/cards/[testCardID]/membersVoted/[testMemberID].delete({});
}

@test:Config {groups: ["mock_tests"]}
function testGetCardPluginData() returns error? {
    PluginData[] result = check trello->/cards/[testCardID]/pluginData;
    test:assertTrue(result.length() > 0, "Should return plugin data");
}

@test:Config {groups: ["mock_tests"]}
function testGetCardStickers() returns error? {
    Sticker[] result = check trello->/cards/[testCardID]/stickers;
    test:assertTrue(result.length() > 0, "Should return stickers");
}

@test:Config {groups: ["mock_tests"]}
function testPostCardSticker() returns error? {
    PostCardsIdStickersQueries queries = {image: "star", top: 0, left: 0, zIndex: 1};
    Sticker result = check trello->/cards/[testCardID]/stickers.post({}, queries);
    test:assertNotEquals(result.id, (), "Sticker ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetCardStickerById() returns error? {
    Sticker result = check trello->/cards/[testCardID]/stickers/["mock-sticker-id"];
    test:assertNotEquals(result.id, (), "Sticker ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testPutCardSticker() returns error? {
    PutCardsIdStickersIdstickerQueries queries = {top: 10, left: 10, zIndex: 2};
    Sticker result = check trello->/cards/[testCardID]/stickers/["mock-sticker-id"].put({}, queries);
    test:assertNotEquals(result.id, (), "Sticker ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteCardSticker() returns error? {
    _ = check trello->/cards/[testCardID]/stickers/["mock-sticker-id"].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutCardActionComment() returns error? {
    PutCardsIdActionsIdactionCommentsQueries queries = {text: "updated comment"};
    _ = check trello->/cards/[testCardID]/actions/[testActionID]/comments.put({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testDeleteCardActionComment() returns error? {
    _ = check trello->/cards/[testCardID]/actions/[testDeleteCommentID]/comments.delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPostCardComment() returns error? {
    PostCardsIdActionsCommentsQueries queries = {text: "A comment"};
    Action result = check trello->/cards/[testCardID]/actions/comments.post({}, queries);
    test:assertNotEquals(result.id, (), "Action ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPostCardIdLabel() returns error? {
    PostCardsIdIdlabelsQueries queries = {value: testLabelID};
    _ = check trello->/cards/[testCardID]/idLabels.post({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPostCardIdMember() returns error? {
    PostCardsIdIdmembersQueries queries = {value: testMemberID};
    _ = check trello->/cards/[testCardID]/idMembers.post({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPostCardLabel() returns error? {
    PostCardsIdLabelsQueries queries = {color: "green"};
    Label result = check trello->/cards/[testCardID]/labels.post({}, queries);
    test:assertNotEquals(result.id, (), "Label ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPostCardMarkNotificationsRead() returns error? {
    _ = check trello->/cards/[testCardID]/markAssociatedNotificationsRead.post({});
}

@test:Config {groups: ["live_tests", "mock_tests"], dependsOn: [testPostCardIdLabel]}
function testDeleteCardIdLabel() returns error? {
    _ = check trello->/cards/[testCardID]/idLabels/[testLabelID].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"], dependsOn: [testPostCardIdMember]}
function testDeleteCardIdMember() returns error? {
    _ = check trello->/cards/[testCardID]/idMembers/[testMemberID].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetCardCustomFieldItems() returns error? {
    CustomFieldItems[] result = check trello->/cards/[testCardID]/customFieldItems;
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutCardChecklistCheckItem() returns error? {
    CheckItem result = check trello->/cards/[testCardID]/checklist/[testChecklistID]/checkItem/[testCheckItemID].put({});
    test:assertNotEquals(result.id, (), "CheckItem ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testDeleteCardChecklist() returns error? {
    _ = check trello->/cards/[testCardID]/checklists/[testDeleteCardChecklistID].delete({});
}

// ─── Checklists ───────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testCreateChecklist() returns error? {
    PostChecklistsQueries queries = {idCard: testCardID, name: "New Checklist"};
    Checklist result = check trello->/checklists.post({}, queries);
    test:assertNotEquals(result.id, (), "Checklist ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetChecklist() returns error? {
    Checklist result = check trello->/checklists/[testChecklistID];
    test:assertNotEquals(result.id, (), "Checklist ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testUpdateChecklist() returns error? {
    PutCheclistsIdQueries queries = {name: "Updated Checklist"};
    Checklist result = check trello->/checklists/[testChecklistID].put({}, queries);
    test:assertNotEquals(result.id, (), "Checklist ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testDeleteChecklist() returns error? {
    _ = check trello->/checklists/[testDeleteChecklistID].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetChecklistField() returns error? {
    Checklist result = check trello->/checklists/[testChecklistID]/["name"];
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutChecklistField() returns error? {
    PutChecklistsIdFieldQueries queries = {value: "Updated"};
    Checklist result = check trello->/checklists/[testChecklistID]/["name"].put({}, queries);
    test:assertNotEquals(result.id, (), "Checklist ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetChecklistBoard() returns error? {
    Board result = check trello->/checklists/[testChecklistID]/board;
    test:assertNotEquals(result.id, (), "Board ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetChecklistCards() returns error? {
    Card[] result = check trello->/checklists/[testChecklistID]/cards;
    test:assertTrue(result.length() > 0, "Should return cards");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetChecklistCheckItems() returns error? {
    CheckItem[] result = check trello->/checklists/[testChecklistID]/checkItems;
    test:assertTrue(result.length() > 0, "Should return check items");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPostChecklistCheckItem() returns error? {
    PostChecklistsIdCheckitemsQueries queries = {name: "New Item"};
    CheckItem result = check trello->/checklists/[testChecklistID]/checkItems.post({}, queries);
    test:assertNotEquals(result.id, (), "CheckItem ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetChecklistCheckItemById() returns error? {
    CheckItem result = check trello->/checklists/[testChecklistID]/checkItems/[testCheckItemID];
    test:assertNotEquals(result.id, (), "CheckItem ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testDeleteChecklistCheckItem() returns error? {
    _ = check trello->/checklists/[testChecklistID]/checkItems/[testDeleteCheckItemID].delete({});
}

// ─── Custom Fields ────────────────────────────────────────

@test:Config {groups: ["mock_tests"]}
function testGetCustomField() returns error? {
    CustomField result = check trello->/customFields/[testCustomFieldID];
    test:assertNotEquals(result.id, (), "CustomField ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testUpdateCustomField() returns error? {
    CustomField result = check trello->/customFields/[testCustomFieldID].put({});
    test:assertNotEquals(result.id, (), "CustomField ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteCustomField() returns error? {
    _ = check trello->/customFields/[testCustomFieldID].delete({});
}

@test:Config {groups: ["mock_tests"]}
function testGetCustomFieldOptions() returns error? {
    CustomFieldOption[] result = check trello->/customFields/[testCustomFieldID]/options;
    test:assertTrue(result.length() > 0, "Should return options");
}

@test:Config {groups: ["mock_tests"]}
function testPostCustomFieldOption() returns error? {
    CustomFieldOption result = check trello->/customFields/[testCustomFieldID]/options.post({});
}

@test:Config {groups: ["mock_tests"]}
function testGetCustomFieldOptionById() returns error? {
    CustomFieldOption result = check trello->/customFields/[testCustomFieldID]/options/["mock-cfo-id"];
    test:assertNotEquals(result.id, (), "Option ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteCustomFieldOption() returns error? {
    _ = check trello->/customFields/[testCustomFieldID]/options/["mock-cfo-id"].delete({});
}

// ─── Emoji ────────────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetEmoji() returns error? {
    EmojiQueries queries = {locale: "en"};
    Emoji result = check trello->/emoji({}, queries);
}

// ─── Enterprises ──────────────────────────────────────────

@test:Config {groups: ["mock_tests"]}
function testGetEnterprise() returns error? {
    Enterprise result = check trello->/enterprises/[testEnterpriseID];
    test:assertNotEquals(result.id, (), "Enterprise ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetEnterpriseAuditLog() returns error? {
    EnterpriseAuditLog[] result = check trello->/enterprises/[testEnterpriseID]/auditlog;
}

@test:Config {groups: ["mock_tests"]}
function testGetEnterpriseAdmins() returns error? {
    EnterpriseAdmin[] result = check trello->/enterprises/[testEnterpriseID]/admins;
}

@test:Config {groups: ["mock_tests"]}
function testGetEnterpriseSignupUrl() returns error? {
    InlineResponse200 result = check trello->/enterprises/[testEnterpriseID]/signupUrl;
}

@test:Config {groups: ["mock_tests"]}
function testGetEnterpriseMembers() returns error? {
    Member[] result = check trello->/enterprises/[testEnterpriseID]/members;
    test:assertTrue(result.length() > 0, "Should return members");
}

@test:Config {groups: ["mock_tests"]}
function testGetEnterpriseMember() returns error? {
    Member result = check trello->/enterprises/[testEnterpriseID]/members/[testMemberID];
    test:assertNotEquals(result.id, (), "Member ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetEnterpriseTransferrableOrg() returns error? {
    TransferrableOrganization result = check trello->/enterprises/[testEnterpriseID]/transferrable/organization/[testOrgID];
}

@test:Config {groups: ["mock_tests"]}
function testGetEnterpriseClaimableOrgs() returns error? {
    ClaimableOrganizations result = check trello->/enterprises/[testEnterpriseID]/claimableOrganizations;
}

@test:Config {groups: ["mock_tests"]}
function testGetEnterprisePendingOrgs() returns error? {
    PendingOrganizations[] result = check trello->/enterprises/[testEnterpriseID]/pendingOrganizations;
}

@test:Config {groups: ["mock_tests"]}
function testPostEnterpriseTokens() returns error? {
    PostEnterprisesIdTokensQueries queries = {expiration: "never"};
    Token[] result = check trello->/enterprises/[testEnterpriseID]/tokens.post({}, queries);
}

@test:Config {groups: ["mock_tests"]}
function testPutEnterpriseOrganizations() returns error? {
    PutEnterprisesIdOrganizationsQueries queries = {idOrganization: testOrgID};
    InlineResponseItems2005[] result = check trello->/enterprises/[testEnterpriseID]/organizations.put({}, queries);
}

@test:Config {groups: ["mock_tests"]}
function testPutEnterpriseMemberLicensed() returns error? {
    PutEnterprisesIdMembersIdmemberLicensedQueries queries = {value: true};
    Member result = check trello->/enterprises/[testEnterpriseID]/members/[testMemberID]/licensed.put({}, queries);
}

@test:Config {groups: ["mock_tests"]}
function testPutEnterpriseMemberDeactivated() returns error? {
    EnterprisesIdMembersIdMemberDeactivatedQueries queries = {value: true};
    _ = check trello->/enterprises/[testEnterpriseID]/members/[testMemberID]/deactivated.put({}, queries);
}

@test:Config {groups: ["mock_tests"]}
function testDeleteEnterpriseAdmin() returns error? {
    _ = check trello->/enterprises/[testEnterpriseID]/admins/[testMemberID].delete({});
}

@test:Config {groups: ["mock_tests"]}
function testDeleteEnterpriseOrg() returns error? {
    _ = check trello->/enterprises/[testEnterpriseID]/organizations/[testOrgID].delete({});
}

// ─── Labels ───────────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testCreateLabel() returns error? {
    PostLabelsQueries queries = {name: "New Label", color: "green", idBoard: testBoardID};
    Label result = check trello->/labels.post({}, queries);
    test:assertNotEquals(result.id, (), "Label ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetLabel() returns error? {
    Label result = check trello->/labels/[testLabelID];
    test:assertNotEquals(result.id, (), "Label ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testUpdateLabel() returns error? {
    PutLabelsIdQueries queries = {name: "Updated Label"};
    Label result = check trello->/labels/[testLabelID].put({}, queries);
    test:assertNotEquals(result.id, (), "Label ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testDeleteLabel() returns error? {
    _ = check trello->/labels/[testDeleteLabelID].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutLabelField() returns error? {
    PutLabelsIdFieldQueries queries = {value: "blue"};
    Label result = check trello->/labels/[testLabelID]/["color"].put({}, queries);
    test:assertNotEquals(result.id, (), "Label ID should not be empty");
}

// ─── Lists ────────────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetListById() returns error? {
    TrelloList result = check trello->/lists/[testListID];
    test:assertNotEquals(result.id, (), "List ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testUpdateList() returns error? {
    PutListsIdQueries queries = {name: "Updated List"};
    TrelloList result = check trello->/lists/[testListID].put({}, queries);
    test:assertNotEquals(result.id, (), "List ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testCreateNewList() returns error? {
    PostListsQueries queries = {
        idBoard: testBoardID,
        name: "My New Trello List"
    };
    TrelloList result = check trello->/lists.post({}, queries);
    test:assertEquals((result.name).toString(), "My New Trello List", msg = "Unexpected list name");
}

@test:Config {groups: ["mock_tests"]}
function testPostListArchiveAllCards() returns error? {
    _ = check trello->/lists/[testListID]/archiveAllCards.post({});
}

@test:Config {groups: ["mock_tests"]}
function testPostListMoveAllCards() returns error? {
    PostListsIdMoveallcardsQueries queries = {idBoard: testBoardID, idList: testListID};
    _ = check trello->/lists/[testListID]/moveAllCards.post({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutListClosed() returns error? {
    PutListsIdClosedQueries queries = {value: "true"};
    _ = check trello->/lists/[testListID]/closed.put({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutListIdBoard() returns error? {
    PutIdIdboardQueries queries = {value: testBoardID};
    _ = check trello->/lists/[testListID]/idBoard.put({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPutListField() returns error? {
    PutListsIdFieldQueries queries = {value: "Updated List Name"};
    TrelloList result = check trello->/lists/[testListID]/["name"].put({}, queries);
    test:assertNotEquals(result.id, (), "List ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetListActions() returns error? {
    Action[] result = check trello->/lists/[testListID]/actions;
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetListBoard() returns error? {
    Board result = check trello->/lists/[testListID]/board;
    test:assertNotEquals(result.id, (), "Board ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetListCards() returns error? {
    Card[] result = check trello->/lists/[testListID]/cards;
}

// ─── Members ──────────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMember() returns error? {
    InlineResponse2001 result = check trello->/members/[testMemberID];
    test:assertNotEquals(result.id, (), "Member ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testUpdateMember() returns error? {
    PutMembersIdQueries queries = {};
    InlineResponse2001 result = check trello->/members/[testMemberID].put({}, queries);
    test:assertNotEquals(result.id, (), "Member ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberActions() returns error? {
    InlineResponseItems2006[] result = check trello->/members/[testMemberID]/actions;
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberBoardBackgrounds() returns error? {
    InlineResponseItems2007[] result = check trello->/members/[testMemberID]/boardBackgrounds;
}

@test:Config {groups: ["mock_tests"]}
function testGetMemberBoardBackgroundById() returns error? {
    BoardBackground result = check trello->/members/[testMemberID]/boardBackgrounds/["mock-bg-id"];
    test:assertNotEquals(result.id, (), "Background ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testPutMemberBoardBackground() returns error? {
    BoardBackground result = check trello->/members/[testMemberID]/boardBackgrounds/["mock-bg-id"].put({});
    test:assertNotEquals(result.id, (), "Background ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteMemberBoardBackground() returns error? {
    _ = check trello->/members/[testMemberID]/boardBackgrounds/["mock-bg-id"].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberBoardStars() returns error? {
    BoardStars[] result = check trello->/members/[testMemberID]/boardStars;
}

@test:Config {groups: ["mock_tests"]}
function testGetMemberBoardStarById() returns error? {
    BoardStars result = check trello->/members/[testMemberID]/boardStars/["mock-star-id"];
    test:assertNotEquals(result.id, (), "Star ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testPutMemberBoardStar() returns error? {
    PutMembersIdBoardstarsIdstarQueries queries = {};
    BoardStars result = check trello->/members/[testMemberID]/boardStars/["mock-star-id"].put({}, queries);
    test:assertNotEquals(result.id, (), "Star ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteMemberBoardStar() returns error? {
    _ = check trello->/members/[testMemberID]/boardStars/["mock-star-id"].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberBoards() returns error? {
    Board[] result = check trello->/members/[testMemberID]/boards;
    test:assertTrue(result.length() > 0, "Should return boards");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberBoardsInvited() returns error? {
    Board[] result = check trello->/members/[testMemberID]/boardsInvited;
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberCards() returns error? {
    Card[] result = check trello->/members/[testMemberID]/cards;
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberCustomBoardBackgrounds() returns error? {
    BoardBackground[] result = check trello->/members/[testMemberID]/customBoardBackgrounds;
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberCustomEmoji() returns error? {
    CustomEmoji[] result = check trello->/members/[testMemberID]/customEmoji;
}

@test:Config {groups: ["mock_tests"]}
function testGetMemberCustomEmojiById() returns error? {
    CustomEmoji result = check trello->/members/[testMemberID]/customEmoji/["mock-emoji-id"];
    test:assertNotEquals(result.id, (), "Emoji ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberCustomStickers() returns error? {
    CustomSticker[] result = check trello->/members/[testMemberID]/customStickers;
}

@test:Config {groups: ["mock_tests"]}
function testGetMemberCustomStickerById() returns error? {
    CustomSticker result = check trello->/members/[testMemberID]/customStickers/["mock-sticker-id"];
    test:assertNotEquals(result.id, (), "Sticker ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteMemberCustomSticker() returns error? {
    _ = check trello->/members/[testMemberID]/customStickers/["mock-sticker-id"].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberNotifications() returns error? {
    Notification[] result = check trello->/members/[testMemberID]/notifications;
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberOrganizations() returns error? {
    Organization[] result = check trello->/members/[testMemberID]/organizations;
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberOrganizationsInvited() returns error? {
    Organization[] result = check trello->/members/[testMemberID]/organizationsInvited;
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberSavedSearches() returns error? {
    SavedSearch[] result = check trello->/members/[testMemberID]/savedSearches;
}

@test:Config {groups: ["mock_tests"]}
function testPostMemberSavedSearch() returns error? {
    PostMembersIdSavedsearchesQueries queries = {name: "New Search", query: "is:open", pos: "top"};
    SavedSearch result = check trello->/members/[testMemberID]/savedSearches.post({}, queries);
    test:assertNotEquals(result.id, (), "Search ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetMemberSavedSearchById() returns error? {
    SavedSearch result = check trello->/members/[testMemberID]/savedSearches/["mock-ss-id"];
    test:assertNotEquals(result.id, (), "Search ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testPutMemberSavedSearch() returns error? {
    PutMembersIdSavedsearchesIdsearchQueries queries = {name: "Updated Search", query: "is:closed", pos: "bottom"};
    SavedSearch result = check trello->/members/[testMemberID]/savedSearches/["mock-ss-id"].put({}, queries);
    test:assertNotEquals(result.id, (), "Search ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteMemberSavedSearch() returns error? {
    _ = check trello->/members/[testMemberID]/savedSearches/["mock-ss-id"].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetMemberTokens() returns error? {
    Token[] result = check trello->/members/[testMemberID]/tokens;
}

@test:Config {groups: ["mock_tests"]}
function testGetMemberNotificationsChannelSettings() returns error? {
    NotificationChannelSettings[] result = check trello->/members/[testMemberID]/notificationsChannelSettings;
}

// ─── Notifications ────────────────────────────────────────

@test:Config {groups: ["mock_tests"]}
function testGetNotification() returns error? {
    InlineResponse2002 result = check trello->/notifications/[testNotifID];
    test:assertNotEquals(result.id, (), "Notification ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testUpdateNotification() returns error? {
    InlineResponse2002 result = check trello->/notifications/[testNotifID].put({});
    test:assertNotEquals(result.id, (), "Notification ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testPostNotificationsAllRead() returns error? {
    PostNotificationsAllReadQueries queries = {};
    _ = check trello->/notifications/all/read.post({}, queries);
}

@test:Config {groups: ["mock_tests"]}
function testPutNotificationUnread() returns error? {
    InlineResponse2002 result = check trello->/notifications/[testNotifID]/unread.put({});
    test:assertNotEquals(result.id, (), "Notification ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetNotificationList() returns error? {
    InlineResponse2005 result = check trello->/notifications/[testNotifID]/list;
    test:assertNotEquals(result.id, (), "List ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetNotificationMember() returns error? {
    InlineResponseItems2006 result = check trello->/notifications/[testNotifID]/member;
    test:assertNotEquals(result.id, (), "Member ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetNotificationMemberCreator() returns error? {
    InlineResponseItems2006 result = check trello->/notifications/[testNotifID]/memberCreator;
    test:assertNotEquals(result.id, (), "Member ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetNotificationOrganization() returns error? {
    InlineResponse2006 result = check trello->/notifications/[testNotifID]/organization;
    test:assertNotEquals(result.id, (), "Organization ID should not be empty");
}

// ─── Organizations ────────────────────────────────────────

@test:Config {groups: ["mock_tests"]}
function testCreateOrganization() returns error? {
    PostOrganizationsQueries queries = {displayName: "New Org"};
    InlineResponse2006 result = check trello->/organizations.post({}, queries);
    test:assertNotEquals(result.id, (), "Organization ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetOrganization() returns error? {
    Organization result = check trello->/organizations/[testOrgID];
    test:assertNotEquals(result.id, (), "Organization ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testUpdateOrganization() returns error? {
    PutOrganizationsIdQueries queries = {name: "updated_org"};
    Organization result = check trello->/organizations/[testOrgID].put({}, queries);
    test:assertNotEquals(result.id, (), "Organization ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteOrganization() returns error? {
    _ = check trello->/organizations/[testOrgID].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetOrganizationActions() returns error? {
    Action[] result = check trello->/organizations/[testOrgID]/actions;
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetOrganizationBoards() returns error? {
    InlineResponseItems2009[] result = check trello->/organizations/[testOrgID]/boards;
}

@test:Config {groups: ["mock_tests"]}
function testGetOrganizationExports() returns error? {
    Export[] result = check trello->/organizations/[testOrgID]/exports;
}

@test:Config {groups: ["mock_tests"]}
function testPostOrganizationExport() returns error? {
    PostOrganizationsIdExportsQueries queries = {attachments: true};
    Export result = check trello->/organizations/[testOrgID]/exports.post({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetOrganizationMembers() returns error? {
    InlineResponseItems20010[] result = check trello->/organizations/[testOrgID]/members;
}

@test:Config {groups: ["mock_tests"]}
function testPutOrganizationMembers() returns error? {
    PutOrganizationsIdMembersQueries queries = {email: "test@example.com", fullName: "Test User"};
    Member[] result = check trello->/organizations/[testOrgID]/members.put({}, queries);
    test:assertTrue(result.length() > 0, "Should return members");
}

@test:Config {groups: ["mock_tests"]}
function testPutOrganizationMember() returns error? {
    PutOrganizationsIdMembersIdmemberQueries queries = {'type: "normal"};
    InlineResponseItems20010 result = check trello->/organizations/[testOrgID]/members/[testMemberID].put({}, queries);
    test:assertNotEquals(result.id, (), "Member ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteOrganizationMember() returns error? {
    _ = check trello->/organizations/[testOrgID]/members/[testMemberID].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetOrganizationMemberships() returns error? {
    InlineResponseItems20011[] result = check trello->/organizations/[testOrgID]/memberships;
}

@test:Config {groups: ["mock_tests"]}
function testGetOrganizationMembershipById() returns error? {
    InlineResponseItems20011 result = check trello->/organizations/[testOrgID]/memberships/["mock-ms-id"];
    test:assertNotEquals(result.id, (), "Membership ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetOrganizationPluginData() returns error? {
    InlineResponseItems20012[] result = check trello->/organizations/[testOrgID]/pluginData;
}

@test:Config {groups: ["mock_tests"]}
function testGetOrganizationTags() returns error? {
    InlineResponseItems20013[] result = check trello->/organizations/[testOrgID]/tags;
    test:assertTrue(result.length() > 0, "Should return tags");
}

@test:Config {groups: ["mock_tests"]}
function testPostOrganizationTag() returns error? {
    InlineResponseItems20013 result = check trello->/organizations/[testOrgID]/tags.post({});
    test:assertNotEquals(result.id, (), "Tag ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteOrganizationTag() returns error? {
    _ = check trello->/organizations/[testOrgID]/tags/["mock-tag-id"].delete({});
}

@test:Config {groups: ["mock_tests"]}
function testDeleteOrganizationLogo() returns error? {
    _ = check trello->/organizations/[testOrgID]/logo.delete({});
}

@test:Config {groups: ["mock_tests"]}
function testDeleteOrganizationMemberAll() returns error? {
    _ = check trello->/organizations/[testOrgID]/members/[testMemberID]/all.delete({});
}

@test:Config {groups: ["mock_tests"]}
function testDeleteOrganizationPrefsAssociatedDomain() returns error? {
    _ = check trello->/organizations/[testOrgID]/prefs/associatedDomain.delete({});
}

@test:Config {groups: ["mock_tests"]}
function testDeleteOrganizationPrefsOrgInviteRestrict() returns error? {
    _ = check trello->/organizations/[testOrgID]/prefs/orgInviteRestrict.delete({});
}

@test:Config {groups: ["mock_tests"]}
function testGetOrganizationNewBillableGuests() returns error? {
    _ = check trello->/organizations/[testOrgID]/newBillableGuests/[testBoardID];
}

// ─── Plugins ──────────────────────────────────────────────

@test:Config {groups: ["mock_tests"]}
function testGetPlugin() returns error? {
    Plugin result = check trello->/plugins/[testPluginID];
    test:assertNotEquals(result.id, (), "Plugin ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testUpdatePlugin() returns error? {
    Plugin result = check trello->/plugins/[testPluginID].put({});
    test:assertNotEquals(result.id, (), "Plugin ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testPostPluginListing() returns error? {
    PluginListing result = check trello->/plugins/[testPluginID]/listing.post({});
    test:assertNotEquals(result.id, (), "Listing ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetPluginComplianceMemberPrivacy() returns error? {
    _ = check trello->/plugins/[testPluginID]/compliance/memberPrivacy;
}

@test:Config {groups: ["mock_tests"]}
function testPutPluginListing() returns error? {
    PluginListing result = check trello->/plugins/[testPluginID]/listings/["mock-listing-id"].put({});
    test:assertNotEquals(result.id, (), "Listing ID should not be empty");
}

// ─── Search ───────────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testSearch() returns error? {
    GetSearchQueries queries = {query: "test"};
    InlineResponseItems20014 result = check trello->/search({}, queries);
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testSearchMembers() returns error? {
    GetSearchMembersQueries queries = {query: "test"};
    Member[] result = check trello->/search/members({}, queries);
}

// ─── Tokens ───────────────────────────────────────────────

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetToken() returns error? {
    Token result = check trello->/tokens/[testTokenValue];
    test:assertNotEquals(result.id, (), "Token ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteToken() returns error? {
    _ = check trello->/tokens/[testTokenValue].delete({});
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetTokenMember() returns error? {
    Member result = check trello->/tokens/[testTokenValue]/member;
    test:assertNotEquals(result.id, (), "Member ID should not be empty");
}

@test:Config {groups: ["live_tests", "mock_tests"]}
function testGetTokenWebhooks() returns error? {
    Webhook[] result = check trello->/tokens/[testTokenValue]/webhooks;
}

@test:Config {groups: ["mock_tests"]}
function testPostTokenWebhook() returns error? {
    PostTokensTokenWebhooksQueries queries = {callbackURL: "https://example.com/webhook", idModel: testBoardID};
    Webhook result = check trello->/tokens/[testTokenValue]/webhooks.post({}, queries);
    test:assertNotEquals(result.id, (), "Webhook ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetTokenWebhookById() returns error? {
    Webhook result = check trello->/tokens/[testTokenValue]/webhooks/[testWebhookID];
    test:assertNotEquals(result.id, (), "Webhook ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testPutTokenWebhook() returns error? {
    Tokenstokenwebhooks1Queries queries = {callbackURL: "https://example.com/updated"};
    _ = check trello->/tokens/[testTokenValue]/webhooks/[testWebhookID].put({}, queries);
}

@test:Config {groups: ["mock_tests"]}
function testDeleteTokenWebhook() returns error? {
    _ = check trello->/tokens/[testTokenValue]/webhooks/[testWebhookID].delete({});
}

// ─── Webhooks ─────────────────────────────────────────────

@test:Config {groups: ["mock_tests"]}
function testCreateWebhook() returns error? {
    PostWebhooksQueries queries = {callbackURL: "https://example.com/webhook", idModel: testBoardID};
    Webhook result = check trello->/webhooks.post({}, queries);
    test:assertNotEquals(result.id, (), "Webhook ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testGetWebhook() returns error? {
    Webhook result = check trello->/webhooks/[testWebhookID];
    test:assertNotEquals(result.id, (), "Webhook ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testUpdateWebhook() returns error? {
    Webhook result = check trello->/webhooks/[testWebhookID].put({});
    test:assertNotEquals(result.id, (), "Webhook ID should not be empty");
}

@test:Config {groups: ["mock_tests"]}
function testDeleteWebhook() returns error? {
    _ = check trello->/webhooks/[testWebhookID].delete({});
}
