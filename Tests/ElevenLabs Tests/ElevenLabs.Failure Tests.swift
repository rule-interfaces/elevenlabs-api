import Byte
import ElevenLabs
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `ElevenLabs.Failure Tests` {}

extension `ElevenLabs.Failure Tests` {
    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = ElevenLabs.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: ElevenLabs.Failure.unreadable) {
            _ = try await ElevenLabs.Path(api).v1.user.get()
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: ElevenLabs.Failure.unreachable) {
                _ = try await ElevenLabs.Path(ElevenLabs.API(over: network)).v1.user.get()
            }
        }
    #endif
}
