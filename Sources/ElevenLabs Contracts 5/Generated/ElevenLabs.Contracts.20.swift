import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_2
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

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignments: Assignments.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.ListHeaders) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionPhoneAssignment]
            func create(
                _ headers: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionPhoneAssignment
            func update(
                phoneAssignmentId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.UpdateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionPhoneAssignment
            func delete(phoneAssignmentId: String, _ headers: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.DeleteHeaders) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/phone-numbers/assignments"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/phone-numbers/assignments"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/reception/phone-numbers/assignments"
        \.phoneAssignmentId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.UpdateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Update.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/phone-numbers/assignments"
        \.phoneAssignmentId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customerFacingAgentId: String
        public var areaCodes: [String]?
        public var numberType: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create.NumberType?
        public var idempotencyKey: String?

        public init(
            customerFacingAgentId: String,
            areaCodes: [String]? = nil,
            numberType: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create.NumberType? = nil,
            idempotencyKey: String? = nil
        ) {
            self.customerFacingAgentId = customerFacingAgentId
            self.areaCodes = areaCodes
            self.numberType = numberType
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var customerFacingAgentId: String

        public init(customerFacingAgentId: String) {
            self.customerFacingAgentId = customerFacingAgentId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create.NumberType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "mobile": .mobile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .mobile: "mobile"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.Create {
    public enum NumberType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case mobile
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.UpdateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
