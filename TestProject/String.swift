//
//  String.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 30/07/25.
//

import Foundation

class Strings {
    static let awsAlgorithm = "AWS4-HMAC-SHA256"
    static let awsTerminationString = "aws4_request"
    static let awsSignedHeaders = "host;x-amz-date"
    static let contentTypeJSON = "application/json"
    
    static let amzDateHeader = "x-amz-date"
    static let apiKeyHeader = "x-api-key"
    static let awsDateFormat = "yyyyMMdd'T'HHmmss'Z'"
    static let awsRegion = "us-east-1"
    static let awsService = "execute-api"
    static let awsAccessKey = "AWS_ACCESS_KEY_ID"
    static let awsSecretKey = "AWS_SECRET_KEY"
    static let apiKey = "API_KEY"
    static let hostHeader = "host"
    static let httpGet = "GET"
//    static func awsHMACKey(_ secretKey: String) -> String {
//        return "AWS4\(secretKey)"
//    }
//    
//    static func bearer(_ token: String) -> String {
//        return "Bearer \(token)"
//    }
//    
//    static func telePhone(_ phone: String) -> String {
//        return "tel://\(phone)"
//    }
//    
//    static func email(_ mail: String) -> String {
//        return "mailto://\(mail)"
//    }
    
    static let serviceDetails = "Service Details"
    static let unLimited = "Unlimited"
    static let giftCard = "Gift Card"
    static let one = "1"
    static let spinner = "Spinner"
    static let sendGridEndpoint = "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"
    static let planSelected = "Plan Selected"
    static let moreDetails = "More Details"
    static let searchIcon = "magnifyingglass"
    static let micIcon =  "mic.fill"
    static let defaultLocale = "en-US"
    static let searchPlaceholder = "Search City, State, ZIP Code"
    static let startRecordingMessage = "Start Recording"
    static let endRecordingMessage = "End Recording"
    
    
    
}
extension Strings {
    static let initCodeError =  "init(coder:) has not been implemented"
    static let authFirstName = "Enter First Name"
    static let authLastName = "Enter Last Name"
    static let authEmail = "Enter Email"
    static let downloadedImage = "Image downloaded successfully."
    static let home = "Home"
    static let locations = "Locations"
    static let purchase = "Purchase"
    static let more = "More"
    static let removeNotification = "Remove Notification"
    
    
    
    // setting screen
    
    static let darkModeTitle = "Select a theme"
    static let deviceDefault = "DEVICE DEFAULT"
    static let lightModeText = "LIGHT"
    static let darkModeText = "DARK"
    static let notificationText = "Notification"
    
}



