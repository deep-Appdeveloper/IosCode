//
//  Untitled.swift
//  SocialApp
//
//  Created by deepak saini on 06/11/25.
//

import Foundation
import UIKit

final class MediaStorageService {
    static let shared = MediaStorageService()

    private init() {}

    func saveImage(_ image: UIImage, filename: String = UUID().uuidString) throws -> String {
        guard let data = image.jpegData(compressionQuality: 0.85) else { throw NSError(domain: "ImageEncoding", code: -1) }
        let url = try mediaDirectory().appendingPathComponent("\(filename).jpg")
        try data.write(to: url)
        return url.path
    }

    func saveVideo(from url: URL, filename: String = UUID().uuidString) throws -> String {
        let dest = try mediaDirectory().appendingPathComponent("\(filename).mp4")
        if FileManager.default.fileExists(atPath: dest.path) { try FileManager.default.removeItem(at: dest) }
        try FileManager.default.copyItem(at: url, to: dest)
        return dest.path
    }

    func mediaDirectory() throws -> URL {
        let fm = FileManager.default
        let dir = fm.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("Media")
        if !fm.fileExists(atPath: dir.path) { try fm.createDirectory(at: dir, withIntermediateDirectories: true) }
        return dir
    }
}
