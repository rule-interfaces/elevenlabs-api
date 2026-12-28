#if HTTPClient
    import Byte
    import ElevenLabs
    import ElevenLabs_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `ElevenLabs Tests` {}

    extension `ElevenLabs Tests` {
        private static func sent(_ call: (ElevenLabs.Path) async throws -> Void) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: [])
            }
            let client = try ElevenLabs.client(key: try .init("secret"), over: network)
            do {
                try await call(ElevenLabs.Path(ElevenLabs.API(over: client)))
            } catch {}
            return try #require(asked.withLock { $0.first })
        }

        private static func text(_ content: [Byte]?) -> Swift.String {
            Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `speech sends a whole request, with the key`() async throws {
            let request = try await Self.sent { elevenLabs in
                _ = try await elevenLabs.v1.textToSpeech("voice").convert(.init(), .init(text: "Hello"))
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.elevenlabs.io/v1/text-to-speech/voice")
            #expect(request.headers[.init(unchecked: "xi-api-key")].map(\.text) == ["secret"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Self.text(request.content) == #"{"text":"Hello"}"#)
        }

        @Test
        func `a key is redacted where it is printed`() throws {
            let key = try ElevenLabs.Key("secret")

            #expect(!"\(key)".contains("secret"))
            #expect(!Swift::String(reflecting: key).contains("secret"))
        }
    }
#endif
