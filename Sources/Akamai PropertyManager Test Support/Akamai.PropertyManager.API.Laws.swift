public import Akamai_PropertyManager

extension Akamai.PropertyManager.API {
    public enum Laws {}
}

extension Akamai.PropertyManager.API.Laws {
    public static func reads(_ call: Akamai.PropertyManager.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Akamai.PropertyManager.API.router)
    }
}
