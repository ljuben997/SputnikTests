import Foundation
@testable import Sputnik

class MockErrorTransformer: ResponseErrorTransformer {
    static func transform(errors: [Any]) throws -> Error {
        let responseErrorData = try transformErrors(errors: errors)
        return CustomError.customResponse(responseErrorData)
    }

    static func transformErrors(errors: [Any]) throws -> [MockPartialError] {
        let data = try JSONSerialization.data(withJSONObject: errors)
        return try JSONDecoder().decode([MockPartialError].self, from: data)
    }
}
