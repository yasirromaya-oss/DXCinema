//
//  NetworkLayer.swift
//  VIPER
//
//  Created by Vortex on 4/7/19.
//  Copyright © 2019 Ibtdi. All rights reserved.
//

import Foundation

// Simple protocol to replace Alamofire's URLRequestConvertible
protocol URLRequestConvertible {
    func asURLRequest() throws -> URLRequest
}

class NetworkLayer {
    
    static let shared = NetworkLayer()
    private let mockService = MockDataService.shared
    
    // Use mock data by default since backend is down
    var useMockData: Bool = true
    
    func request<T: Codable>(_ request: URLRequestConvertible, decodeToType type: T.Type, completionHandler: @escaping (NetworkResult<T>) -> ()) {
        
        // Always use mock data for demo/showcase
        handleMockRequest(request, decodeToType: type, completionHandler: completionHandler)
    }
    
    private func handleMockRequest<T: Codable>(_ request: URLRequestConvertible, decodeToType type: T.Type, completionHandler: @escaping (NetworkResult<T>) -> ()) {
        // Simulate network delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            var mockData: T?
            
            // Route to appropriate mock data based on request type
            if let urlRequest = try? request.asURLRequest(),
               let url = urlRequest.url?.absoluteString {
                
                // Determine endpoint and return appropriate mock data
                if url.contains(Constants.slider) {
                    mockData = MockDataService.shared.getSliderData() as? T
                } else if url.contains(Constants.collections) {
                    // Extract page from URL if available
                    let page = self.extractPage(from: url) ?? 1
                    mockData = MockDataService.shared.getCollectionsData(page: page) as? T
                } else if url.contains(Constants.movieDetails) {
                    let movieId = self.extractId(from: url) ?? 101
                    mockData = MockDataService.shared.getMovieDetailsData(movieId: movieId) as? T
                } else if url.contains(Constants.seriesDetails) {
                    let seriesId = self.extractId(from: url) ?? 201
                    mockData = MockDataService.shared.getSeriesDetailsData(seriesId: seriesId) as? T
                } else if url.contains(Constants.related) {
                    let contentId = self.extractId(from: url) ?? 101
                    let type = self.extractType(from: url) ?? "movies"
                    mockData = MockDataService.shared.getRelatedData(contentId: contentId, type: type) as? T
                } else if url.contains(Constants.search) {
                    mockData = MockDataService.shared.getSearchResults(query: "") as? T
                } else if url.contains(Constants.filter) {
                    let type = self.extractType(from: url) ?? "movies"
                    let genreId = self.extractGenreId(from: url) ?? 0
                    let countryId = self.extractCountryId(from: url) ?? 0
                    let page = self.extractPage(from: url) ?? 1
                    mockData = MockDataService.shared.getFilterResultsData(type: type, genreId: genreId, countryId: countryId, page: page) as? T
                } else if url.contains(Constants.seasons) {
                    let seriesId = self.extractId(from: url) ?? 201
                    mockData = MockDataService.shared.getSeasonsData(seriesId: seriesId) as? T
                } else if url.contains(Constants.episodes) {
                    let seasonId = self.extractId(from: url) ?? 1
                    mockData = MockDataService.shared.getEpisodesData(seasonId: seasonId) as? T
                } else if url.contains("genres") {
                    mockData = MockDataService.shared.getGenresData() as? T
                } else if url.contains("countries") {
                    mockData = MockDataService.shared.getCountriesData() as? T
                } else if url.contains("actors") {
                    mockData = MockDataService.shared.getActorsData() as? T
                } else if url.contains("directors") {
                    mockData = MockDataService.shared.getDirectorsData() as? T
                } else if url.contains("writers") {
                    mockData = MockDataService.shared.getWritersData() as? T
                } else if url.contains("productions") {
                    mockData = MockDataService.shared.getProductionsData() as? T
                } else if url.contains(Constants.services) {
                    mockData = MockDataService.shared.getFeedbackServices() as? T
                } else if url.contains(Constants.notifications) {
                    mockData = MockDataService.shared.getNotificationsData() as? T
                } else if url.contains(Constants.posts) {
                    mockData = MockDataService.shared.getPostsData() as? T
                } else if url.contains(Constants.suggestion) {
                    mockData = MockDataService.shared.getSearchSuggestions(query: "") as? T
                } else if url.contains(Constants.rate) || url.contains(Constants.complaint) || url.contains(Constants.request) {
                    mockData = MockDataService.shared.getFeedbackResponse() as? T
                }
            }
            
            if let data = mockData {
                completionHandler(.success(data))
            } else {
                completionHandler(.failure(NSError(domain: "MockDataError", code: -1, userInfo: [NSLocalizedDescriptionKey: "Mock data not available for this endpoint"])))
            }
        }
    }
    
    // Helper methods to extract parameters from URL
    private func extractPage(from url: String) -> Int? {
        if let pageRange = url.range(of: "page=") {
            let pageString = String(url[pageRange.upperBound...])
            if let pageEnd = pageString.firstIndex(of: "&") {
                return Int(String(pageString[..<pageEnd]))
            }
            return Int(pageString)
        }
        return nil
    }
    
    private func extractId(from url: String) -> Int? {
        // Try to extract ID from URL path (e.g., /movies/101)
        let components = url.components(separatedBy: "/")
        for component in components.reversed() {
            if let id = Int(component), id > 0 {
                return id
            }
        }
        return nil
    }
    
    private func extractType(from url: String) -> String? {
        if let typeRange = url.range(of: "type=") {
            let typeString = String(url[typeRange.upperBound...])
            if let typeEnd = typeString.firstIndex(of: "&") {
                return String(typeString[..<typeEnd])
            }
            return typeString
        }
        return nil
    }
    
    private func extractGenreId(from url: String) -> Int? {
        if let genreRange = url.range(of: "genre_id=") {
            let genreString = String(url[genreRange.upperBound...])
            if let genreEnd = genreString.firstIndex(of: "&") {
                return Int(String(genreString[..<genreEnd]))
            }
            return Int(genreString)
        }
        return nil
    }
    
    private func extractCountryId(from url: String) -> Int? {
        if let countryRange = url.range(of: "country_id=") {
            let countryString = String(url[countryRange.upperBound...])
            if let countryEnd = countryString.firstIndex(of: "&") {
                return Int(String(countryString[..<countryEnd]))
            }
            return Int(countryString)
        }
        return nil
    }
}
