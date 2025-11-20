

struct ComponentDescription {
    let component: Components
    let description: String
}

enum Components: String {
    case oscillator = "Oscillator"
    case mcu = "MCU"
}


let MCUDescription = """
An MCU is a specialized integrated circuit designed to control electronic devices. It combines a central processing unit (CPU), random-access memory (RAM), non-volatile memory (Flash or ROM), and peripheral modules such as timers, communication interfaces (UART, SPI, I²C), analog-to-digital converters (ADC), and clock generators into a single package. Due to its high level of integration, an MCU is widely used in automation systems, consumer electronics, automotive applications, medical equipment, and Internet of Things (IoT) devices.

Unlike microprocessors, which require external memory and peripherals, an MCU can perform control functions autonomously. It is optimized to execute simple but critical real-time tasks, such as responding to sensor signals or controlling actuators. Typically, it operates with low power consumption, making it highly suitable for battery-powered standalone systems.

MCUs are commonly programmed in C/C++ or Assembly, and in some cases in Python or Rust depending on the architecture. Before deployment, the program is loaded into the Flash memory, allowing the device to operate without an operating system. Modern MCU models often include security mechanisms, energy-saving features, and support for wireless communication protocols, making them an essential component of modern embedded systems.
"""

let oscillatorDescription = """
A quartz crystal oscillator is an electronic component that generates a highly stable and precise clock signal using the mechanical resonance of a quartz crystal. It is commonly used in microcontroller-based systems, communication devices, clocks, GPS modules, and various digital circuits where accurate timing is essential. The crystal is typically cut and mounted in a protective package, and when energized by an electrical circuit, it vibrates at a specific frequency determined by its physical dimensions and shape.

The oscillator circuit exploits the piezoelectric properties of quartz: when voltage is applied, the crystal deforms and then returns to its original shape, producing an oscillating signal. This signal is highly stable over time and minimally affected by temperature changes, aging, and electrical noise, making quartz oscillators ideal for high-precision applications. Standard frequencies often include 32.768 kHz for real-time clocks and several megahertz for microcontroller systems.

Quartz oscillators are preferred over RC oscillators due to superior frequency accuracy and long-term stability. They are typically integrated with load capacitors and sometimes require external drivers depending on the system design. In many embedded systems, the quartz oscillator serves as the primary timing reference, ensuring accurate data transmission, synchronization of processes, and reliable operation in critical applications.
"""

