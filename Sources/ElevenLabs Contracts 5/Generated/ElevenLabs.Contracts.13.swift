public import Coder
import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Staff: Staff.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: ElevenLabsContracts5.V1.Reception.Staff.Request.ListHeaders) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionStaffResource]
            func create(
                _ headers: ElevenLabsContracts5.V1.Reception.Staff.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Staff.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionStaffResource
            func get(staffId: String, _ headers: ElevenLabsContracts5.V1.Reception.Staff.Request.GetHeaders) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionStaffResource
            func replace(
                staffId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.Staff.Request.ReplaceHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Staff.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionStaffResource
            func delete(staffId: String, _ headers: ElevenLabsContracts5.V1.Reception.Staff.Request.DeleteHeaders) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Staff.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/staff"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Staff.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/staff"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Staff.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Staff.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/staff"
        \.staffId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Staff.Request.GetHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/staff"
        \.staffId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Staff.Request.ReplaceHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Staff.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/staff"
        \.staffId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Staff.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var description: String?
        public var isActive: Bool?
        public var email: String?
        public var phone: String?
        public var smsNotificationsOptedIn: Bool?
        public var photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var locationId: String?
        public var workingHours: ElevenLabs.WorkingHours?
        public var displayOnBookingPage: Bool?
        public var customerFacingName: String?

        public init(
            name: String,
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            description: String? = nil,
            isActive: Bool? = nil,
            email: String? = nil,
            phone: String? = nil,
            smsNotificationsOptedIn: Bool? = nil,
            photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            locationId: String? = nil,
            workingHours: ElevenLabs.WorkingHours? = nil,
            displayOnBookingPage: Bool? = nil,
            customerFacingName: String? = nil
        ) {
            self.name = name
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.description = description
            self.isActive = isActive
            self.email = email
            self.phone = phone
            self.smsNotificationsOptedIn = smsNotificationsOptedIn
            self.photoUrl = photoUrl
            self.locationId = locationId
            self.workingHours = workingHours
            self.displayOnBookingPage = displayOnBookingPage
            self.customerFacingName = customerFacingName
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var name: String?
        public var description: String?
        public var isActive: Bool?
        public var email: String?
        public var phone: String?
        public var smsNotificationsOptedIn: Bool?
        public var photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var locationId: String?
        public var workingHours: ElevenLabs.WorkingHours?
        public var displayOnBookingPage: Bool?
        public var customerFacingName: String?

        public init(
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            name: String? = nil,
            description: String? = nil,
            isActive: Bool? = nil,
            email: String? = nil,
            phone: String? = nil,
            smsNotificationsOptedIn: Bool? = nil,
            photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            locationId: String? = nil,
            workingHours: ElevenLabs.WorkingHours? = nil,
            displayOnBookingPage: Bool? = nil,
            customerFacingName: String? = nil
        ) {
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.name = name
            self.description = description
            self.isActive = isActive
            self.email = email
            self.phone = phone
            self.smsNotificationsOptedIn = smsNotificationsOptedIn
            self.photoUrl = photoUrl
            self.locationId = locationId
            self.workingHours = workingHours
            self.displayOnBookingPage = displayOnBookingPage
            self.customerFacingName = customerFacingName
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request.GetHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request.ReplaceHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Staff.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
