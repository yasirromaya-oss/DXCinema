//
//  DBManager.swift
//  IQTV
//
//  Created by Yasir N.Ramaya on 3/31/20.
//  Copyright © 2020 Yasir N.Ramaya. All rights reserved.
//

import Foundation
import UIKit
import RealmSwift

class DBManager {
    
    private var database:Realm
    static let sharedInstance = DBManager()
    
    private init() {
        let config = Realm.Configuration(deleteRealmIfMigrationNeeded: true)
        Realm.Configuration.defaultConfiguration = config
        database = try! Realm()
    }
    
    func getDataFromDB<T:Object>(item:T) -> RealmSwift.Results<T> {
        let results = database.objects(T.self)
        return results
    }
    
    func getDataByIDFromDB<T: Object>(item:T , id:Int) -> T? {
        let results = database.object(ofType: T.self, forPrimaryKey: id)
        return results
    }
    
    func addDataUpdate<T: Object>(item:T) {
        try! database.write {
            database.add(item, update: .modified)
        }
    }
    
    func checkData<T: Object>(item:T , id:Int) -> Bool {
        if let _ = database.object(ofType: T.self, forPrimaryKey: id) {
            return true;
        }else{
            return false
        }
    }
    
    func checkDataChange(completion: @escaping (Realm.Notification,Realm) ->  ()) -> NotificationToken{
        return database.observe(completion)
    }
    
    func addData<T: Object>(item:T , id:Int) -> Bool {
        database.beginWrite()
        if let _ = database.object(ofType: T.self, forPrimaryKey: id) {
            // Object exists already.
            database.cancelWrite()
            return false;
        }
        database.add(item)
        try! database.commitWrite()
        return true
    }
    
    
    func deleteAllFromDatabase()  {
        try! database.write {
            database.deleteAll()
        }
    }
    
    func deleteFromDb<T: Object>(item:T, id:Int) -> Bool {
        database.beginWrite()
        if let obj = database.object(ofType: T.self, forPrimaryKey: id) {
            database.delete(obj)
            try! database.commitWrite()
            return true
        }else{
            database.cancelWrite()
            return false;
        }
      
    }
}


