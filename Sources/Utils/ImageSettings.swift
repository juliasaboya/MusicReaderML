//
//  ImageSettings.swift
//  ExecnoteReader
//
//  Created by Júlia Saboya on 10/02/25.
//


import CoreGraphics
import CoreImage

func loadImage(named imageName: String) -> CGImage? {
    guard let imageURL = Bundle.module.url(forResource: imageName, withExtension: "jpg") else {
        print("⚠️ Imagem não encontrada no bundle: \(imageName).jpg")
        return nil
    }
    guard let dataProvider = CGDataProvider(url: imageURL as CFURL),
          let image = CGImage(jpegDataProviderSource: dataProvider, decode: nil, shouldInterpolate: true, intent: .defaultIntent) else {
        print("⚠️ Falha ao carregar a imagem: \(imageName)")
        return nil
    }

    return image
}

func convertToGrayscale(_ image: CGImage) -> CGImage? {
    let colorSpace = CGColorSpaceCreateDeviceGray()
    let context = CGContext(data: nil,
                            width: image.width,
                            height: image.height,
                            bitsPerComponent: 8,
                            bytesPerRow: 0,
                            space: colorSpace,
                            bitmapInfo: CGImageAlphaInfo.none.rawValue)
    context?.draw(image, in: CGRect(x: 0, y: 0, width: image.width, height: image.height))
    return context?.makeImage()
}

func convertImageToDoubleArray(_ image: CGImage) -> [Double] {
    let convertedImage = (convertToGrayscale(image)!)

    let width = convertedImage.width
    let height = convertedImage.height
    let bytesPerPixel = 1  // 1 byte per pixel for grayscale
    let bytesPerRow = width * bytesPerPixel
    var pixelData = [UInt8](repeating: 0, count: width * height)

    let colorSpace = CGColorSpaceCreateDeviceGray()

    let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.none.rawValue)

    // Create the context with the correct settings
    guard let context = CGContext(data: &pixelData,
                                  width: width,
                                  height: height,
                                  bitsPerComponent: 8,
                                  bytesPerRow: bytesPerRow,
                                  space: colorSpace,
                                  bitmapInfo: bitmapInfo.rawValue) else {
        return []
    }

    context.draw(convertedImage, in: CGRect(x: 0, y: 0, width: width, height: height))

    let vector: [Double] = pixelData.map { Double($0) / 255.0 }

    return vector
}