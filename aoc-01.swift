import Foundation

let fileURL = URL(fileURLWithPath: #file)
    .deletingLastPathComponent()
    .appendingPathComponent("input.txt")
let fileContents = try String(contentsOf: fileURL, encoding: .utf8)

let rotations = fileContents
    .split(whereSeparator: \.isNewline)
    .map { String($0).trimmingCharacters(in: .whitespaces) }

func determineDirection(_ rotation: String) -> Bool {
    return rotation[rotation.startIndex] == "L"
}

func determineRotationValue(_ rotation: String) -> Int {
    let index = rotation.index(after: rotation.startIndex)
    let numberString: Int = Int(rotation[index..<rotation.endIndex]) ?? -1

    return numberString
}

func rotateDialPointerLeft(_ rotationValue: Int, _ dialPosition: Int) -> Int {
    var newDialPosition = dialPosition;
    
    newDialPosition = (dialPosition + rotationValue) % 100
    print("newDialPosition for LEFT rotationValue \(rotationValue): \(newDialPosition)")
    
    return newDialPosition
}

func rotateDialPointerRight(_ rotationValue: Int, _ dialPosition: Int) -> Int {
    var newDialPosition = dialPosition;
    
    newDialPosition = (dialPosition - rotationValue + 100) % 100
    print("newDialPosition for RIGHT rotationValue \(rotationValue): \(newDialPosition)")
    
    return newDialPosition
}

var dialPosition = 50
var zeroCount = 0
for rotation in rotations {
    let isLeft = determineDirection(rotation)
    let rotationValue = determineRotationValue(rotation)
    
    if isLeft && rotationValue > -1 {
        dialPosition = rotateDialPointerLeft(rotationValue, dialPosition)
    } else if !isLeft && rotationValue > -1 {
        dialPosition = rotateDialPointerRight(rotationValue, dialPosition)
    }
    
    if dialPosition == 0 {
        zeroCount += 1
    }
}

print("zeroCount: \(zeroCount)")

