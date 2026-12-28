#if HTTPClient
    public import ElevenLabs
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110

    extension ElevenLabs {
        public static var origin: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://api.elevenlabs.io") }

        public static func client(
            key: ElevenLabs.Key,
            origin: IETF.RFC.`3986`.URI = ElevenLabs.origin,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "xi-api-key"), value: try .init(key.text)))
        }
    }
#endif
