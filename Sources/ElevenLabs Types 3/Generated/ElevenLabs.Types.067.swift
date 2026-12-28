public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HolidayResponseModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var startDate: ElevenLabs.DateModel
        public var endDate: ElevenLabs.DateModel
        public var timeOffType: ElevenLabs.HolidayResponseModel.TimeOffType
        public var id: String
        public var createdAtUnix: Int64
        public var updatedAtUnix: Int64
        public var holidayType: ElevenLabs.HolidayResponseModel.HolidayType?
        public var overrideHours: [ElevenLabs.TimeRangeModel]?
        public var resourceId: String?
        public var locationId: String?
        public var reason: String?

        public init(
            name: String,
            startDate: ElevenLabs.DateModel,
            endDate: ElevenLabs.DateModel,
            timeOffType: ElevenLabs.HolidayResponseModel.TimeOffType,
            id: String,
            createdAtUnix: Int64,
            updatedAtUnix: Int64,
            holidayType: ElevenLabs.HolidayResponseModel.HolidayType? = nil,
            overrideHours: [ElevenLabs.TimeRangeModel]? = nil,
            resourceId: String? = nil,
            locationId: String? = nil,
            reason: String? = nil
        ) {
            self.name = name
            self.startDate = startDate
            self.endDate = endDate
            self.timeOffType = timeOffType
            self.id = id
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
            self.holidayType = holidayType
            self.overrideHours = overrideHours
            self.resourceId = resourceId
            self.locationId = locationId
            self.reason = reason
        }
    }
}

extension ElevenLabs.HolidayResponseModel.HolidayType {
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

extension ElevenLabs.HolidayResponseModel.TimeOffType {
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

extension ElevenLabs.HolidayResponseModel {
    public enum HolidayType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case override
        case other(String)
    }
}

extension ElevenLabs.HolidayResponseModel {
    public enum TimeOffType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case staff
        case asset
        case location
        case other(String)
    }
}
