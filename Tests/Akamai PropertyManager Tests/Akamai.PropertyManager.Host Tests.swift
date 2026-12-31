import Akamai_PropertyManager
import Testing

@Suite struct `Akamai.PropertyManager.Host Tests` {}

extension `Akamai.PropertyManager.Host Tests` {
    @Test
    func `a host made from a string keeps its text`() {
        let text: Swift.String = "akab-example.luna.akamaiapis.net"
        let host = Akamai.PropertyManager.Host(text)

        #expect(host == Akamai.PropertyManager.Host(rawValue: text))
        #expect(host.description == text)
    }
}
