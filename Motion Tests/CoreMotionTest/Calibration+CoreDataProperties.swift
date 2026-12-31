//
//  Calibration+CoreDataProperties.swift
//  CoreMotionTest
//
//  Created by mac-admin on 5/18/16.
//  Copyright © 2016 Vints. All rights reserved.
//
//  Choose "Create NSManagedObject Subclass…" from the Core Data editor menu
//  to delete and recreate this implementation file for your updated model.
//

import Foundation
import CoreData

extension Calibration {

    @NSManaged var x: NSNumber?
    @NSManaged var y: NSNumber?
    @NSManaged var z: NSNumber?
    @NSManaged var leftHand: NSNumber?
    @NSManaged var user: User?

}
