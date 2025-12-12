import XCTest
import CoreLocation
import MapKit
@testable import Wikipedia

final class PlacesDeepLinkTests: XCTestCase {
    func testValidCoordinateIsAccepted() {
        let coordinate = CLLocationCoordinate2D(latitude: 52.3676, longitude: 4.9041)
        XCTAssertTrue(CLLocationCoordinate2DIsValid(coordinate))
    }

    func testInvalidCoordinateIsRejected() {
        let coordinate = CLLocationCoordinate2D(latitude: 999, longitude: 999)
        XCTAssertFalse(CLLocationCoordinate2DIsValid(coordinate))
    }
}
