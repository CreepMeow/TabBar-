//
//  MainViewController.swift
//  Deletage
//
//  Created by imac-3282 on 2025/10/21.
//

import UIKit

class MainViewController: UIViewController {
    
    @IBOutlet weak var tarbar: TarBarView!
    @IBOutlet weak var mainbiew: UIView!
    
    private var onev = OneViewController()
    private var twov = SeconViewController()
    private var threev = ThreeViewController()
    var vc: [UIViewController] = []
    var nowVC: Int = BottomItems.OneViewController.rawValue
    
    override func viewDidLoad() {
        super.viewDidLoad()
        vc = [onev, twov, threev]
        updateView(0)
        tarbar.buttonTapped = {
            let page = $0
            if $0 != self.nowVC {
                self.pageChange(page: $0)
            }
        }
    }
    func pageChange(page: Int) {
        self.updateView(page)
    }
    private func updateView(_ index: Int) {
        nowVC = index
        if children.first(where: { String(describing: $0.classForCoder) == String(describing: vc[index].classForCoder) }) == nil {
            addChild(vc[index])
            vc[index].view.frame = mainbiew.bounds
        }
        mainbiew.addSubview(vc[index].view ?? UIView())
    }
}
