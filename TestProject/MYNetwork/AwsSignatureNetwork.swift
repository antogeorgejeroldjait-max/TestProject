//
//  AwsSignatureNetwork.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 30/07/25.
//

import Foundation
import Alamofire

class AwsSignatureNetwork {
    static let shared = AwsSignatureNetwork()

    private init() {}
    
    

    func post<T: Codable, U: Codable>(
        _ requestModel: T,
        url: String,
        isLoaderRequired: Bool = false,
        responseModelType: U.Type,
        completion: @escaping (Result<U, Error>) -> Void
    ) {
        // Prepare headers
        let headers: HTTPHeaders = [
            "Content-Type": "application/json"
            // Add other headers like AWS Signature if needed
        ]

        // Encode request model to JSON data
        guard let jsonData = try? JSONEncoder().encode(requestModel) else {
            completion(.failure(NSError(domain: "EncodingError", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to encode request model"])))
            return
        }

        // Create request with raw JSON data as body
        var urlRequest = URLRequest(url: URL(string: url)!)
        urlRequest.httpMethod = HTTPMethod.post.rawValue
        urlRequest.allHTTPHeaderFields = headers.dictionary
        urlRequest.httpBody = jsonData

        AF.request(urlRequest)
            .validate()
            .responseData { response in
                switch response.result {
                case .success(let data):
                    do {
                        let decodedResponse = try JSONDecoder().decode(responseModelType, from: data)
                        completion(.success(decodedResponse))
                    } catch {
                        completion(.failure(error))
                    }
                case .failure(let afError):
                    completion(.failure(afError))
                }
            }
    }
}
extension AwsSignatureNetwork {
    
    func get<U: Codable>(
        url: String,
        isLoaderRequired: Bool = false,
        responseModelType: U.Type,
        completion: @escaping (Result<U, Error>) -> Void
    ) {
        // Prepare headers
        let headers: HTTPHeaders = [
            "Content-Type": "application/json"
            // Add AWS Signature headers here if required
        ]
        
        AF.request(url, method: .get, headers: headers)
            .validate()
            .responseData { response in
                switch response.result {
                case .success(let data):
                    do {
                        let decodedResponse = try JSONDecoder().decode(responseModelType, from: data)
                        completion(.success(decodedResponse))
                    } catch {
                        completion(.failure(error))
                    }
                case .failure(let afError):
                    completion(.failure(afError))
                }
            }
    }
}
