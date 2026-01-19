//
//  FilterProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol FilterViewProtocol: AnyObject {
    var presenter: FilterPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func filterDone(filterModel: FilterModel)
    func reloadData()
}

protocol FilterPresenterProtocol: AnyObject {
    var view: FilterViewProtocol? { get set }
    var interactor: FilterInteractorInputProtocol? { get set }
    var router: FilterRouterProtocol? { get set }
    
    func viewDidLoad()
    func reloadData()
    
    var numberOfSection: Int { get }
    var numberOfGenre: Int { get }
    var numberOfCountries: Int { get }
    
    var numberOfProductions: Int { get }
    var numberOfWriters: Int { get }
    var numberOfActors: Int { get }
    var numberOfDirectors: Int { get }
    
    func genreConfigure(cell: FilterGenreCellView)
    func countriesConfigure(cell: FilterCountriesCellView)
    
    func productionsConfigure(cell: FilterProductionsCellView)
    func writersConfigure(cell: FilterWritersCellView)
    func actorsConfigure(cell: FilterActorsCellView)
    func directorsConfigure(cell: FilterDirectorsCellView)
    
    
    func sortConfigure(cell: FilterSortCellView)
    func actionConfigure(cell: FilterActionCellView)
    
    
    func genreCellDidClicked(indexPath: IndexPath)
    func countriesCellDidClicked(indexPath: IndexPath)
    
    func productionsCellDidClicked(indexPath: IndexPath)
    func writersCellDidClicked(indexPath: IndexPath)
    func actorsCellDidClicked(indexPath: IndexPath)
    func directorsCellDidClicked(indexPath: IndexPath)
    
    
    
    func sortDidSelect(index: Int)
    func sortByDidSelect(index: Int)
    func doneAction()
    
}

protocol FilterRouterProtocol: AnyObject {
    
}

protocol FilterInteractorInputProtocol {
    var presenter: FilterInteractorOutputProtocol? { get set }
    func getGenre()
    func getCountries()
    
    func getProductions()
    func getWriters()
    func getActors()
    func getDirectors()

    func getSort()
    func getSortBy()
}

protocol FilterInteractorOutputProtocol: AnyObject {
    
    func genreFetchedSuccessfully(items: [Property])
    func genreFetchingFailed(withError error: Error)
    
    func countriesFetchedSuccessfully(items: [Property])
    func countriesFetchingFailed(withError error: Error)
    
    func productionsFetchedSuccessfully(items: [Property])
    func productionsFetchingFailed(withError error: Error)
    
    func writersFetchedSuccessfully(items: [Property])
    func writersFetchingFailed(withError error: Error)
    
    func actorsFetchedSuccessfully(items: [Property])
    func actorsFetchingFailed(withError error: Error)
    
    func directorsFetchedSuccessfully(items: [Property])
    func directorsFetchingFailed(withError error: Error)
    
    func sortFetchedSuccessfully(items: [SortDataModel])
    func sortByFetchedSuccessfully(items: [SortByDataModel])
    
}

protocol FilterGenreCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterGenreViewModel)
    func getSelectedIndexPaths() -> [IndexPath]?
}

protocol FilterCountriesCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterCountriesViewModel)
    func getSelectedIndexPaths() -> [IndexPath]?
}

protocol FilterProductionsCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterProductionsViewModel)
    func getSelectedIndexPaths() -> [IndexPath]?
}

protocol FilterWritersCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterWritersViewModel)
    func getSelectedIndexPaths() -> [IndexPath]?
}

protocol FilterActorsCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterActorsViewModel)
    func getSelectedIndexPaths() -> [IndexPath]?
}

protocol FilterDirectorsCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterDirectorsViewModel)
    func getSelectedIndexPaths() -> [IndexPath]?
}

protocol FilterSortCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterSortViewModel)
}

protocol FilterActionCellView {
    var presenter: FilterPresenterProtocol? { get set }
}

protocol FilterGenreChildCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterGenreChildViewModel)
}

protocol FilterCountriesChildCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterCountriesChildViewModel)
}

protocol FilterProductionsChildCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterProductionsChildViewModel)
}

protocol FilterWritersChildCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterWritersChildViewModel)
}

protocol FilterActorsChildCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterActorsChildViewModel)
}

protocol FilterDirectorsChildCellView {
    var presenter: FilterPresenterProtocol? { get set }
    func configure(viewModel: FilterDirectorsChildViewModel)
}

