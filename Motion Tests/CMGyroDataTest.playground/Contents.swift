//: Playground - noun: a place where people can play

import UIKit
import CoreMotion


//var motion = CMGyroData(coder: x 1.282669 y 0.123154 z 0.250992 @ 192141.224710)

var motion = CMRotationRate(x: 1.282669, y: 0.123154, z: 0.250992)
var motion2 = CMRotationRate(x: 1.344101, y: -0.059860, z: 0.193985)
var motion3 = CMRotationRate(x: 1.282639, y: 0.001144, z: 0.253372)
var motion4 = CMRotationRate(x: 1.221191, y: 0.123154, z: 0.311569)
var motion5 = CMRotationRate(x: 1.282639, y: 0.001144, z: 0.253372)


var x = (motion.x + motion2.x + motion3.x + motion4.x + motion5.x) / 5
var y = (motion.y + motion2.y + motion3.y + motion4.y + motion5.y) / 5
var z = (motion.z + motion2.z + motion3.z + motion4.z + motion5.z) / 5
//var average: CMRotationRate = CMRotationRate(x: x, y: y, z: z)
//print(average)

func average(x: Double, y: Double, z: Double) -> CMRotationRate {
    let cool = CMRotationRate(x: x, y: y, z: z)
    return cool
}
//func details() {
//var one = average(0.0191992609305992, y: 0.0106632970046773, z: 0.00206128668372133)
//var two = average(0.00853889340312106, y: 0.0308844128455399, z: 0.000524376418636602)
//var three = average(0.0371977025256818, y: -0.0446715978088801, z: 0.0267027173018975)
//var four = average(0.0159872223398547, y: -0.00850347336062301, z: 0.00347702311920745)
//var five = average(0.00644564878631878, y: 0.0308772223105967, z: -0.00694605675514467)
//var six = average(-0.0671289700170823, y: 0.0254904463736934, z: -0.0180250732059833)
//var seven = average(0.0619808133138501, y: -0.0957947033584772, z: -0.0179174814979441)
//var eight = average(0.0511425466255547, y: -0.0137927776016294, z: 0.014485732117268)
//var nine = average(0.021510085808461, y: 0.0138351218629616, z: -0.0299355285491447)
//var ten = average(0.0169278508368707, y: 0.00109748868522165, z: 0.0267277510161442)
//var eleven = average(0.0457629612235946, y: -0.00207833091469784, z: 0.0227386020193146)
//var twelve = average(0.0234539270881098, y: -0.021274662368098, z: 0.00378035716736748)
//var thirteen = average(0.0309099791920047, y: 0.0170644710007917, z: 0.00734659618309259)
//var fourteen = average(0.0331307892250218, y: -0.011694472978756, z: -0.00911706567577726)
//var fifteen = average(0.0299049021966088, y: 0.00747229738654433, z: -0.00418915239469464)
//var calibArray = [one, two, three, four, five, six, seven, eight, nine, ten, eleven, twelve, thirteen, fourteen, fifteen]
//
//for i in calibArray {
//    print("value of x: \(i.x)")
//}
//    
//var averageXOfCalibArray = 0.0
//for averageX in calibArray {
//    averageXOfCalibArray = averageXOfCalibArray + averageX.x
//}
//print("average x: \(averageXOfCalibArray / 15.0)")
//
//for i in calibArray {
//    print("value of y: \(i.y)")
//}
//
//var averageYOfCalibArray = 0.0
//for averageY in calibArray {
//    averageYOfCalibArray = averageYOfCalibArray + averageY.y
//}
//print("average y: \(averageYOfCalibArray / 15.0)")
//
//for i in calibArray {
//    print("value of z: \(i.z)")
//}
//
//var averageZOfCalibArray = 0.0
//for averageZ in calibArray {
//    averageZOfCalibArray = averageZOfCalibArray + averageZ.z
//}
//print("average z: \(averageZOfCalibArray / 15.0)")
//
//var highestX = calibArray.sort { $0.x > $1.x }
//var lowestX = calibArray.sort { $0.x < $1.x }
//print("high x: \(highestX[0].x)")
//print("low x: \(lowestX[0].x)")
//
//var highestY = calibArray.sort { $0.y > $1.y }
//var lowestY = calibArray.sort { $0.y < $1.y }
//print("high y: \(highestY[0].y)")
//print("low y: \(lowestY[0].y)")
//
//var highestZ = calibArray.sort { $0.z > $1.z }
//var lowestZ = calibArray.sort { $0.z < $1.z }
//print("high z: \(highestZ[0].z)")
//print("low z: \(lowestZ[0].z)")
//}
//details()
//
//func details2() {
//    var one = average(-0.0271482641522678, y: 0.0181451817711459, z: 0.0857186333741624)
//    var two = average(-0.0135895784104563, y: -0.183042790146672, z: 0.137669982022774)
//    var three = average(0.0500064421045269, y: -0.00846033015096372, z: 0.0271541231066659)
//    var four = average(0.0159020011849721, y: -0.0212690697298088, z: 0.0186362686761565)
//    var five = average(0.0245218546852316, y: 0.00534523062389804, z: 0.00433376204188594)
//    
//    var six = average(-0.105623898309742, y: 0.0200022039992581, z: -0.19819164937537)
//    var seven = average(0.0202197842603176, y: -0.0351145779210218, z: 0.00935222280003126)
//    var eight = average(0.0832378988187536, y: 0.0309403392284316, z: 0.00106499811992269)
//    var nine = average(0.0020266655895503, y: -0.00850187546396896, z: 0.0193515937449518)
//    var ten = average(-0.152550128297483, y: -0.0608127508597414, z: -0.0116353508025562)
//    
//    var eleven = average(0.0157912136836248, y: 0.00430047252825995, z: 0.0394376873185474)
//    var twelve = average(0.0511814287774698, y: 0.024533572594028, z: 0.00841292588356031)
//    var thirteen = average(0.0437996788679882, y: 0.0255807275346471, z: -0.00763688074191122)
//    var fourteen = average(0.0522927659003599, y: 0.03730556054983, z: 0.000716390333231315)
//    var fifteen = average(-0.00646375828173132, y: -0.033004289073243, z: 0.010182596427918)
//    var calibArray = [one, two, three, four, five, six, seven, eight, nine, ten, eleven, twelve, thirteen, fourteen, fifteen]
//    
//    for i in calibArray {
//        print("value of x: \(i.x)")
//    }
//    
//    var averageXOfCalibArray = 0.0
//    for averageX in calibArray {
//        averageXOfCalibArray = averageXOfCalibArray + averageX.x
//    }
//    print("average x: \(averageXOfCalibArray / 15.0)")
//    
//    for i in calibArray {
//        print("value of y: \(i.y)")
//    }
//    
//    var averageYOfCalibArray = 0.0
//    for averageY in calibArray {
//        averageYOfCalibArray = averageYOfCalibArray + averageY.y
//    }
//    print("average y: \(averageYOfCalibArray / 15.0)")
//    
//    for i in calibArray {
//        print("value of z: \(i.z)")
//    }
//    
//    var averageZOfCalibArray = 0.0
//    for averageZ in calibArray {
//        averageZOfCalibArray = averageZOfCalibArray + averageZ.z
//    }
//    print("average z: \(averageZOfCalibArray / 15.0)")
//    
//    var highestX = calibArray.sort { $0.x > $1.x }
//    var lowestX = calibArray.sort { $0.x < $1.x }
//    print("high x: \(highestX[0].x)")
//    print("low x: \(lowestX[0].x)")
//    
//    var highestY = calibArray.sort { $0.y > $1.y }
//    var lowestY = calibArray.sort { $0.y < $1.y }
//    print("high y: \(highestY[0].y)")
//    print("low y: \(lowestY[0].y)")
//    
//    var highestZ = calibArray.sort { $0.z > $1.z }
//    var lowestZ = calibArray.sort { $0.z < $1.z }
//    print("high z: \(highestZ[0].z)")
//    print("low z: \(lowestZ[0].z)")
//}
//details2()

//func details3() {
//    var one = average(0.0459752151624739, y: 0.0266414645968257, z: -0.0150971939035502)
//    var two = average(0.0660181655264103, y: -0.0127080720896401, z: 0.0262880631201722)
//    var three = average(0.02245257851824, y: 0.0308892065355021, z: -0.00683020924772622)
//    var four = average(0.0236565936470649, y: -0.00746031316163897, z: -0.0326996234445379)
//    var five = average(0.0179656847136745, y: 0.0245271810074118, z: 0.032668464459784)
//    
//    var six = average(-0.0371779951336152, y: -0.0405125391345034, z: -0.0324958916211469)
//    var seven = average(-0.00421365347672337, y: 0.0319323667344861, z: -0.00917405732310496)
//    var eight = average(0.0219332621056746, y: 0.180027559160484, z: 0.0914364402345625)
//    var nine = average(-0.00416917868651905, y: -0.0479313069831371, z: -0.0193310874045582)
//    var ten = average(0.0386299505599264, y: -0.0138423123979049, z: -0.0388568518848011)
//    
//    var eleven = average(0.0640210610249598, y: 0.0671292363331913, z: 0.0034147051496996)
//    var twelve = average(0.0190349438913414, y: -0.0138039628782077, z: 0.0312940070211941)
//    var thirteen = average(0.00873143994993379, y: 0.00423895350707912, z: -0.0351662432461693)
//    var fourteen = average(0.020200875816578, y: -0.0170109414628811, z: 0.0132590801191775)
//    //var fifteen = average(-0.00646375828173132, y: -0.033004289073243, z: 0.010182596427918)
//    var calibArray = [one, two, three, four, five, six, seven, eight, nine, ten, eleven, twelve, thirteen, fourteen]
//    
//    for i in calibArray {
//        print("value of x: \(i.x)")
//    }
//    
//    var averageXOfCalibArray = 0.0
//    for averageX in calibArray {
//        averageXOfCalibArray = averageXOfCalibArray + averageX.x
//    }
//    print("average x: \(averageXOfCalibArray / 14.0)")
//    
//    for i in calibArray {
//        print("value of y: \(i.y)")
//    }
//    
//    var averageYOfCalibArray = 0.0
//    for averageY in calibArray {
//        averageYOfCalibArray = averageYOfCalibArray + averageY.y
//    }
//    print("average y: \(averageYOfCalibArray / 14.0)")
//    
//    for i in calibArray {
//        print("value of z: \(i.z)")
//    }
//    
//    var averageZOfCalibArray = 0.0
//    for averageZ in calibArray {
//        averageZOfCalibArray = averageZOfCalibArray + averageZ.z
//    }
//    print("average z: \(averageZOfCalibArray / 14.0)")
//    
//    var highestX = calibArray.sort { $0.x > $1.x }
//    var lowestX = calibArray.sort { $0.x < $1.x }
//    print("high x: \(highestX[0].x)")
//    print("low x: \(lowestX[0].x)")
//    
//    var highestY = calibArray.sort { $0.y > $1.y }
//    var lowestY = calibArray.sort { $0.y < $1.y }
//    print("high y: \(highestY[0].y)")
//    print("low y: \(lowestY[0].y)")
//    
//    var highestZ = calibArray.sort { $0.z > $1.z }
//    var lowestZ = calibArray.sort { $0.z < $1.z }
//    print("high z: \(highestZ[0].z)")
//    print("low z: \(lowestZ[0].z)")
//}
//details3()

func details4() {
    var one = average(-0.0445304502711059, y: -0.0160444803032914, z: -0.0532626891693667)
    //var two = average(-0.0135895784104563, y: -0.183042790146672, z: 0.137669982022774)
    var three = average(-0.00981161808806993, y: -0.0329867122100485, z: 0.0367843799245015)
    var four = average(0.00955648725564034, y: -0.00318061328988163, z: 0.00865181143334042)
    var five = average(0.00444268533047019, y: 0.0170157351528433, z: -0.0311864153131549)
    
    var six = average(0.0956679368905894, y: 0.00849468492902575, z: -0.125148597525549)
    var seven = average(0.0308436664808617, y: -0.0840794577232186, z: 0.0167749853903001)
    var eight = average(0.128123348463167, y: 0.131053091978363, z: -0.00801824541001057)
    var nine = average(0.0863508678169472, y: 0.0288252566906907, z: 0.0171046847332519)
    var ten = average(0.0372307257231987, y: -0.0766191445615797, z: 0.0198709101575172)
    
    var eleven = average(0.00724220026836148, y: 0.096930541563396, z: 0.0439586695850659)
    var twelve = average(0.0102009722394395, y: 0.017108413158778, z: 0.0860097168813081)
    var thirteen = average(0.0178831267198821, y: 0.0224089026763627, z: 0.0476199834517069)
    var fourteen = average(0.0202895590808777, y: 0.0798708642525664, z: -0.000346210941710301)
    var fifteen = average(-0.00748454792755869, y: 0.0117088540486424, z: 0.00291243296811065)
    var calibArray = [one, three, four, five, six, seven, eight, nine, ten, eleven, twelve, thirteen, fourteen, fifteen]
    
    for i in calibArray {
        print("value of x: \(i.x)")
    }
    
    var averageXOfCalibArray = 0.0
    for averageX in calibArray {
        averageXOfCalibArray = averageXOfCalibArray + averageX.x
    }
    print("average x: \(averageXOfCalibArray / 14.0)")
    
    for i in calibArray {
        print("value of y: \(i.y)")
    }
    
    var averageYOfCalibArray = 0.0
    for averageY in calibArray {
        averageYOfCalibArray = averageYOfCalibArray + averageY.y
    }
    print("average y: \(averageYOfCalibArray / 14.0)")
    
    for i in calibArray {
        print("value of z: \(i.z)")
    }
    
    var averageZOfCalibArray = 0.0
    for averageZ in calibArray {
        averageZOfCalibArray = averageZOfCalibArray + averageZ.z
    }
    print("average z: \(averageZOfCalibArray / 14.0)")
    
    var highestX = calibArray.sort { $0.x > $1.x }
    var lowestX = calibArray.sort { $0.x < $1.x }
    print("high x: \(highestX[0].x)")
    print("low x: \(lowestX[0].x)")
    
    var highestY = calibArray.sort { $0.y > $1.y }
    var lowestY = calibArray.sort { $0.y < $1.y }
    print("high y: \(highestY[0].y)")
    print("low y: \(lowestY[0].y)")
    
    var highestZ = calibArray.sort { $0.z > $1.z }
    var lowestZ = calibArray.sort { $0.z < $1.z }
    print("high z: \(highestZ[0].z)")
    print("low z: \(lowestZ[0].z)")
}

details4()

