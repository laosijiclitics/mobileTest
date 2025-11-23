//
//  DataListViewCell.swift
//  FunctionTest
//
//  Created by f d on 2025/11/23.
//

import SwiftUI

struct DataListViewCell: View {
    let model: DataListViewModel.DataListViewSegmentsModel
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(model.originAndDestinationPair?.originCity ?? "")
                .font(.system(size: 15))
                .foregroundColor(.black)
            
            Text(model.originAndDestinationPair?.destinationCity ?? "")
                .font(.system(size: 10))
                .foregroundColor(.gray)
        }
    }
}
