//
//  ViewController.swift
//  CoreMotionTest
//
//  Created by mac-admin on 5/13/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit
import CoreMotion
import AudioToolbox
import CoreData

class ViewController: UIViewController {
    
    @IBOutlet weak var calibrationLabel: UILabel!
    var PitchRollYawArray: [CMDeviceMotion] = []
    var average: (Double, Double, Double)?
    var motionManager: CMMotionManager!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        let request = NSFetchRequest(entityName: "Calibration")
//        let moc = Stack.sharedStack.managedObjectContext
//        if let calibrations = try? moc.executeFetchRequest(request),
//            calibration = calibrations.first {
//            guard let x = calibration.valueForKey("x") as? Double,
//             y = calibration.valueForKey("y") as? Double,
//            z = calibration.valueForKey("z") as? Double else {return}
//           var calibration = Calibration(x: x, y: y, z: z, leftHand:  true)
//        }
        
        motionManager = CMMotionManager()
        if motionManager.deviceMotionAvailable {
           
            
            motionManager.deviceMotionUpdateInterval = 1.0
            
            let queue = NSOperationQueue.mainQueue()
            let motionQueue =  dispatch_queue_create("", nil)
            
            dispatch_async(motionQueue, {
                self.motionManager.startDeviceMotionUpdatesToQueue(queue, withHandler: { (data, error) in
                   // print(data)
                    if let data = data {
                        self.PitchRollYawArray.append(data)
                       AudioServicesPlayAlertSound(SystemSoundID(kSystemSoundID_Vibrate))
                        print(data.attitude.pitch, data.attitude.roll, data.attitude.yaw)
//                        print("y: \(data.rotationRate.y)")
//                        print("z: \(data.rotationRate.z)")
                    }
                    
                })
            })
            let backgroundQueue = dispatch_queue_create("", nil)
            dispatch_async(backgroundQueue, {
                NSThread.sleepForTimeInterval(5.0)
                self.motionManager.stopDeviceMotionUpdates()
              
                let pitch = (self.PitchRollYawArray[0].attitude.pitch + self.PitchRollYawArray[1].attitude.pitch + self.PitchRollYawArray[2].attitude.pitch + self.PitchRollYawArray[3].attitude.pitch + self.PitchRollYawArray[4].attitude.pitch) / 5
                let roll = (self.PitchRollYawArray[0].attitude.roll + self.PitchRollYawArray[1].attitude.roll + self.PitchRollYawArray[2].attitude.roll + self.PitchRollYawArray[3].attitude.roll + self.PitchRollYawArray[4].attitude.roll) / 5
                let yaw = (self.PitchRollYawArray[0].attitude.yaw + self.PitchRollYawArray[1].attitude.yaw + self.PitchRollYawArray[2].attitude.yaw + self.PitchRollYawArray[3].attitude.yaw + self.PitchRollYawArray[4].attitude.yaw) / 5
                let average = (pitch, roll, yaw)
                print(average)
                self.average = average
                
            })
            
            
            
        }
        
    }
    
//    @IBAction func saveButton(sender: AnyObject) {
//        let moc = Stack.sharedStack.managedObjectContext
//        guard let userEntity = NSEntityDescription.entityForName("User", inManagedObjectContext: moc),
//            calibrationEntity = NSEntityDescription.entityForName("Calibration", inManagedObjectContext: moc) else {return}
//        
//        
//        let calibration = NSManagedObject(entity: userEntity, insertIntoManagedObjectContext: moc)
//        
//        calibration.setValue(average!.x, forKey: "x")
//        calibration.setValue(average?.y, forKey: "y")
//        calibration.setValue(average?.z, forKey: "Z")
//        let _ = try? moc.save()
//        
//    }
//    
    
    
    //
    
}

