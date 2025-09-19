import Foundation
import MLX
import MLXLinalg
import MLXNN
import MLXRandom

func prepareDataset(imagesVector: [[Double]], imgDimensions: [Int]) -> (MLXArray) {
    let imgArraySize = imgDimensions[0] * imgDimensions[1]
    let imgCount = imagesVector.count

    let train = MLXArray(
        converting: imagesVector.flatMap { $0 }
    ).reshaped(imgCount, imgArraySize)

    return train
}

func main() {
    let imageNames = FileNames.all.map { $0.name }
    let images: [[Double]] = imageNames.compactMap { name in
        guard let image = loadImage(named: name) else {
            print("Aviso: imagem '\(name)' não encontrada.")
            return nil
        }
        return convertImageToDoubleArray(image)
    }

    var imageIndexes = Array(0..<images.count) // Apenas índices válidos
    imageIndexes.shuffle()

    let testIndexes = Array(imageIndexes.prefix(min(5, images.count)))
    let trainIndexes = imageIndexes.filter { !testIndexes.contains($0) }

    let tests = testIndexes.map { images[$0] }
    let trainImages = trainIndexes.map { images[$0] }

    if trainImages.isEmpty {
        print("Nenhuma imagem válida para treinamento.")
        return
    }
    let train = prepareDataset(
        imagesVector: trainImages,
        imgDimensions: [36, 76]
    )
    let trainLabels = MLXArray(converting: [
        0,0,0,0,0,
        1,1,1,1,1,
        2,2,2,2,2,
        3,3,3,3,3,
        4,4,4,4,4,
        5,5,5,5,5,
        6,6,6,6,6,
        7,7,7,7,7,
        8,8,8,8,8,
    ])

    let labels = ["clave de fá", "clave de sol", "colcheia", "belmol duplo", "sustenido duplo", "bemol", "natural", "seminima", "sustenido"]


    for (index, _test) in tests.enumerated() {
        let test = MLXArray(converting: _test)

        let distances = norm(test - train, axes: [1])

        let k = 5

        let kNearestIndices = argSort(distances)[..<k]
        let kNearestLabels = trainLabels[kNearestIndices].asType(Int32.self)

        let prediction = {
            let count = MLXArray.zeros([3])
            for label in kNearestLabels {
                count[label] = count[label] + 1
            }
            print(kNearestLabels)

            return count.argMax().item(Int.self)
        }()

        print("index do teste: \(testIndexes[index]) prediction: \(labels[prediction])")
    }
}

main()

// 0 - 4 classe: 0 /clave FA
// 5 - 9 classe: 1 /clave SOL
// 10 - 14 classe: 2 /colcheia
// 15 - 19 classe: 3 /belmol duplo
// 20 - 24 classe: 4 /sustenido duplo
// 25 - 29 classe: 5 /bemol
// 30 - 34 classe: 6 /natural
// 35 - 39 classe: 7 / seminima
// 40 - 44 classe 8 / sustenido
