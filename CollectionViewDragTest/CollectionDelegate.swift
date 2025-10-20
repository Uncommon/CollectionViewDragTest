//
//  CollectionDelegate.swift
//  CollectionViewDragTest
//
//  Created by David Catmull on 10/20/25.
//

import UIKit

class CollectionDelegate: NSObject, UICollectionViewDelegate {
    let controller: MainViewController

    init(controller: MainViewController) {
        self.controller = controller
    }
}
