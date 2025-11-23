//
//  CacheManager.swift
//  FunctionTest
//
//  Created by f d on 2025/11/23.
//

import Foundation

class DataManager {
    static let shared = DataManager()
    
    private init() {}
    
    func write<T: Codable>(key: String, value: T, expiryTime: String) {
        let cacheData = CachedData(expiryTime: expiryTime, value: value)
        if let url = cacheUrl(for: key),
           let jsonData = try? JSONEncoder().encode(cacheData) {
            try? jsonData.write(to: url)
        }
    }
    
    func read<T: Codable>(for key: String) -> T? {
        guard let url = cacheUrl(for: key),
              let cachedData = try? Data(contentsOf: url),
              let model = try? JSONDecoder().decode(CachedData<T>.self, from: cachedData) else {
            return nil
        }
        let now = Date().timeIntervalSince1970
        if !model.expiryTime.isEmpty,
           let expiry = TimeInterval(model.expiryTime), expiry < now {
            return nil
        }
        return model.value
    }
    
    private func cacheUrl(for key: String) -> URL? {
        let documentPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first?.appendingPathComponent("\(key).json")
        print("CacheManager.cacheUrl:\(documentPath?.absoluteString ?? "路径错误")")
        return documentPath
    }
    
    struct CachedData<T: Codable>: Codable {
        let expiryTime: String
        let value: T
    }
}
