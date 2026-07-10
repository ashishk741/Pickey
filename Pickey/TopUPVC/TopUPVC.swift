//
//  TopUPVC.swift
//  Pickey
//
//  Created by octal on 20/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class TopUPVC: UIViewController {
  @IBOutlet weak var Collectionv:UICollectionView!
      @IBOutlet weak var Collectionv2:UICollectionView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        registercell()
        // Do any additional setup after loading the view.
    }
    func registercell(){
  
        
            let cellSize = CGSize(width:80 , height:80)
            
            let layout = UICollectionViewFlowLayout()
            layout.scrollDirection = .horizontal //.horizontal
            layout.itemSize = cellSize
            layout.sectionInset = UIEdgeInsets(top: 28, left: 0, bottom: 0, right: 1)
            layout.minimumLineSpacing = 1.0
            layout.minimumInteritemSpacing = 1.0
            Collectionv.setCollectionViewLayout(layout, animated: true)
            Collectionv.register(UINib(nibName: "CardCell", bundle: nil), forCellWithReuseIdentifier: "CardCell")
        
        
            
            let layout2 = UICollectionViewFlowLayout()
            layout2.scrollDirection = .horizontal //.horizontal
            layout2.itemSize = cellSize
            layout2.sectionInset = UIEdgeInsets(top: 28, left: 0, bottom: 0, right: 1)
            layout2.minimumLineSpacing = 1.0
            layout2.minimumInteritemSpacing = 1.0
            Collectionv2.setCollectionViewLayout(layout2, animated: true)
            Collectionv2.register(UINib(nibName: "Valuecell", bundle: nil), forCellWithReuseIdentifier: "Valuecell")
        
    }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
extension TopUPVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout
{
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       return 5 
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
     //   if let a = collectionView as? UICollectionView {
        if collectionView.tag == 10 {
            return Collectionv.dequeueReusableCell(withReuseIdentifier: "CardCell", for: indexPath)
        } else {
            return Collectionv2.dequeueReusableCell(withReuseIdentifier: "Valuecell", for: indexPath)
        }
        
    }

  
}
