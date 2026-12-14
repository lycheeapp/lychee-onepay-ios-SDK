import UIKit

class DeviceUtils {
    static func getDirection() -> Locale.LanguageDirection {
        guard let language = Locale.current.languageCode else { return .unknown }
        return Locale.characterDirection(forLanguage: language)
    }
}
