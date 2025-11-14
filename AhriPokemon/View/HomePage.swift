//
//  HomePage.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import UIKit

// MARK: - HomePage ViewController
class HomePage: UIViewController {
    
    // MARK: - Properties
    private let viewModel = HomeViewModel()
    
    // Section Header View
    private lazy var featuredHeaderView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var featuredTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Featured Pokémon"
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var seeMoreButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("See more", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        button.setTitleColor(.systemBlue, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(seeMoreTapped), for: .touchUpInside)
        return button
    }()
    
    // Collection View
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 10  // 移除 GroupCell 之間的間距
        layout.minimumInteritemSpacing = 0  // Cell 之間沒有垂直間距
        layout.sectionInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)  // 左右留邊距
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false
        cv.isPagingEnabled = false  // 關閉分頁功能，改用自定義對齊
        cv.decelerationRate = .fast  // 快速減速，讓滑動更有吸附感
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.delegate = self
        cv.dataSource = self
        cv.register(PokemonGroupCell.self, forCellWithReuseIdentifier: PokemonGroupCell.identifier)
        return cv
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupViewModelBindings()
        fetchData()
    }
    
    // MARK: - Setup
    private func setupUI() {
        view.backgroundColor = .systemGray6
        
        // 設定 Navigation Title
        title = "Pokédex"
        navigationController?.navigationBar.prefersLargeTitles = false
        
        // 添加 Section Header
        view.addSubview(featuredHeaderView)
        featuredHeaderView.addSubview(featuredTitleLabel)
        featuredHeaderView.addSubview(seeMoreButton)
        
        // 添加 Collection View
        view.addSubview(collectionView)
        
        // Layout Constraints
        NSLayoutConstraint.activate([
            // Featured Header View
            featuredHeaderView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            featuredHeaderView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            featuredHeaderView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            featuredHeaderView.heightAnchor.constraint(equalToConstant: 30),
            
            // Featured Title Label
            featuredTitleLabel.leadingAnchor.constraint(equalTo: featuredHeaderView.leadingAnchor),
            featuredTitleLabel.centerYAnchor.constraint(equalTo: featuredHeaderView.centerYAnchor),
            
            // See More Button
            seeMoreButton.trailingAnchor.constraint(equalTo: featuredHeaderView.trailingAnchor),
            seeMoreButton.centerYAnchor.constraint(equalTo: featuredHeaderView.centerYAnchor),
            
            // Collection View
            collectionView.topAnchor.constraint(equalTo: featuredHeaderView.bottomAnchor, constant: 16),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
            collectionView.heightAnchor.constraint(equalToConstant: 280)
        ])
    }
    
    // MARK: - Setup ViewModel Bindings
    private func setupViewModelBindings() {
        // 當資料更新時，重新載入 CollectionView
        viewModel.onDataUpdated = { [weak self] in
            self?.collectionView.reloadData()
        }
        
        // 當發生錯誤時，顯示錯誤訊息
        viewModel.onError = { [weak self] errorMessage in
            // TODO: 顯示錯誤 Alert 給使用者
            print("錯誤: \(errorMessage)")
        }
        
        // 當載入狀態改變時（可以顯示/隱藏 loading indicator）
        viewModel.onLoadingStateChanged = { [weak self] isLoading in
            // TODO: 顯示/隱藏 loading indicator
            print(isLoading ? "載入中..." : "載入完成")
        }
    }
    
    // MARK: - Data Fetching
    private func fetchData() {
        Task {
            await viewModel.fetchFeaturedPokemons()
        }
    }
    
    // MARK: - Actions
    @objc private func seeMoreTapped() {
        // TODO: 導航到列表頁
        print("See more tapped")
    }
}

// MARK: - UICollectionView DataSource & Delegate
extension HomePage: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.pokemonGroups.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PokemonGroupCell.identifier, for: indexPath) as? PokemonGroupCell else {
            return UICollectionViewCell()
        }
        
        let group = viewModel.pokemonGroups[indexPath.item]
        cell.configure(with: group)
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        // 每個 GroupCell 的大小
        let sideInset: CGFloat = 16 * 2  // 左右內邊距
        let peekWidth: CGFloat = 40  // 預覽下一組的寬度
        let cellWidth = collectionView.bounds.width - sideInset - peekWidth
        let cellHeight = collectionView.bounds.height  // 高度佔滿
        
        return CGSize(width: cellWidth, height: cellHeight)
    }
    
    // MARK: - UIScrollViewDelegate
    // 滑動結束時，自動對齊到最近的"組"
    func scrollViewWillEndDragging(_ scrollView: UIScrollView, withVelocity velocity: CGPoint, targetContentOffset: UnsafeMutablePointer<CGPoint>) {
        guard let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout else { return }
        
        let cellWidth = collectionView.bounds.width - 16 * 2 - 40  // cell 寬度（沒有間距）
        let targetX = targetContentOffset.pointee.x
        let contentInset = layout.sectionInset.left
        
        // 計算應該對齊到第幾組
        let index = round((targetX + contentInset) / cellWidth)
        let offsetX = index * cellWidth - contentInset
        
        targetContentOffset.pointee.x = offsetX
    }
}

// MARK: - Previews (for Xcode Canvas)
#if DEBUG
import SwiftUI

@available(iOS 17.0, *)
#Preview("Home Page") {
    UINavigationController(rootViewController: HomePage())
}
#endif
