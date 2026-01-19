//
//  FeedbackNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/27/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum FeedbackNetworkRouter: URLRequestConvertible {
    
    case send(msg:String)
    case rate(message:String, rate:CGFloat)
    case request(message:String)
    case complaint(message:String, service:String)
    case services(lang:String)
    
    var url: URL {
        switch self {
        case .send:
            return URL(string: Constants.base + Constants.feedback)!
        case .rate:
            return URL(string: Constants.baseURL + Constants.rate)!
        case .request:
            return URL(string: Constants.baseURL + Constants.request)!
        case .complaint:
            return URL(string: Constants.baseURL + Constants.complaint)!
        case .services(let lang):
            var components = URLComponents(string: Constants.baseURL + Constants.services)!
            components.queryItems = [URLQueryItem(name: "lang", value: lang)]
            return components.url!
        }
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        
        switch self {
        case .send(let msg):
            urlRequest.httpMethod = "POST"
            urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
            urlRequest.httpBody = try? JSONSerialization.data(withJSONObject: ["message": msg])
        case .rate(let message, let rate):
            urlRequest.httpMethod = "POST"
            urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
            urlRequest.httpBody = try? JSONSerialization.data(withJSONObject: ["message": message, "rate": rate])
        case .request(let message):
            urlRequest.httpMethod = "POST"
            urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
            urlRequest.httpBody = try? JSONSerialization.data(withJSONObject: ["message": message])
        case .complaint(let message, let service):
            urlRequest.httpMethod = "POST"
            urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
            urlRequest.httpBody = try? JSONSerialization.data(withJSONObject: ["message": message, "service": service])
        case .services:
            urlRequest.httpMethod = "GET"
        }
        
        return urlRequest
    }
}
