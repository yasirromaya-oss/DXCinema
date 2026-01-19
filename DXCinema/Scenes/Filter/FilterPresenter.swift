//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class FilterPresenter: FilterPresenterProtocol, FilterInteractorOutputProtocol{
    
    weak var view: FilterViewProtocol?
    var interactor: FilterInteractorInputProtocol?
    var router: FilterRouterProtocol?
    
    
    
    init(view: FilterViewProtocol, interactor: FilterInteractorInputProtocol, router: FilterRouterProtocol) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }
    
    
    private var genre = [Property]()
    private var countries = [Property]()
    private var productions = [Property]()
    private var writers = [Property]()
    private var actors = [Property]()
    private var directors = [Property]()
    
    private var sortDataModel = [SortDataModel]()
    private var sortByDataModel = [SortByDataModel]()
    
    private var genreCell: FilterGenreCellView?
    private var countriesCell: FilterCountriesCellView?
    private var productionsCell: FilterProductionsCellView?
    private var writersCell: FilterWritersCellView?
    private var actorsCell: FilterActorsCellView?
    private var directorsCell: FilterDirectorsCellView?
    
    private var sortSelectedPosition = 0
    private var sortByriesSelectedPosition = 1
    
    private var type:String?
    private var propertyType = [String]()
    private var propertyID = [Int]()
    private var sortType: String?
    private var sortBy: String?
    
    var numberOfSection: Int {
        return genre.count == 0 ? 0 : 7
    }
    
    var numberOfGenre: Int {
        return genre.count
    }
    
    var numberOfCountries: Int {
        return countries.count
    }
    
    var numberOfProductions: Int{
        return productions.count
    }
    
    var numberOfWriters: Int{
        return writers.count
    }
    
    var numberOfActors: Int{
        return actors.count
    }
    
    var numberOfDirectors: Int{
        return directors.count
    }
    
    func viewDidLoad() {
        view?.showLoadingIndicator()
        
        if genre.count > 0 {
            genre.removeAll()
        }
        
        if countries.count > 0 {
            countries.removeAll()
        }
        
        if productions.count > 0 {
            productions.removeAll()
        }
        
        if writers.count > 0 {
            writers.removeAll()
        }
        
        if actors.count > 0 {
            actors.removeAll()
        }
        
        if directors.count > 0 {
            directors.removeAll()
        }
        
        
        interactor?.getGenre()
        
        
        interactor?.getSort()
        interactor?.getSortBy()
        
    }
    
    func reloadData() {
        view?.reloadData()
    }
    
    func genreFetchedSuccessfully(items: [Property]) {
        self.genre = items
        interactor?.getCountries()
    }
    
    func genreFetchingFailed(withError error: Error) {
        interactor?.getCountries()
    }
    
    func countriesFetchedSuccessfully(items: [Property]) {
        self.countries = items
        interactor?.getProductions()
    }
    
    func countriesFetchingFailed(withError error: Error) {
        interactor?.getProductions()
    }
    
    func productionsFetchedSuccessfully(items: [Property]) {
        self.productions = items
        interactor?.getWriters()
    }
    
    func productionsFetchingFailed(withError error: Error) {
        interactor?.getWriters()
    }
    
    func writersFetchedSuccessfully(items: [Property]) {
        self.writers = items
        interactor?.getActors()
    }
    
    func writersFetchingFailed(withError error: Error) {
        interactor?.getActors()
    }
    
    func actorsFetchedSuccessfully(items: [Property]) {
        self.actors = items
        interactor?.getDirectors()
    }
    
    func actorsFetchingFailed(withError error: Error) {
        interactor?.getDirectors()
    }
    
    func directorsFetchedSuccessfully(items: [Property]) {
        self.directors = items
        view?.reloadData()
        view?.hideLoadingIndicator()
    }
    
    func directorsFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func sortFetchedSuccessfully(items: [SortDataModel]) {
        self.sortDataModel = items
    }
    
    func sortByFetchedSuccessfully(items: [SortByDataModel]) {
        self.sortByDataModel = items
    }
    
    
    func genreConfigure(cell: FilterGenreCellView) {
        if numberOfGenre > 0 {
            let viewModel = FilterGenreViewModel(presenter: self, datum: genre, selectedPosition: -1)
            cell.configure(viewModel: viewModel)
            if genreCell == nil { genreCell = cell }
        }
    }
    
    
    func countriesConfigure(cell: FilterCountriesCellView) {
        if numberOfCountries > 0 {
            let viewModel = FilterCountriesViewModel(presenter: self, datum: countries, selectedPosition: -1)
            cell.configure(viewModel: viewModel)
            if countriesCell == nil { countriesCell = cell }
        }
    }
    
    func productionsConfigure(cell: FilterProductionsCellView) {
        if numberOfProductions > 0 {
            let viewModel = FilterProductionsViewModel(presenter: self, datum: productions, selectedPosition: -1)
            cell.configure(viewModel: viewModel)
            if productionsCell == nil { productionsCell = cell }
        }
    }
    
    func writersConfigure(cell: FilterWritersCellView) {
        if numberOfWriters > 0 {
            let viewModel = FilterWritersViewModel(presenter: self, datum: writers, selectedPosition: -1)
            cell.configure(viewModel: viewModel)
            if writersCell == nil { writersCell = cell }
        }
    }
    
    func actorsConfigure(cell: FilterActorsCellView) {
        if numberOfActors > 0 {
            let viewModel = FilterActorsViewModel(presenter: self, datum: actors, selectedPosition: -1)
            cell.configure(viewModel: viewModel)
            if actorsCell == nil { actorsCell = cell }
        }
    }
    
    func directorsConfigure(cell: FilterDirectorsCellView) {
        if numberOfDirectors > 0 {
            let viewModel = FilterDirectorsViewModel(presenter: self, datum: directors, selectedPosition: -1)
            cell.configure(viewModel: viewModel)
            if directorsCell == nil { directorsCell = cell }
        }
    }
    
    
    func sortConfigure(cell: FilterSortCellView) {
        let viewModel = FilterSortViewModel(presenter: self, sort: sortDataModel, sortBy: sortByDataModel, sortPosition: sortSelectedPosition, sortByPosition: sortByriesSelectedPosition)
        cell.configure(viewModel: viewModel)
    }
    
    func actionConfigure(cell: FilterActionCellView) {
        
    }
    
    
    func genreCellDidClicked(indexPath: IndexPath) {
       
    }
    
    func countriesCellDidClicked(indexPath: IndexPath) {
     
    }
    
    func productionsCellDidClicked(indexPath: IndexPath) {
       
    }
    
    func writersCellDidClicked(indexPath: IndexPath) {
        
    }
    
    func actorsCellDidClicked(indexPath: IndexPath) {
      
    }
    
    func directorsCellDidClicked(indexPath: IndexPath) {
        
    }
    
    
    func sortDidSelect(index: Int) {
        sortSelectedPosition = index
        sortType = sortDataModel[index].sortValue
        view?.reloadData()
    }
    
    func sortByDidSelect(index: Int) {
        sortByriesSelectedPosition = index
        sortBy = sortByDataModel[index].sortByValue
        view?.reloadData()
    }
    
    func doneAction() {
        preperProperties()
        let model = FilterModel(type: type, propertyType: propertyType, propertyID: propertyID, sortType: sortType, sortBy: sortBy)

        view?.filterDone(filterModel: model)
    }
    
    func preperProperties(){
        let genreIndexPaths = genreCell?.getSelectedIndexPaths()
        let countriesIndexPaths = countriesCell?.getSelectedIndexPaths()
        let productionsIndexPaths = productionsCell?.getSelectedIndexPaths()
        let writersIndexPaths = writersCell?.getSelectedIndexPaths()
        let actorsIndexPaths = actorsCell?.getSelectedIndexPaths()
        let directorsIndexPaths = directorsCell?.getSelectedIndexPaths()
        
        if let items = genreIndexPaths {
            for item in items {
                let type = "genres"
                let id = genre[item.row].id ?? 0
                propertyType.append(type)
                propertyID.append(id)
                
            }
        }
        
        if let items = countriesIndexPaths {
            for item in items {
                let type = "countries"
                let id = countries[item.row].id ?? 0
                propertyType.append(type)
                propertyID.append(id)
            }
        }
        
        if let items = productionsIndexPaths {
            for item in items {
                let type = "productions"
                let id = productions[item.row].id ?? 0
                propertyType.append(type)
                propertyID.append(id)
            }
        }
        
        if let items = writersIndexPaths {
            for item in items {
                let type = "writers"
                let id = writers[item.row].id ?? 0
                propertyType.append(type)
                propertyID.append(id)
            }
        }
        
        if let items = actorsIndexPaths {
            for item in items {
                let type = "actors"
                let id = actors[item.row].id ?? 0
                propertyType.append(type)
                propertyID.append(id)
            }
        }
        
        
        if let items = directorsIndexPaths {
            for item in items {
                let type = "directors"
                let id = directors[item.row].id ?? 0
                propertyType.append(type)
                propertyID.append(id)
            }
        }
        
    }
    
    
}
