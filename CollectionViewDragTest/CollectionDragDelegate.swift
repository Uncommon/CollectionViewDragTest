//
//  CollectionDragDelegate.swift
//  CollectionViewDragTest
//
//  Created by David Catmull on 10/20/25.
//

import UIKit

class CollectionDragDelegate: NSObject, UICollectionViewDragDelegate {
    let controller: MainViewController
    let provider: NSItemProvider = .init()

    init(controller: MainViewController) {
        self.controller = controller
    }

    func collectionView(_ collectionView: UICollectionView,
                        itemsForBeginning session: any UIDragSession,
                        at indexPath: IndexPath) -> [UIDragItem] {
        [dragItem(for: controller.items[indexPath.item])]
    }

    func collectionView(_ collectionView: UICollectionView, itemsForAddingTo session: any UIDragSession, at indexPath: IndexPath, point: CGPoint) -> [UIDragItem] {
        [dragItem(for: controller.items[indexPath.item])]
    }

    func dragItem(for item: NumberItem) -> UIDragItem {
        let dragItem = UIDragItem(itemProvider: provider)
        dragItem.localObject = item
        return dragItem
    }
}
