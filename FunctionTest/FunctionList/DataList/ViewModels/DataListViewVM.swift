//
//  DataListViewVM.swift
//  FunctionTest
//
//  Created by f d on 2025/11/23.
//

import Foundation

class DataListViewVM: ObservableObject {
    @Published var dataSource = DataListViewModel.defaultModel
    @Published var isLoading = false
    var isNoNetwork = false
    var errMsg = ""
    // 可能的参数
    let id: String
    
    init(id: String) {
        self.id = id
    }
    
    func fetchDataListData() {
        isNoNetwork = false
        isLoading = true

        Task {
            do {
                try await Task.sleep(nanoseconds: 5000000000)
                let response = try await DataListAPI(id: id).request()
                guard let response else {
                    await MainActor.run {
                        errMsg = "网络错误"
                        isNoNetwork = true
                        isLoading = false
                    }
                    return
                }
                await MainActor.run {
                    if let jsonData = try? JSONEncoder().encode(response) {
                        debugPrint("请求成功：\(String(data: jsonData, encoding: .utf8) ?? "")")
                    }
                    dataSource = response
                    isLoading = false
                }
            } catch {
                await MainActor.run {
                    errMsg = "网络错误"
                    isNoNetwork = true
                    isLoading = false
                }
            }
        }
    }
}
