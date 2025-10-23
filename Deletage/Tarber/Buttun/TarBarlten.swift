//
//  TarBarlten.swift
//  Deletage
//
//  Created by imac-3282 on 2025/10/21.
//

import UIKit

class TarBarlten: UIView {


        // MARK: - IBOutlet
    @IBOutlet weak var TabBarImag: UIImageView!
    
    @IBOutlet weak var TabBarbut: UIButton!
  
        var delegate: TarBarItemDelegate?
        var stringTag: Int?
        
        var buttonTapped: ((Int) -> ())? = nil
    
    override func awakeFromNib(){
        addview()
    }
    func setint(tag: Int, text: String){
        TabBarbut.tag = tag
        //Imgv.image = image
    }
    @IBAction func didYapBtn(_ sender: Any) {
        delegate?.didTapButtn(tag: TabBarbut.tag)
        print("Button with tag \(TabBarbut.tag) ")
    }
    
    
    }
    // MARK: - Extexsions
    fileprivate extension TarBarlten {
        func addview(){
            if let loadview = Bundle(for: TarBarlten.self).loadNibNamed("TarBarlten", owner: self, options: nil)?.first as? UIView {
                addSubview(loadview)
                loadview.frame = self.bounds
            }
        }
}
// MARK: - Protocol
    protocol TarBarItemDelegate: AnyObject {
        func didTapButtn(tag: Int)
    }
