import Foundation
@testable import SputnikMacros
@testable import SputnikSharedResources

@Scalar(expressibleBy: [.string, .int, .double], valueType: Date.self, transformer: DateScalarTransformer.self)
struct DateScalar {}

