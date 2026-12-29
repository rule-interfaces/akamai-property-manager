#if HTTPClient
    public import Akamai_Edge_Grid
    import Akamai_Edge_Grid_HTTP_Client
    public import Akamai_PropertyManager
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_9110

    extension Akamai.PropertyManager {
        public static func origin(of host: Akamai.PropertyManager.Host) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://\(host)")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            credential: Akamai.EdgeGrid.Credential,
            prefixes: Akamai.PropertyManager.Prefixes = .shown,
            now: @escaping @Sendable () -> Int,
            nonce: @escaping @Sendable () -> Akamai.EdgeGrid.Nonce,
            over client: HTTP.Client
        ) -> HTTP.Client {
            client
                .signed(by: credential, now: now, nonce: nonce)
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: Akamai.PropertyManager.Prefixes.field, value: .init(unchecked: prefixes.text)))
        }
    }
#endif
