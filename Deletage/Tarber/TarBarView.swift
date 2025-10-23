//
//  TarBarView.swift
//  Deletage
//
//  Created by imac-3282 on 2025/10/21.
//

import UIKit
enum BottomItems: Int, CaseIterable {
    case OneViewController = 0, SeconViewController, ThreeViewController
    
    var title: String {
        switch self {
        case . OneViewController:
            return NSLocalizedString("OneViewController", comment: "")
        case . SeconViewController:
            return NSLocalizedString("SeconViewController", comment: "")
        case . ThreeViewController:
            return NSLocalizedString("ThreeViewController", comment: "")
        }
    }
}

class TarBarView: UIView {

    
    @IBOutlet weak var btnOne: TarBarlten!
    @IBOutlet weak var btnTwo: TarBarlten!
    @IBOutlet weak var btnThree: TarBarlten!
    
    var buttonTapped: ((Int) -> ())? = nil
    let item = BottomItems.allCases
    
    override func awakeFromNib(){
        addview()
    }
    
    
}
extension TarBarView: TarBarItemDelegate {
    func didTapButtn(tag: Int) {
        buttonTapped?(item[tag].rawValue)
        print("Button tapped with tag \(tag) ")
        
    }
}
fileprivate extension TarBarView {
    func addview(){
        if let loadview = Bundle(for: TarBarView.self).loadNibNamed("TarBarView", owner: self, options: nil)?.first as? UIView {
            addSubview(loadview)
            loadview.frame = self.bounds
        }
        btnOne.delegate = self
        btnTwo.delegate = self
        btnThree.delegate = self
        btnOne.setint(tag: 0,text: "歷史紀錄")
        btnTwo.setint(tag: 1,text: "Calibrate")
        btnThree.setint(tag: 2,text: "Glycemic Index")
    }
}
