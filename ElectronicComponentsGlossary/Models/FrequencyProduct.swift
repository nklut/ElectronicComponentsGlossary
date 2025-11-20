import SwiftUI

enum FrequencyProductType: String {
    case resonator = "resonator"
    case oscillator = "oscillator"
    case filter = "filter"
}

enum FrequncyProductPackage: String {
    case DIP16 = "DIP16"
    case SMD1610 = "1.6x1.0"
    case SMD2012 = "2.0x1.2"
}

enum TemperatureRange: String {
    case consumer = "-20..+70°C"
    case industrial = "-40..+85°C"
    case military = "-40..+125°C"
}

struct FrequencyProduct: Identifiable {
    let id = UUID()
    let partnumber: String
    let type: FrequencyProductType
    let frequency: Float16
    let temperatureRange: TemperatureRange
    let package: FrequncyProductPackage
    let stability: Int8
    let image: Image
}
