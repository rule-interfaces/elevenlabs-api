public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SingleUseToken: SingleUseToken.Interface, Sendable {
        public protocol Interface {
            func create(tokenType: String, _ query: ElevenLabsContracts4.V1.SingleUseToken.Request.CreateQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.SingleUseTokenResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.SingleUseToken: HTTP.Interface {}

extension ElevenLabsContracts4.V1.SingleUseToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/single-use-token"
        \.tokenType
        HTTP.Query.form(ElevenLabsContracts4.V1.SingleUseToken.Request.CreateQuery.self)
    }
}

extension ElevenLabsContracts4.V1.SingleUseToken {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.SingleUseToken.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var maxSessionDurationSeconds: Int64?

        public init(maxSessionDurationSeconds: Int64? = nil) {
            self.maxSessionDurationSeconds = maxSessionDurationSeconds
        }
    }
}
