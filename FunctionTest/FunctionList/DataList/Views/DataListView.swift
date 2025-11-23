//
//  DataListView.swift
//  FunctionTest
//
//  Created by f d on 2025/11/23.
//

import SwiftUI

struct DataListView: View {
    @StateObject var viewModel: DataListViewVM
    
    var body: some View {
        VStack(spacing: 0) {
            if !viewModel.isLoading {
                if !viewModel.isNoNetwork {
                    dataView
                } else {
                    noNetworkView
                }
            } else {
                ProgressView()
            }
        }
        .onAppear {
            viewModel.fetchDataListData()
        }
    }
    
    private var dataView: some View {
        List {
            ForEach(viewModel.dataSource.segments ?? [], id: \.id) { model in
                DataListViewCell(model: model)
                    .onTapGesture {
                        // TODO：点击事件
                    }
            }
        }
    }
    
    private var noNetworkView: some View {
        VStack {
            Text(viewModel.errMsg)
                .font(.system(size: 14))
                .foregroundColor(.black)
            Button {
                viewModel.fetchDataListData()
            } label: {
                Text("点击重试")
                    .font(.system(size: 14))
                    .foregroundColor(.white)
                    .padding(10)
            }
            .background(Color.black)
            .cornerRadius(8)
        }
    }
}

#Preview {
    DataListView(viewModel: DataListViewVM(id: ""))
}
