import Foundation

extension Double {
    /// Formats the value as a currency string, e.g. "−EGP 10,974.32" or "+EGP 48,020.00"
    func egpFormatted(currency: String = "EGP", signed: Bool = false, decimals: Int = 2) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = decimals
        formatter.maximumFractionDigits = decimals
        let absValue = Swift.abs(self)
        let formatted = formatter.string(from: NSNumber(value: absValue)) ?? "0"
        let sign: String
        if self < 0 { sign = "\u{2212}" }
        else if signed { sign = "+" }
        else { sign = "" }
        return "\(sign)\(currency) \(formatted)"
    }

    /// Formats a percentage delta, e.g. "+3.1%" or "−2.2%"
    func pctFormatted() -> String {
        let sign = self >= 0 ? "+" : "\u{2212}"
        let absValue = Swift.abs(self)
        return "\(sign)\(String(format: "%.1f", absValue))%"
    }

    var isPositive: Bool { self > 0 }
    var isNegative: Bool { self < 0 }

    /// Whole-number part formatted with thousands separators.
    var integerFormatted: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: self)) ?? "0"
    }

    /// Decimal fraction as a zero-padded two-digit string, e.g. "98" from 409702.98
    var decimalPart: String {
        let absValue = Swift.abs(self)
        let cents: Int = Int(absValue * 100) % 100
        return String(format: "%02d", cents)
    }
}
