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
    
    // Featured Pokemon Section Header View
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
    
    private lazy var featuredSeeMoreButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("See more", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        button.setTitleColor(.systemBlue, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(featuredSeeMoreTapped), for: .touchUpInside)
        return button
    }()
    
    // Featured Pokemon Collection View
    private lazy var pokemonCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 0
        layout.sectionInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false
        cv.isPagingEnabled = false
        cv.decelerationRate = .fast
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.delegate = self
        cv.dataSource = self
        cv.tag = 1 // 用 tag 區分不同的 CollectionView
        cv.register(PokemonGroupCell.self, forCellWithReuseIdentifier: PokemonGroupCell.identifier)
        return cv
    }()
    
    // Types Section Header View
    private lazy var typesHeaderView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var typesTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Types"
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var typesSeeMoreButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("See more", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        button.setTitleColor(.systemBlue, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(typesSeeMoreTapped), for: .touchUpInside)
        return button
    }()
    
    // Types Collection View
    private lazy var typesCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 12
        layout.minimumInteritemSpacing = 0
        layout.sectionInset = UIEdgeInsets(top: 0, left: 30, bottom: 0, right: 30)
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.delegate = self
        cv.dataSource = self
        cv.tag = 2 // 用 tag 區分不同的 CollectionView
        cv.register(TypeCell.self, forCellWithReuseIdentifier: TypeCell.identifier)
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
        
        // 添加 Featured Pokemon Section
        view.addSubview(featuredHeaderView)
        featuredHeaderView.addSubview(featuredTitleLabel)
        featuredHeaderView.addSubview(featuredSeeMoreButton)
        view.addSubview(pokemonCollectionView)
        
        // 添加 Types Section
        view.addSubview(typesHeaderView)
        typesHeaderView.addSubview(typesTitleLabel)
        typesHeaderView.addSubview(typesSeeMoreButton)
        view.addSubview(typesCollectionView)
        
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
            
            // Featured See More Button
            featuredSeeMoreButton.trailingAnchor.constraint(equalTo: featuredHeaderView.trailingAnchor),
            featuredSeeMoreButton.centerYAnchor.constraint(equalTo: featuredHeaderView.centerYAnchor),
            
            // Pokemon Collection View
            pokemonCollectionView.topAnchor.constraint(equalTo: featuredHeaderView.bottomAnchor, constant: 16),
            pokemonCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            pokemonCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
            pokemonCollectionView.heightAnchor.constraint(equalToConstant: 280),
            
            // Types Header View
            typesHeaderView.topAnchor.constraint(equalTo: pokemonCollectionView.bottomAnchor, constant: 32),
            typesHeaderView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            typesHeaderView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            typesHeaderView.heightAnchor.constraint(equalToConstant: 30),
            
            // Types Title Label
            typesTitleLabel.leadingAnchor.constraint(equalTo: typesHeaderView.leadingAnchor),
            typesTitleLabel.centerYAnchor.constraint(equalTo: typesHeaderView.centerYAnchor),
            
            // Types See More Button
            typesSeeMoreButton.trailingAnchor.constraint(equalTo: typesHeaderView.trailingAnchor),
            typesSeeMoreButton.centerYAnchor.constraint(equalTo: typesHeaderView.centerYAnchor),
            
            // Types Collection View
            typesCollectionView.topAnchor.constraint(equalTo: typesHeaderView.bottomAnchor, constant: 16),
            typesCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            typesCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            typesCollectionView.heightAnchor.constraint(equalToConstant: 90)
        ])
    }
    
    // MARK: - Setup ViewModel Bindings
    private func setupViewModelBindings() {
        // 當 Pokemon 資料更新時，重新載入 CollectionView
        viewModel.onDataUpdated = { [weak self] in
            self?.pokemonCollectionView.reloadData()
        }
        
        // 當 Type 資料更新時，重新載入 CollectionView
        viewModel.onTypesUpdated = { [weak self] in
            self?.typesCollectionView.reloadData()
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
            // 同時獲取 Pokemon 和 Type 資料
            await viewModel.fetchFeaturedPokemons()
            await viewModel.fetchPokemonTypes()
        }
    }
    
    // MARK: - Actions
    @objc private func featuredSeeMoreTapped() {
        // TODO: 導航到 Pokemon 列表頁
        print("Featured see more tapped")
    }
    
    @objc private func typesSeeMoreTapped() {
        // TODO: 導航到 Types 列表頁
        print("Types see more tapped")
    }
}

// MARK: - UICollectionView DataSource & Delegate
extension HomePage: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        // tag 1 = Pokemon CollectionView, tag 2 = Types CollectionView
        if collectionView.tag == 1 {
            return viewModel.pokemonGroups.count
        } else {
            return viewModel.pokemonTypes.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // Pokemon CollectionView
        if collectionView.tag == 1 {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PokemonGroupCell.identifier, for: indexPath) as? PokemonGroupCell else {
                return UICollectionViewCell()
            }
            
            let group = viewModel.pokemonGroups[indexPath.item]
            cell.configure(with: group)
            
            return cell
        }
        // Types CollectionView
        else {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: TypeCell.identifier, for: indexPath) as? TypeCell else {
                return UICollectionViewCell()
            }
            
            let type = viewModel.pokemonTypes[indexPath.item]
            cell.configure(with: type)
            
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        // Pokemon CollectionView
        if collectionView.tag == 1 {
            let sideInset: CGFloat = 16 * 2  // 左右內邊距
            let peekWidth: CGFloat = 30  // 預覽下一組的寬度
            let cellWidth = collectionView.bounds.width - sideInset - peekWidth
            let cellHeight = collectionView.bounds.height  // 高度佔滿
            
            return CGSize(width: cellWidth, height: cellHeight)
        }
        // Types CollectionView
        else {
            let cellWidth: CGFloat = 130
            let cellHeight = collectionView.bounds.height
            
            return CGSize(width: cellWidth, height: cellHeight)
        }
    }
    
    // MARK: - UIScrollViewDelegate
    // 滑動結束時，自動對齊到最近的"組"（僅針對 Pokemon CollectionView）
    func scrollViewWillEndDragging(_ scrollView: UIScrollView, withVelocity velocity: CGPoint, targetContentOffset: UnsafeMutablePointer<CGPoint>) {
        // 只對 Pokemon CollectionView 套用吸附效果
        guard scrollView == pokemonCollectionView else { return }
        guard let layout = pokemonCollectionView.collectionViewLayout as? UICollectionViewFlowLayout else { return }
        
        let cellWidth = pokemonCollectionView.bounds.width - 16 * 2 - 30  // cell 寬度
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
