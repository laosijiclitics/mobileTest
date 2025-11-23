//
//  FunctionTestApp.swift
//  FunctionTest
//
//  Created by f d on 2025/11/23.
//

import SwiftUI

@main
struct FunctionTestApp: App {
    var body: some Scene {
        WindowGroup {
            DataListView(viewModel: DataListViewVM(id: ""))
        }
    }
}
