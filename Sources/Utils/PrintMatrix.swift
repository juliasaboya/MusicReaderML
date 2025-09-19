//
//  PrintMatrix.swift
//  ExecnoteReader
//
//  Created by Júlia Saboya on 10/02/25.
//
import MLX
func printImagesMatrixes(_ train: MLXArray, imageDimensions: [Int], imgCount: Int, imgArraySize: Int) {
    var rowAux = 0
    var newValue = 0
    let imgArraySize: Int = imageDimensions[0]*imageDimensions[1]
    for i in 0..<imgCount {
        for j in 0..<imgArraySize {

            let value = train[i,j].item(Float.self)
            let formattedValue = String(format: "%.2f", value)

            if rowAux%imageDimensions[0] == 0 {
                print("\n", terminator: "")
            }

            if value >= 0.5 {
                newValue = 0
                print(" ", terminator: " ")

            } else {
                newValue = 1
                print(newValue, terminator: " ")
            }
            rowAux+=1
        }
        print("\n")
    }
}
