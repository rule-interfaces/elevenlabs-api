public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SipMessages: SipMessages.Interface, Sendable {
        public protocol Interface {
            func list(
                phoneNumberId: String,
                _ query: ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages.Request.ListQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetSIPLogMessagesResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/phone-numbers"
        \.phoneNumberId
        "sip-messages"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}
