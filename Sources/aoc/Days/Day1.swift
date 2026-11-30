import AoCKit

func getRotationFactor(_ input: String) -> (Int) {
    let direction: Int = input.first == "R" ? 1 : -1
    let distance: Int? = Int(input.dropFirst())

    return direction * (distance ?? 0);
    
}

public enum Day1: Day {
    public static func part1(_ input: Input) -> any CustomStringConvertible {
        var dialLocation: Int = 50
        let dialRange: Int = 100     
        var passwordCount: Int = 0
        for line: String in input.lines(){
            dialLocation = (dialLocation + getRotationFactor(line) + dialRange) % dialRange
            if(dialLocation == 0) {
                passwordCount += 1
            }
        }
        return passwordCount
    }

    //should now return the number of times the dial crosses the 0 position
    public static func part2(_ input: Input) -> any CustomStringConvertible {
       var dialLocation = 50
       let dialRange = 100
       var passwordCount = 0
       for line in input.lines() {
        let rotationFactor = getRotationFactor(line)
        let distance = abs(rotationFactor)
        let startOffset = rotationFactor >= 0 
            ? dialLocation
            : (dialRange-dialLocation) % dialRange //gets the distance from 0 in the opposite direction while going left
        
        passwordCount += (startOffset + distance) / dialRange
        dialLocation = ((dialLocation + rotationFactor) % dialRange + dialRange) % dialRange
       }
    return passwordCount 
    }
}
