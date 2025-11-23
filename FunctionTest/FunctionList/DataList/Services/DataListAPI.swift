//
//  DataListAPI.swift
//  FunctionTest
//
//  Created by f d on 2025/11/23.
//

import Foundation

struct DataListAPI: Codable {
    let id: String
    
    var path: String {
        API.dataListDataProvider
    }
    
    // 网络层有通用外层结构（code、msg、data），这里简化处理
    func request() async throws -> DataListViewModel? {
        if let cachedModel: DataListViewModel = DataManager.shared.read(for: API.dataListDataProvider) {
            return cachedModel
        }
        // 省略网络请求相关代码，以及对应的错误处理
        let model = DataListViewModel.defaultModel
        do {
            let data = try JSONEncoder().encode(model)
            if let str = String(data: data, encoding: .utf8) {
                print("dataProvider请求成功：\(str)")
                DataManager.shared.write(key: API.dataListDataProvider, value: model, expiryTime: model.expiryTime ?? "")
            }
        } catch {
            print("dataProvider请求失败，\(error.localizedDescription)")
            throw error
        }
        return model
    }
}


