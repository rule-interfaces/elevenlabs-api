import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Holidays: Holidays.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery,
                _ headers: ElevenLabsContracts5.V1.Reception.Holidays.Request.ListHeaders
            ) async throws(ElevenLabs.Failure) -> [ElevenLabs.HolidayResponseModel]
            func create(
                _ headers: ElevenLabsContracts5.V1.Reception.Holidays.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Holidays.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.HolidayResponseModel
            func get(holidayId: String, _ headers: ElevenLabsContracts5.V1.Reception.Holidays.Request.GetHeaders) async throws(ElevenLabs.Failure) -> ElevenLabs.HolidayResponseModel
            func replace(
                holidayId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.Holidays.Request.ReplaceHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.HolidayResponseModel
            func delete(holidayId: String, _ headers: ElevenLabsContracts5.V1.Reception.Holidays.Request.DeleteHeaders) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Holidays.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/holidays"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery.self)
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Holidays.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/holidays"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Holidays.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/holidays"
        \.holidayId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Holidays.Request.GetHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/holidays"
        \.holidayId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Holidays.Request.ReplaceHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/holidays"
        \.holidayId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Holidays.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startUnix: Int64?
        public var endUnix: Int64?
        public var timeOffType: ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery.TimeOffType?
        public var resourceId: String?
        public var locationId: String?

        public init(
            startUnix: Int64? = nil,
            endUnix: Int64? = nil,
            timeOffType: ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery.TimeOffType? = nil,
            resourceId: String? = nil,
            locationId: String? = nil
        ) {
            self.startUnix = startUnix
            self.endUnix = endUnix
            self.timeOffType = timeOffType
            self.resourceId = resourceId
            self.locationId = locationId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var startDate: ElevenLabs.DateModel
        public var endDate: ElevenLabs.DateModel
        public var timeOffType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.TimeOffType
        public var holidayType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.HolidayType?
        public var overrideHours: [ElevenLabs.TimeRangeModel]?
        public var resourceId: String?
        public var locationId: String?
        public var reason: String?

        public init(
            name: String,
            startDate: ElevenLabs.DateModel,
            endDate: ElevenLabs.DateModel,
            timeOffType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.TimeOffType,
            holidayType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.HolidayType? = nil,
            overrideHours: [ElevenLabs.TimeRangeModel]? = nil,
            resourceId: String? = nil,
            locationId: String? = nil,
            reason: String? = nil
        ) {
            self.name = name
            self.startDate = startDate
            self.endDate = endDate
            self.timeOffType = timeOffType
            self.holidayType = holidayType
            self.overrideHours = overrideHours
            self.resourceId = resourceId
            self.locationId = locationId
            self.reason = reason
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var startDate: ElevenLabs.DateModel?
        public var endDate: ElevenLabs.DateModel?
        public var holidayType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.HolidayType?
        public var overrideHours: [ElevenLabs.TimeRangeModel]?
        public var timeOffType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.TimeOffType?
        public var resourceId: String?
        public var locationId: String?
        public var reason: String?

        public init(
            name: String? = nil,
            startDate: ElevenLabs.DateModel? = nil,
            endDate: ElevenLabs.DateModel? = nil,
            holidayType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.HolidayType? = nil,
            overrideHours: [ElevenLabs.TimeRangeModel]? = nil,
            timeOffType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.TimeOffType? = nil,
            resourceId: String? = nil,
            locationId: String? = nil,
            reason: String? = nil
        ) {
            self.name = name
            self.startDate = startDate
            self.endDate = endDate
            self.holidayType = holidayType
            self.overrideHours = overrideHours
            self.timeOffType = timeOffType
            self.resourceId = resourceId
            self.locationId = locationId
            self.reason = reason
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery.TimeOffType {
    public var description: String { rawValue }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery {
    public enum TimeOffType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case staff
        case asset
        case location
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.HolidayType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "override": .override
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .override: "override"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.TimeOffType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "staff": .staff
            case "asset": .asset
            case "location": .location
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .staff: "staff"
        case .asset: "asset"
        case .location: "location"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.Create {
    public enum HolidayType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case override
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.Create {
    public enum TimeOffType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staff
        case asset
        case location
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.GetHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.ReplaceHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.HolidayType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "override": .override
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .override: "override"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.TimeOffType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "staff": .staff
            case "asset": .asset
            case "location": .location
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .staff: "staff"
        case .asset: "asset"
        case .location: "location"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace {
    public enum HolidayType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case override
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace {
    public enum TimeOffType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staff
        case asset
        case location
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Holidays.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
