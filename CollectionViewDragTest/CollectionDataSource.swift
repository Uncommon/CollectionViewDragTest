//
//  CollectionDataSource.swift
//  CollectionViewDragTest
//
//  Created by David Catmull on 10/20/25.
//

import UIKit

class CollectionDataSource: NSObject, UICollectionViewDataSource {
    let controller: MainViewController

    init(controller: MainViewController) {
        self.controller = controller
    }

    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        controller.items.count
    }


    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let item = controller.items[indexPath.item]
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell",
                                                      for: indexPath)
        var config = UIListContentConfiguration.cell()
        config.text = item.text
        cell.contentConfiguration = config
        return cell
    }
}
