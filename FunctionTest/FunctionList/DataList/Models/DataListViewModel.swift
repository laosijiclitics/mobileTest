//
//  DataListViewModel.swift
//  FunctionTest
//
//  Created by f d on 2025/11/23.
//

import Foundation

struct DataListViewModel: Codable {
    let shipReference: String?
    let shipToken: String?
    let canIssueTicketChecking: Bool?
    let expiryTime: String?
    let duration: Int?
    let segments: [DataListViewSegmentsModel]?
    
    struct DataListViewSegmentsModel: Codable {
        let id: Int?
        let originAndDestinationPair: DataListViewOriginandModel?
    }

    struct DataListViewOriginandModel: Codable {
        let destination: DataListViewDestinationModel?
        let destinationCity: String?
        let origin: DataListViewOriginModel?
        let originCity: String?
    }

    struct DataListViewDestinationModel: Codable {
        let code: String?
        let displayName: String?
        let url: String?
    }

    struct DataListViewOriginModel: Codable {
        let code: String?
        let displayName: String?
        let url: String?
    }
}

extension DataListViewModel {
    static var defaultModel: DataListViewModel {
        guard let url = Bundle.main.url(forResource: "booking", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let model = try? JSONDecoder().decode(DataListViewModel.self, from: data) else {
            return DataListViewModel(shipReference: "", shipToken: "", canIssueTicketChecking: false, expiryTime: "", duration: 0, segments: nil)
        }
        return model
    }
}
