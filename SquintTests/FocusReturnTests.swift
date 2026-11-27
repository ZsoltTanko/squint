import XCTest
@testable import Squint

final class FocusReturnTests: XCTestCase {
    // MARK: Remembering the app in front

    func testRemembersTheAppInFrontWhenThePanelOpens() {
        XCTAssertEqual(FocusReturn.appToRemember(frontmost: "Notes", squint: "Squint", remembered: nil), "Notes")
        XCTAssertEqual(FocusReturn.appToRemember(frontmost: "Mail", squint: "Squint", remembered: "Notes"), "Mail",
                       "opened again from another app: that app is the one to go back to")
    }

    func testShowingThePanelAgainFromSquintKeepsTheEarlierApp() {
        XCTAssertEqual(FocusReturn.appToRemember(frontmost: "Squint", squint: "Squint", remembered: "Notes"), "Notes")
        XCTAssertNil(FocusReturn.appToRemember(frontmost: "Squint", squint: "Squint", remembered: nil))
        XCTAssertEqual(FocusReturn.appToRemember(frontmost: nil, squint: "Squint", remembered: "Notes"), "Notes")
    }

    // MARK: Handing the focus back

    func testEscOrTheCloseButtonHandsTheFocusBack() {
        XCTAssertTrue(FocusReturn.shouldHandBack(squintIsActive: true, otherSquintWindowOpen: false, rememberedAppIsRunning: true))
    }

    func testClickingIntoAnotherAppLeavesTheFocusThere() {
        XCTAssertFalse(FocusReturn.shouldHandBack(squintIsActive: false, otherSquintWindowOpen: false, rememberedAppIsRunning: true))
    }

    func testAnOpenSettingsWindowKeepsTheFocus() {
        XCTAssertFalse(FocusReturn.shouldHandBack(squintIsActive: true, otherSquintWindowOpen: true, rememberedAppIsRunning: true))
    }

    func testAnAppThatHasQuitIsNotActivated() {
        XCTAssertFalse(FocusReturn.shouldHandBack(squintIsActive: true, otherSquintWindowOpen: false, rememberedAppIsRunning: false))
    }
}
