//
//  User.swift
//  CoreMotionTest
//
//  Created by mac-admin on 5/18/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import CoreData


class User: NSManagedObject {

    convenience init(username: String, calibration: Calibration, context: NSManagedObjectContext = Stack.sharedStack.managedObjectContext) {
        
        let entity = NSEntityDescription.entityForName("User", inManagedObjectContext: context)!
        
        self.init(entity: entity, insertIntoManagedObjectContext: context)
        
        self.username = username
        self.calibration = calibration
        
        
    }
    
}
