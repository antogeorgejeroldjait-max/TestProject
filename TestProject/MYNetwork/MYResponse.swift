//
//  MYResponse.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 30/07/25.
//


import Foundation
import UIKit

struct NewsResponse: Codable {
    let status: String
    let totalResults: Int
    let articles: [Article]
}

struct Article: Codable {
    let source: Source
    let author: String?
    let title: String
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: String
}

struct Source: Codable {
    let id: String?
    let name: String
}
