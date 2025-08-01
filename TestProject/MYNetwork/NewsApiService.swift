//
//  NewsApiService.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 30/07/25.
//

import Foundation
import UIKit
import Alamofire

class NewsApiService {
    
    func fetchTopHeadlines(completion: @escaping (NewsResponse?) -> Void) {
        let fullUrl = "\(ApiConstants.newsUrl)\(ApiConstants.newsApiKey)"

        AwsSignatureNetwork.shared.post(
            NewsRequest(),
            url: fullUrl,
            isLoaderRequired: true,
            responseModelType: NewsResponse.self
        ) { result in
            switch result {
            case .success(let response):
                completion(response)
            case .failure(let error):
                print("❌ API Error: \(error.localizedDescription)")
                completion(nil)
            }
        }
    }
}
