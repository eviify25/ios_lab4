//
//  Lab4UITests.swift
//  Lab4UITests
//
//  Created by User on 19.12.2025.
//

import CoreGraphics
import XCTest

final class Lab4UITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    @MainActor
    func testNameFieldUpdatesProfileHeading() {
        let app = XCUIApplication()
        app.launch()

        let heading = app.staticTexts["profile.displayName"]
        XCTAssertTrue(heading.waitForExistence(timeout: 5))
        XCTAssertEqual(heading.label, "eviify25")

        let nameField = app.textFields["profile.name"]
        if !nameField.isHittable { app.scrollViews.firstMatch.swipeUp() }
        nameField.coordinate(withNormalizedOffset: CGVector(dx: 0.95, dy: 0.5)).tap()
        nameField.typeText(" SwiftUI")

        XCTAssertEqual(heading.label, "eviify25 SwiftUI")
    }

    @MainActor
    func testLaunchPerformance() throws {
        if #available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 7.0, *) {
            // This measures how long it takes to launch your application.
            measure(metrics: [XCTApplicationLaunchMetric()]) {
                XCUIApplication().launch()
            }
        }
    }
}
