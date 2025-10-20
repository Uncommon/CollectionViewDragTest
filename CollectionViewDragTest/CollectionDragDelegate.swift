//
//  CollectionDragDelegate.swift
//  CollectionViewDragTest
//
//  Created by David Catmull on 10/20/25.
//

import UIKit

class CollectionDragDelegate: NSObject, UICollectionViewDragDelegate {
    let controller: MainViewController

    init(controller: MainViewController) {
        self.controller = controller
    }

    func collectionView(_ collectionView: UICollectionView,
                        itemsForBeginning session: any UIDragSession,
                        at indexPath: IndexPath) -> [UIDragItem] {
        var selectedPaths = collectionView.indexPathsForSelectedItems ?? []
        if selectedPaths.isEmpty {
            selectedPaths.append(indexPath)
        }

        return selectedPaths.map { index in
            dragItem(for: controller.items[index.item])
        }
    }

    func collectionView(_ collectionView: UICollectionView, itemsForAddingTo session: any UIDragSession, at indexPath: IndexPath, point: CGPoint) -> [UIDragItem] {
        [dragItem(for: controller.items[indexPath.item])]
    }

    func dragItem(for item: NumberItem) -> UIDragItem {
        let provider = NSItemProvider(object: item.number as NSString)
        let dragItem = UIDragItem(itemProvider: provider)
        dragItem.localObject = item
        return dragItem
    }
}
