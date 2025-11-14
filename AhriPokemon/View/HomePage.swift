//
//  HomePage.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import UIKit

// MARK: - Pokemon 顯示資料模型
struct PokemonDisplayData {
    let id: Int
    let name: String
    let types: [String]
    let imageURL: String
}

// MARK: - HomePage ViewController
class HomePage: UIViewController {
    
    // MARK: - Properties
    private var featuredPokemons: [PokemonDisplayData] = []
    private var pokemonGroups: [[PokemonDisplayData]] = []  // 分組後的資料
    private let networkManager = NetworkManager.shared
    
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
        fetchFeaturedPokemons()
    }
    
    // MARK: - Setup
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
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
            featuredHeaderView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            featuredHeaderView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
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
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            collectionView.heightAnchor.constraint(equalToConstant: 250) 
        ])
    }
    
    // MARK: - Data Fetching (使用寫死的假資料)
    private func fetchFeaturedPokemons() {
        // TODO: 之後接 API，現在先用假資料
        featuredPokemons = [
            PokemonDisplayData(id: 1, name: "BULBASAUR", types: ["Grass", "Poison"], imageURL: ""),
            PokemonDisplayData(id: 2, name: "IVYSAUR", types: ["Grass", "Poison"], imageURL: ""),
            PokemonDisplayData(id: 3, name: "VENUSAUR", types: ["Grass", "Poison"], imageURL: ""),
            PokemonDisplayData(id: 4, name: "CHARMANDER", types: ["Fire"], imageURL: ""),
            PokemonDisplayData(id: 5, name: "CHARMELEON", types: ["Fire"], imageURL: ""),
            PokemonDisplayData(id: 6, name: "CHARIZARD", types: ["Fire", "Flying"], imageURL: ""),
            PokemonDisplayData(id: 7, name: "SQUIRTLE", types: ["Water"], imageURL: ""),
            PokemonDisplayData(id: 8, name: "WARTORTLE", types: ["Water"], imageURL: ""),
            PokemonDisplayData(id: 9, name: "BLASTOISE", types: ["Water"], imageURL: ""),
        ]
        
        // 將 9 個 Pokemon 分成 3 組，每組 3 個
        pokemonGroups = stride(from: 0, to: featuredPokemons.count, by: 3).map {
            Array(featuredPokemons[$0..<min($0 + 3, featuredPokemons.count)])
        }
        
        // 重新載入 CollectionView
        collectionView.reloadData()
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
        return pokemonGroups.count  // 顯示 3 個組
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PokemonGroupCell.identifier, for: indexPath) as? PokemonGroupCell else {
            return UICollectionViewCell()
        }
        
        let group = pokemonGroups[indexPath.item]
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
