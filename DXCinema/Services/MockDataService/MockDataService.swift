//
//  MockDataService.swift
//  DXCinema
//
//  Created on 2024.
//  Copyright © 2024 DXCinema. All rights reserved.
//

import Foundation

class MockDataService {
    static let shared = MockDataService()
    
    // Use mock data by default since backend is down
    var useMockData: Bool = true
    
    private init() {}
    
    // MARK: - Demo Images (using placeholder services)
    private let demoImageBase = "https://picsum.photos/400/600" // Random placeholder images
    private let demoCoverBase = "https://picsum.photos/1200/600"
    private let demoPosterBase = "https://picsum.photos/300/450"
    
    // MARK: - Demo Video URLs (using sample video services)
    private let demoVideoBase = "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/"
    
    // MARK: - Slider Data
    func getSliderData() -> SliderModel {
        return SliderModel(slider: [
            Slider(id: 1, postID: 101, title: "The Dark Knight", type: "movies", cover: demoCoverBase + "?random=1"),
            Slider(id: 2, postID: 102, title: "Inception", type: "movies", cover: demoCoverBase + "?random=2"),
            Slider(id: 3, postID: 103, title: "Interstellar", type: "movies", cover: demoCoverBase + "?random=3"),
            Slider(id: 4, postID: 201, title: "Breaking Bad", type: "series", cover: demoCoverBase + "?random=4"),
            Slider(id: 5, postID: 202, title: "Game of Thrones", type: "series", cover: demoCoverBase + "?random=5")
        ])
    }
    
    // MARK: - Collections Data
    func getCollectionsData(page: Int) -> CollectionsModel {
        let posts: [Post] = [
            Post(id: 1, postID: 101, title: "The Dark Knight", imdbRating: "9.0", type: "movies", views: 1500000, poster: demoPosterBase + "?random=10"),
            Post(id: 2, postID: 102, title: "Inception", imdbRating: "8.8", type: "movies", views: 1200000, poster: demoPosterBase + "?random=11"),
            Post(id: 3, postID: 103, title: "Interstellar", imdbRating: "8.6", type: "movies", views: 1100000, poster: demoPosterBase + "?random=12"),
            Post(id: 4, postID: 104, title: "The Matrix", imdbRating: "8.7", type: "movies", views: 1000000, poster: demoPosterBase + "?random=13"),
            Post(id: 5, postID: 105, title: "Pulp Fiction", imdbRating: "8.9", type: "movies", views: 900000, poster: demoPosterBase + "?random=14"),
            Post(id: 6, postID: 201, title: "Breaking Bad", imdbRating: "9.5", type: "series", views: 2000000, poster: demoPosterBase + "?random=15"),
            Post(id: 7, postID: 202, title: "Game of Thrones", imdbRating: "9.3", type: "series", views: 1800000, poster: demoPosterBase + "?random=16"),
            Post(id: 8, postID: 203, title: "The Crown", imdbRating: "8.7", type: "series", views: 800000, poster: demoPosterBase + "?random=17"),
            Post(id: 9, postID: 204, title: "Stranger Things", imdbRating: "8.7", type: "series", views: 1700000, poster: demoPosterBase + "?random=18"),
            Post(id: 10, postID: 205, title: "The Office", imdbRating: "8.9", type: "series", views: 1600000, poster: demoPosterBase + "?random=19")
        ]
        
        let collections: [CollectionsDatum] = [
            CollectionsDatum(id: 1, label: "Popular Movies", type: .movies, posts: Array(posts.prefix(5))),
            CollectionsDatum(id: 2, label: "Top Rated Series", type: .series, posts: Array(posts.suffix(5))),
            CollectionsDatum(id: 3, label: "Trending Now", type: .movies, posts: posts),
            CollectionsDatum(id: 4, label: "New Releases", type: .movies, posts: Array(posts.prefix(3)))
        ]
        
        return CollectionsModel(collections: Collections(
            data: collections,
            next: page < 3 ? "\(page + 1)" : nil,
            total: 50,
            currentPage: page,
            lastPage: 3,
            hasMorePages: page < 3
        ))
    }
    
    // MARK: - Movie Details Data
    func getMovieDetailsData(movieId: Int) -> MovieDetailsModel {
        let movie = Movie(
            id: movieId,
            postID: movieId,
            title: "The Dark Knight",
            imdbRating: "9.0",
            views: 1500000,
            poster: demoPosterBase + "?random=20",
            cover: demoCoverBase + "?random=21",
            released: "2008-07-18",
            year: 2008,
            rated: "PG-13",
            runtime: 152,
            plot: "When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.",
            trailer: demoVideoBase + "BigBuckBunny.mp4",
            genres: [
                Property(id: 1, name: "Action", image: nil, postCounter: 150),
                Property(id: 2, name: "Crime", image: nil, postCounter: 120),
                Property(id: 3, name: "Drama", image: nil, postCounter: 200)
            ],
            countries: [
                Property(id: 1, name: "USA", image: nil, postCounter: 500),
                Property(id: 2, name: "UK", image: nil, postCounter: 300)
            ],
            productions: [
                Property(id: 1, name: "Warner Bros", image: nil, postCounter: 250),
                Property(id: 2, name: "Legendary Pictures", image: nil, postCounter: 180)
            ],
            actors: [
                Property(id: 1, name: "Christian Bale", image: demoImageBase + "?random=30", postCounter: 50),
                Property(id: 2, name: "Heath Ledger", image: demoImageBase + "?random=31", postCounter: 30),
                Property(id: 3, name: "Aaron Eckhart", image: demoImageBase + "?random=32", postCounter: 25),
                Property(id: 4, name: "Michael Caine", image: demoImageBase + "?random=33", postCounter: 40)
            ],
            directors: [
                Property(id: 1, name: "Christopher Nolan", image: demoImageBase + "?random=34", postCounter: 20)
            ],
            writers: [
                Property(id: 1, name: "Jonathan Nolan", image: nil, postCounter: 15),
                Property(id: 2, name: "Christopher Nolan", image: nil, postCounter: 20)
            ],
            videos: [
                Video(id: 1, quality: "1080p", url: demoVideoBase + "BigBuckBunny.mp4"),
                Video(id: 2, quality: "720p", url: demoVideoBase + "ElephantsDream.mp4"),
                Video(id: 3, quality: "480p", url: demoVideoBase + "ForBiggerBlazes.mp4")
            ],
            subtitles: [
                Subtitle(id: 1, label: "English", url: "https://example.com/subtitles/en.srt"),
                Subtitle(id: 2, label: "Spanish", url: "https://example.com/subtitles/es.srt"),
                Subtitle(id: 3, label: "French", url: "https://example.com/subtitles/fr.srt")
            ]
        )
        
        return MovieDetailsModel(movie: movie)
    }
    
    // MARK: - Series Details Data
    func getSeriesDetailsData(seriesId: Int) -> SeriesDetailsModel {
        let series = Series(
            id: seriesId,
            postID: seriesId,
            title: "Breaking Bad",
            imdbRating: "9.5",
            views: 2000000,
            poster: demoPosterBase + "?random=40",
            released: "2008-01-20",
            year: 2008,
            rated: "TV-MA",
            plot: "A high school chemistry teacher turned methamphetamine manufacturer partners with a former student.",
            genres: [
                Property(id: 1, name: "Crime", image: nil, postCounter: 120),
                Property(id: 2, name: "Drama", image: nil, postCounter: 200),
                Property(id: 3, name: "Thriller", image: nil, postCounter: 100)
            ],
            countries: [
                Property(id: 1, name: "USA", image: nil, postCounter: 500)
            ],
            productions: [
                Property(id: 1, name: "Sony Pictures", image: nil, postCounter: 200)
            ],
            actors: [
                Property(id: 1, name: "Bryan Cranston", image: demoImageBase + "?random=50", postCounter: 60),
                Property(id: 2, name: "Aaron Paul", image: demoImageBase + "?random=51", postCounter: 45)
            ],
            directors: [
                Property(id: 1, name: "Vince Gilligan", image: demoImageBase + "?random=52", postCounter: 25)
            ],
            writers: []
        )
        
        return SeriesDetailsModel(series: series)
    }
    
    // MARK: - Seasons Data
    func getSeasonsData(seriesId: Int) -> SeasonsModel {
        let seasons: [Season] = [
            Season(id: 1, postID: seriesId, title: "Season 1", imdbRating: "9.0", views: 500000, trailer: demoVideoBase + "BigBuckBunny.mp4", cover: demoCoverBase + "?random=60"),
            Season(id: 2, postID: seriesId, title: "Season 2", imdbRating: "9.2", views: 600000, trailer: demoVideoBase + "ElephantsDream.mp4", cover: demoCoverBase + "?random=61")
        ]
        
        return SeasonsModel(seasons: seasons)
    }
    
    // MARK: - Episodes Data
    func getEpisodesData(seasonId: Int) -> EpisodesModel {
        let episodes: [Episode] = [
            Episode(id: 1, postID: seasonId, title: "Pilot", views: 100000, runtime: 58, videos: [
                Video(id: 1, quality: "1080p", url: demoVideoBase + "BigBuckBunny.mp4"),
                Video(id: 2, quality: "720p", url: demoVideoBase + "ElephantsDream.mp4")
            ], subtitles: [
                Subtitle(id: 1, label: "English", url: "https://example.com/subtitles/en.srt"),
                Subtitle(id: 2, label: "Spanish", url: "https://example.com/subtitles/es.srt")
            ]),
            Episode(id: 2, postID: seasonId, title: "Cat's in the Bag...", views: 95000, runtime: 48, videos: [
                Video(id: 1, quality: "1080p", url: demoVideoBase + "ForBiggerBlazes.mp4")
            ], subtitles: [
                Subtitle(id: 1, label: "English", url: "https://example.com/subtitles/en.srt")
            ])
        ]
        
        return EpisodesModel(episodes: episodes)
    }
    
    // MARK: - Related Content Data
    func getRelatedData(contentId: Int, type: String) -> RelatedModel {
        let results: [Result] = [
            Result(id: 1, postID: 101, title: "Batman Begins", imdbRating: "8.2", type: type, views: 800000, poster: demoPosterBase + "?random=70"),
            Result(id: 2, postID: 102, title: "The Dark Knight Rises", imdbRating: "8.4", type: type, views: 900000, poster: demoPosterBase + "?random=71"),
            Result(id: 3, postID: 103, title: "Inception", imdbRating: "8.8", type: type, views: 1200000, poster: demoPosterBase + "?random=72"),
            Result(id: 4, postID: 104, title: "Interstellar", imdbRating: "8.6", type: type, views: 1100000, poster: demoPosterBase + "?random=73")
        ]
        
        return RelatedModel(result: results)
    }
    
    // MARK: - Search Results Data
    func getSearchResults(query: String) -> ResultModel {
        let data: [Datum] = [
            Datum(id: 1, postID: 101, title: "The Dark Knight", imdbRating: "9.0", type: "movies", views: 1500000, poster: demoPosterBase + "?random=80"),
            Datum(id: 2, postID: 102, title: "Inception", imdbRating: "8.8", type: "movies", views: 1200000, poster: demoPosterBase + "?random=81"),
            Datum(id: 3, postID: 201, title: "Breaking Bad", imdbRating: "9.5", type: "series", views: 2000000, poster: demoPosterBase + "?random=82")
        ]
        
        let results = Results(
            data: data,
            next: nil,
            total: data.count,
            currentPage: 1,
            lastPage: 1,
            hasMorePages: false
        )
        
        return ResultModel(result: results)
    }
    
    // MARK: - Genres Data
    func getGenresData() -> GenresModel {
        let genres: [Property] = [
            Property(id: 1, name: "Action", image: nil, postCounter: 150),
            Property(id: 2, name: "Comedy", image: nil, postCounter: 120),
            Property(id: 3, name: "Drama", image: nil, postCounter: 200),
            Property(id: 4, name: "Thriller", image: nil, postCounter: 100),
            Property(id: 5, name: "Horror", image: nil, postCounter: 80)
        ]
        
        return GenresModel(genres: genres)
    }
    
    // MARK: - Countries Data
    func getCountriesData() -> CountriesModel {
        let countries: [Property] = [
            Property(id: 1, name: "USA", image: "https://flagcdn.com/w40/us.png", postCounter: 500),
            Property(id: 2, name: "UK", image: "https://flagcdn.com/w40/gb.png", postCounter: 300),
            Property(id: 3, name: "France", image: "https://flagcdn.com/w40/fr.png", postCounter: 200),
            Property(id: 4, name: "Germany", image: "https://flagcdn.com/w40/de.png", postCounter: 150),
            Property(id: 5, name: "Japan", image: "https://flagcdn.com/w40/jp.png", postCounter: 180),
            Property(id: 6, name: "South Korea", image: "https://flagcdn.com/w40/kr.png", postCounter: 120),
            Property(id: 7, name: "India", image: "https://flagcdn.com/w40/in.png", postCounter: 250),
            Property(id: 8, name: "Spain", image: "https://flagcdn.com/w40/es.png", postCounter: 140),
            Property(id: 9, name: "Italy", image: "https://flagcdn.com/w40/it.png", postCounter: 160),
            Property(id: 10, name: "Canada", image: "https://flagcdn.com/w40/ca.png", postCounter: 110)
        ]
        
        return CountriesModel(countries: countries)
    }
    
    // MARK: - Actors Data
    func getActorsData() -> ActorsModel {
        let actors: [Property] = [
            Property(id: 1, name: "Christian Bale", image: demoImageBase + "?random=200", postCounter: 45),
            Property(id: 2, name: "Tom Hanks", image: demoImageBase + "?random=201", postCounter: 60),
            Property(id: 3, name: "Leonardo DiCaprio", image: demoImageBase + "?random=202", postCounter: 55),
            Property(id: 4, name: "Meryl Streep", image: demoImageBase + "?random=203", postCounter: 50),
            Property(id: 5, name: "Robert Downey Jr.", image: demoImageBase + "?random=204", postCounter: 40),
            Property(id: 6, name: "Scarlett Johansson", image: demoImageBase + "?random=205", postCounter: 35),
            Property(id: 7, name: "Brad Pitt", image: demoImageBase + "?random=206", postCounter: 48),
            Property(id: 8, name: "Emma Stone", image: demoImageBase + "?random=207", postCounter: 30),
            Property(id: 9, name: "Ryan Gosling", image: demoImageBase + "?random=208", postCounter: 32),
            Property(id: 10, name: "Jennifer Lawrence", image: demoImageBase + "?random=209", postCounter: 38)
        ]
        
        return ActorsModel(actors: actors)
    }
    
    // MARK: - Directors Data
    func getDirectorsData() -> DirectorsModel {
        let directors: [Property] = [
            Property(id: 1, name: "Christopher Nolan", image: demoImageBase + "?random=210", postCounter: 25),
            Property(id: 2, name: "Steven Spielberg", image: demoImageBase + "?random=211", postCounter: 40),
            Property(id: 3, name: "Martin Scorsese", image: demoImageBase + "?random=212", postCounter: 35),
            Property(id: 4, name: "Quentin Tarantino", image: demoImageBase + "?random=213", postCounter: 20),
            Property(id: 5, name: "Denis Villeneuve", image: demoImageBase + "?random=214", postCounter: 15),
            Property(id: 6, name: "Ridley Scott", image: demoImageBase + "?random=215", postCounter: 30),
            Property(id: 7, name: "David Fincher", image: demoImageBase + "?random=216", postCounter: 18),
            Property(id: 8, name: "Alfonso Cuarón", image: demoImageBase + "?random=217", postCounter: 12),
            Property(id: 9, name: "Damien Chazelle", image: demoImageBase + "?random=218", postCounter: 10),
            Property(id: 10, name: "Greta Gerwig", image: demoImageBase + "?random=219", postCounter: 8)
        ]
        
        return DirectorsModel(directors: directors)
    }
    
    // MARK: - Writers Data
    func getWritersData() -> WritersModel {
        let writers: [Property] = [
            Property(id: 1, name: "Aaron Sorkin", image: demoImageBase + "?random=220", postCounter: 22),
            Property(id: 2, name: "Charlie Kaufman", image: demoImageBase + "?random=221", postCounter: 15),
            Property(id: 3, name: "Quentin Tarantino", image: demoImageBase + "?random=222", postCounter: 20),
            Property(id: 4, name: "Christopher Nolan", image: demoImageBase + "?random=223", postCounter: 18),
            Property(id: 5, name: "Noah Baumbach", image: demoImageBase + "?random=224", postCounter: 12),
            Property(id: 6, name: "Greta Gerwig", image: demoImageBase + "?random=225", postCounter: 10),
            Property(id: 7, name: "Jordan Peele", image: demoImageBase + "?random=226", postCounter: 8),
            Property(id: 8, name: "Alex Garland", image: demoImageBase + "?random=227", postCounter: 9),
            Property(id: 9, name: "Taika Waititi", image: demoImageBase + "?random=228", postCounter: 11),
            Property(id: 10, name: "Bong Joon-ho", image: demoImageBase + "?random=229", postCounter: 7)
        ]
        
        return WritersModel(writers: writers)
    }
    
    // MARK: - Productions Data
    func getProductionsData() -> ProductionsModel {
        let productions: [Property] = [
            Property(id: 1, name: "Warner Bros.", image: demoImageBase + "?random=230", postCounter: 200),
            Property(id: 2, name: "Universal Pictures", image: demoImageBase + "?random=231", postCounter: 180),
            Property(id: 3, name: "Paramount Pictures", image: demoImageBase + "?random=232", postCounter: 150),
            Property(id: 4, name: "20th Century Studios", image: demoImageBase + "?random=233", postCounter: 120),
            Property(id: 5, name: "Sony Pictures", image: demoImageBase + "?random=234", postCounter: 140),
            Property(id: 6, name: "Disney", image: demoImageBase + "?random=235", postCounter: 160),
            Property(id: 7, name: "Netflix", image: demoImageBase + "?random=236", postCounter: 100),
            Property(id: 8, name: "A24", image: demoImageBase + "?random=237", postCounter: 80),
            Property(id: 9, name: "Lionsgate", image: demoImageBase + "?random=238", postCounter: 90),
            Property(id: 10, name: "Focus Features", image: demoImageBase + "?random=239", postCounter: 70)
        ]
        
        return ProductionsModel(productions: productions)
    }
    
    // MARK: - Filter Results Data
    func getFilterResultsData(type: String, genreId: Int, countryId: Int, page: Int) -> ResultModel {
        let data: [Datum] = [
            Datum(id: 1, postID: 101, title: "The Dark Knight", imdbRating: "9.0", type: type, views: 1500000, poster: demoPosterBase + "?random=120"),
            Datum(id: 2, postID: 102, title: "Inception", imdbRating: "8.8", type: type, views: 1200000, poster: demoPosterBase + "?random=121"),
            Datum(id: 3, postID: 103, title: "Interstellar", imdbRating: "8.6", type: type, views: 1100000, poster: demoPosterBase + "?random=122")
        ]
        
        let results = Results(
            data: data,
            next: page < 3 ? "\(page + 1)" : nil,
            total: 30,
            currentPage: page,
            lastPage: 3,
            hasMorePages: page < 3
        )
        
        return ResultModel(result: results)
    }
    
    
    // MARK: - Feedback Services Data
    func getFeedbackServices() -> ServicesModel {
        return ServicesModel(services: [
            "Streaming Quality",
            "Video Playback",
            "Subtitles",
            "Search Functionality",
            "User Interface",
            "Content Library"
        ])
    }
    
    // MARK: - Notifications Data
    func getNotificationsData() -> NotificationModel {
        let notifications: [Notification] = [
            Notification(id: 1, title: "New Movie Added", body: "The Dark Knight is now available", modelType: "movies", modelID: 101, image: demoImageBase + "?random=100"),
            Notification(id: 2, title: "New Episode", body: "Breaking Bad S01E02 is now available", modelType: "series", modelID: 201, image: demoImageBase + "?random=101")
        ]
        
        return NotificationModel(notifications: notifications)
    }
    
    // MARK: - Posts Data
    func getPostsData() -> PostsModel {
        let posts: [Datum] = [
            Datum(id: 1, postID: 101, title: "Welcome to DXCinema", imdbRating: nil, type: "movies", views: 0, poster: demoImageBase + "?random=110"),
            Datum(id: 2, postID: 102, title: "New Features Available", imdbRating: nil, type: "series", views: 0, poster: demoImageBase + "?random=111")
        ]
        
        return PostsModel(result: posts)
    }
    
    // MARK: - Feedback Response
    func getFeedbackResponse() -> FeedbackModel {
        return FeedbackModel(msg: "Thank you for your feedback!")
    }
    
    // MARK: - Search Suggestions Data
    func getSearchSuggestions(query: String) -> SuggestionModel {
        let suggestions: [Suggestion] = [
            Suggestion(title: "The Dark Knight", type: "movies"),
            Suggestion(title: "Dark", type: "series"),
            Suggestion(title: "Dark Matter", type: "series"),
            Suggestion(title: "Dark Water", type: "movies")
        ]
        
        return SuggestionModel(suggestion: suggestions)
    }
}
