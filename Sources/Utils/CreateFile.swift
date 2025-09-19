//
//  CreateFile.swift
//  ExecnoteReader
//
//  Created by Júlia Saboya on 03/02/25.
//
import Foundation

func createFile(_ content: String) {
    let fileManager = FileManager.default
    let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
    let userPhotosURL = documentsURL.appendingPathComponent("ExecnoteReader/Sources")
    let userProfileURL = userPhotosURL.appendingPathComponent("aaaaa.txt")

    if !fileManager.fileExists(atPath: userPhotosURL.path) {
        do {
            try fileManager.createDirectory(at: userPhotosURL, withIntermediateDirectories: true, attributes: nil)
            print("Diretório criado em: \(userPhotosURL.path)")
        } catch {
            print("Erro ao criar diretório: \(error)")
            return
        }
    }

    do {
        try content.write(to: userProfileURL, atomically: true, encoding: .utf8)
        print("Arquivo escrito com sucesso em: \(userProfileURL.path)")
    } catch {
        print("Erro ao escrever no arquivo: \(error)")
    }
}
