
/* ############################################################# */
/* ### Copyright © 2026 Maxim Rysevets. All rights reserved. ### */
/* ############################################################# */

extension Array {

    subscript<I: BinaryInteger>(safe index: I) -> Element? {
        guard let intIndex = Int(exactly: index) else { return nil }
        guard indices.contains(intIndex)         else { return nil }
        return self[intIndex]
    }

}
