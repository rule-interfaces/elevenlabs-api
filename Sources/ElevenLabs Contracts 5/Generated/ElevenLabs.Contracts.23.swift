import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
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
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: ElevenLabsContracts5.V1.Reception.Locations.Request.ListHeaders) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionLocationResponse]
            func create(
                _ headers: ElevenLabsContracts5.V1.Reception.Locations.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Locations.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionLocationResponse
            func get(locationId: String, _ headers: ElevenLabsContracts5.V1.Reception.Locations.Request.GetHeaders) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionLocationResponse
            func replace(
                locationId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.Locations.Request.ReplaceHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Locations.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionLocationResponse
            func delete(locationId: String, _ headers: ElevenLabsContracts5.V1.Reception.Locations.Request.DeleteHeaders) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/locations"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Locations.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/locations"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Locations.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Locations.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/locations"
        \.locationId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Locations.Request.GetHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/locations"
        \.locationId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Locations.Request.ReplaceHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Locations.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/locations"
        \.locationId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Locations.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var address: String?
        public var notes: String?
        public var operatingHours: ElevenLabs.WorkingHours?
        public var customerFacingName: String?
        public var maxConcurrentAppointments: Int64?
        public var isActive: Bool?

        public init(
            name: String,
            address: String? = nil,
            notes: String? = nil,
            operatingHours: ElevenLabs.WorkingHours? = nil,
            customerFacingName: String? = nil,
            maxConcurrentAppointments: Int64? = nil,
            isActive: Bool? = nil
        ) {
            self.name = name
            self.address = address
            self.notes = notes
            self.operatingHours = operatingHours
            self.customerFacingName = customerFacingName
            self.maxConcurrentAppointments = maxConcurrentAppointments
            self.isActive = isActive
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var address: String?
        public var notes: String?
        public var operatingHours: ElevenLabs.WorkingHours?
        public var customerFacingName: String?
        public var maxConcurrentAppointments: Int64?
        public var isActive: Bool?

        public init(
            name: String? = nil,
            address: String? = nil,
            notes: String? = nil,
            operatingHours: ElevenLabs.WorkingHours? = nil,
            customerFacingName: String? = nil,
            maxConcurrentAppointments: Int64? = nil,
            isActive: Bool? = nil
        ) {
            self.name = name
            self.address = address
            self.notes = notes
            self.operatingHours = operatingHours
            self.customerFacingName = customerFacingName
            self.maxConcurrentAppointments = maxConcurrentAppointments
            self.isActive = isActive
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request.GetHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request.ReplaceHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Locations.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
