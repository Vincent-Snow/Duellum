//
//  Calibration.swift
//  CoreMotionTest
//
//  Created by mac-admin on 5/18/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import CoreData


class Calibration: NSManagedObject {

    convenience init(x: Double, y: Double, z: Double, leftHand: Bool, context: NSManagedObjectContext = Stack.sharedStack.managedObjectContext) {
        
        let entity = NSEntityDescription.entityForName("Calibration", inManagedObjectContext: context)!
        
        self.init(entity: entity, insertIntoManagedObjectContext: context)
        
        self.x = x
        self.y = y
        self.z = z
        self.leftHand = leftHand
    }

}
