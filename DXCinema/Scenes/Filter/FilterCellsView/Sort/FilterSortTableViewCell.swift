//
//  SortTableViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class FilterSortTableViewCell: UITableViewCell,FilterSortCellView {
    var presenter: FilterPresenterProtocol?
    
    var sortSegmentedControl : UISegmentedControl?
    lazy var sortByPickerView = UIPickerView()
    var sortByArr = [SortByDataModel]()
    
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        createView()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func createView(){
        self.backgroundColor = .clear
        self.selectionStyle = .none
    }
    
    func configure(viewModel: FilterSortViewModel) {
        presenter = viewModel.presenter
        
        if sortSegmentedControl == nil {
            sortSegmentedControl = UISegmentedControl(items: [viewModel.sort[0].displayTitle , viewModel.sort[1].displayTitle])
            sortSegmentedControl?.tintColor = .white
            sortSegmentedControl?.selectedSegmentIndex = viewModel.sortPosition
            sortSegmentedControl?.addTarget(self, action: #selector(FilterSortTableViewCell.segmentedControlValueChanged(_:)), for: .valueChanged)
            
            contentView.addSubview(sortSegmentedControl!)
            
            
            
            sortByPickerView.delegate = self
            sortByPickerView.dataSource = self
            sortByArr = viewModel.sortBy
            sortByPickerView.selectRow(viewModel.sortByPosition, inComponent: 0, animated: false)
            
            contentView.addSubview(sortByPickerView)
            
            sortSegmentedControl?.snp.makeConstraints({ (make) in
                make.leading.trailing.top.equalToSuperview().inset(8)
                make.bottom.equalTo(sortByPickerView.snp.top)
            })
            
            sortByPickerView.snp.makeConstraints({ (make) in
                make.leading.trailing.equalToSuperview()
                make.bottom.equalToSuperview()
            })
        }
        
    }
    
    @objc func segmentedControlValueChanged(_ sender: UISegmentedControl){
        presenter?.sortDidSelect(index: sender.selectedSegmentIndex)
    }
    
}

extension FilterSortTableViewCell: UIPickerViewDelegate, UIPickerViewDataSource  {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return sortByArr.count
    }
    
    
    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        let label: UILabel

        if let view = view {
            label = view as! UILabel
        }
        else {
            label = UILabel(frame: CGRect(x: 0, y: 0, width: pickerView.frame.width, height: 30))
        }

        label.text = sortByArr[row].displayTitle
        label.lineBreakMode = .byWordWrapping
        label.numberOfLines = 0
        label.sizeToFit()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        
        
        return label
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        presenter?.sortByDidSelect(index: row)
    }
    
}
