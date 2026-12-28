import Byte
public import Coder
import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension ElevenLabs.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension ElevenLabs.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = ElevenLabs.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> ElevenLabs.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var code: String?
        var reason: String?
        if let content = input.content, !content.isEmpty, let text = String(validating: content.map(\.bitPattern), as: UTF8.self) {
            do throws(JSON.Error) {
                let explanation = try ElevenLabs.Failure.Explanation(try JSON.parse(text))
                code = explanation.code
                reason = explanation.reason
            } catch {
                reason = text
            }
        }
        input.content = nil
        return .refused(input.status, code: code, reason: reason)
    }

    public func serialize(_ output: ElevenLabs.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        let explanation = ElevenLabs.Failure.Explanation(code: code, reason: reason)
        buffer.content = explanation.json.serialize().utf8.map(Byte.init(bitPattern:))
    }
}

extension ElevenLabs.Failure.Refusal: Swift.Equatable {}
extension ElevenLabs.Failure.Refusal: Swift.Hashable {}
