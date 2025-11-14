import SwiftUI

enum FrequencyProductType {
    case resonator
    case oscillator
    case filter
}

enum FrequncyProductPackage {
    case DIP16
    case SMD1610
    case SMD2012
}

enum TemperatureRange: String {
    case consumer = "-20..+70°C"
    case industrial = "-40..+85°C"
    case military = "-40..+125°C"
}

struct FrequencyProduct {
    let partnumber: String
    let type: FrequencyProductType
    let frequency: Float16
    let temperatureRange: TemperatureRange
    let package: FrequncyProductPackage
    let stability: Int8
    let image: Image
}
