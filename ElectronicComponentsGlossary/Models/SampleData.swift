
let FrequencyProduct1 = FrequencyProduct(
    partnumber: "sample1",
    type: .resonator,
    frequency: 16,
    temperatureRange: .consumer,
    package: .SMD1610,
    stability: 20,
    image: <#T##Image#>
)

let FrequencyProduct2 = FrequencyProduct(
    partnumber: "sample2",
    type: .oscillator,
    frequency: 32,
    temperatureRange: .industrial,
    package: .DIP16,
    stability: 25,
    image: <#T##Image#>
)

let FrequencyProduct3 = FrequencyProduct(
    partnumber: "sample3",
    type: .filter,
    frequency: 1024,
    temperatureRange: .military,
    package: .SMD2012,
    stability: 30,
    image: <#T##Image#>
)

let FrequencyProduct4 = FrequencyProduct(
    partnumber: "sample4",
    type: .oscillator,
    frequency: 24,
    temperatureRange: .consumer,
    package: .SMD1610,
    stability: 2,
    image: <#T##Image#>
)


let FrequencyProductSamples = [FrequencyProduct1, FrequencyProduct2, FrequencyProduct3, FrequencyProduct4]
