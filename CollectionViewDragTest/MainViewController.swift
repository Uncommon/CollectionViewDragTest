//
//  ViewController.swift
//  CollectionViewDragTest
//
//  Created by David Catmull on 10/20/25.
//

import UIKit

class MainViewController: UIViewController {

    var collectionView: UICollectionView!
    var items: [NumberItem] = []

    var dataSource: CollectionDataSource!
    var delegate: CollectionDelegate!
    var dragDelegate: CollectionDragDelegate!
    var dropDelegate: CollectionDropDelegate!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        navigationItem.rightBarButtonItem = .init(title: "Select", primaryAction: .init(handler: { [weak self] _ in
            guard let self else { return }
            self.setEditing(!self.isEditing, animated: true)
        }))

        let formatter = NumberFormatter()
        formatter.numberStyle = .spellOut
        for i in 1...27 {
            let numberString = formatter.string(from: NSNumber(value: i)) ?? "\(i)"
            items.append(NumberItem(number: numberString, text: numberString))
        }
        
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 100, height: 100)
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        layout.sectionInset = .init(top: 10, left: 10, bottom: 10, right: 10)

        dataSource = CollectionDataSource(controller: self)
        delegate = CollectionDelegate(controller: self)
        dragDelegate = CollectionDragDelegate(controller: self)
        dropDelegate = CollectionDropDelegate(controller: self)
        collectionView = .init(frame: view.bounds, collectionViewLayout: layout)
        collectionView.backgroundColor = .systemBackground
        collectionView.allowsSelection = true
        collectionView.allowsMultipleSelection = true
        collectionView.dragInteractionEnabled = true
        collectionView.dataSource = dataSource
        collectionView.delegate = delegate
        collectionView.dragDelegate = dragDelegate
        collectionView.dropDelegate = dropDelegate
        collectionView.translatesAutoresizingMaskIntoConstraints = false

        collectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "Cell")
        view.addSubview(collectionView)
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])
    }


}

struct NumberItem: Equatable {
    let number: String
    let text: String
}
