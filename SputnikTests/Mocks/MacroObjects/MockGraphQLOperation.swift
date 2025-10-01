import SputnikSharedResources

struct MockGraphQLOperation: GraphQLOperation {
    enum SelectableValue: String {
        case none
    }

    var __operationName: String?
    var __satelliteType: OperationType
    var __variableMappingType: VariableMapping
    var __schemaTypeName: String?
    var __selectedValues: [SelectableValue] = []

    init(__operationName: String? = nil,
         __satelliteType: OperationType = .query,
         __variableMappingType: VariableMapping = .automatic,
         __schemaTypeName: String? = nil)
    {
        self.__operationName = __operationName
        self.__satelliteType = __satelliteType
        self.__variableMappingType = __variableMappingType
        self.__schemaTypeName = __schemaTypeName
    }

    var mapQueryDataCallsCount: Int = 0
    mutating func mapQueryData(_: [String: Any]) {
        mapQueryDataCallsCount += 1
    }

    var setPartialErrorsCallsCount: Int = 0
    mutating func setPartialErrors(_: [ResponsePartialError]) {
        setPartialErrorsCallsCount += 1
    }

    var setSelectionsCallsCount: Int = 0
    mutating func setSelections(_: [SelectableValue]) {
        setSelectionsCallsCount += 1
    }
    
    func containsSelection(_ selection: String) -> Bool {
        __selectedValues.map { $0.rawValue }.contains(selection)
    }
}
