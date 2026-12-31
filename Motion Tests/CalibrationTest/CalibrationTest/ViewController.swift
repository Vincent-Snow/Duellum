//
//  ViewController.swift
//  CalibrationTest
//
//  Created by mac-admin on 5/23/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit
import CoreMotion
import AudioToolbox
import AVFoundation
import MediaPlayer

class ViewController: UIViewController {
    
    
    var motionManager: CMMotionManager!
    var session: AVAudioSession?
    
    override func viewDidLoad() {
        super.viewDidLoad(
        )
        //        motionManager = CMMotionManager()
        //        print(motionManager.deviceMotionAvailable)
        //        if motionManager.deviceMotionAvailable {
        //            motionManager.deviceMotionUpdateInterval = 0.25
        //
        //            motionManager.startDeviceMotionUpdatesToQueue(NSOperationQueue.mainQueue(), withHandler: { (motion, error) in
        //                if motion?.userAcceleration.x < 0.075 {
        //                    print("vince is wayy trill")
        //                } else {
        //                    print("vince is not trill")
        //                }
        //            })
        //        }
        
        let volumeView = MPVolumeView(frame: CGRectMake(-CGFloat.max, 0.0, 0.0, 0.0))
        self.view.addSubview(volumeView)
    
        
        checkRange(true) { (success) in
            if success {
               
                NSNotificationCenter.defaultCenter().addObserver(self, selector: #selector(self.volumeChanged(_:)), name: "AVSystemController_SystemVolumeDidChangeNotification", object: nil)
                let frame = CGRect(x: 0, y: -100, width: 10, height: 0)
                let volumeView = MPVolumeView(frame: frame)
                volumeView.sizeToFit()
                UIApplication.sharedApplication().windows.first?.addSubview(volumeView)
                self.session = AVAudioSession()
            }         }
    }
    
    override func viewWillAppear(animated: Bool) {
        super.viewWillAppear(true)
        
      
    }
    
    func volumeChanged(notification: NSNotification) {
        
        if let userInfo = notification.userInfo {
            if let volumeChangeType = userInfo["AVSystemController_AudioVolumeChangeReasonNotificationParameter"] as? String {
                if volumeChangeType == "ExplicitVolumeChange" {
                    
                    self.view.backgroundColor = .redColor()
                    let systemSoundID: SystemSoundID = 1016
                    AudioServicesPlaySystemSound(systemSoundID)
                    AudioServicesPlayAlertSound(SystemSoundID(kSystemSoundID_Vibrate))
                    
                }
            }
        }
    }
    
    
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
 
    
    
    
    func checkRange(raised: Bool, completion:(success: Bool) -> Void) {
        motionManager = CMMotionManager()
        if self.motionManager.deviceMotionAvailable {
            motionManager.deviceMotionUpdateInterval = 0.10
            motionManager.startDeviceMotionUpdatesToQueue(NSOperationQueue.mainQueue(), withHandler: { (motion, error) in
                if error != nil {
                    completion(success: false)
                } else {
                    if let motion = motion {
                        if raised {
                            if motion.attitude.pitch < 0.38 && motion.attitude.pitch > -0.30 {
                                completion(success: true)
                            } else {
                                completion(success: false)
                            }
                        } else {
                            if motion.attitude.pitch < -0.80 {
                                completion(success: true)
                            } else {
                                completion(success: false)
                            }
                        }
                    }
                }
            })
        }
    }
    
    //    @IBAction func check(sender: AnyObject) {
    //        MotionController.beginMotionTracking { (averageCalibration) in
    //            if let averageCalibration = averageCalibration {
    //            MotionController.checkCalibration(self.average!, currentMeasurements: averageCalibration, completion: { (success) in
    //                if success {
    //                    print(" this may never fail")
    //                } else {
    //                    print("i dont think this will ever happen")
    //                }
    //            })
    //            }
    //        }
    //
    //    }
    //
}

