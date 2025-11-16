//
//  PokemonGroupCell.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import UIKit

// MARK: - Pokemon Group Cell (包含 3 個 Pokemon 的容器)
class PokemonGroupCell: UICollectionViewCell {
    
    static let identifier = "PokemonGroupCell"
    
    // MARK: - Callbacks
    /// 當 Pokemon Cell 被點擊時的回調
    var onPokemonTapped: ((PokemonDisplayData) -> Void)?
    
    // MARK: - UI Components
    private lazy var containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 16
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.08
        view.layer.shadowOffset = CGSize(width: 0, height: 2)
        view.layer.shadowRadius = 8
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 0  // Pokemon 之間的間距
        stack.distribution = .fill  // 改為 .fill，讓每個 view 根據自己的高度
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    // 3 個 Pokemon Cell Views
    private var pokemonViews: [PokemonCellView] = []
    
    // MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup UI
    private func setupUI() {
        contentView.addSubview(containerView)
        containerView.addSubview(stackView)
        
        // 創建 3 個 Pokemon Cell View
        for i in 0..<3 {
            let pokemonView = PokemonCellView()
            pokemonView.translatesAutoresizingMaskIntoConstraints = false
            pokemonViews.append(pokemonView)
            stackView.addArrangedSubview(pokemonView)
        }
        
        // 確保所有 PokemonCellView 有相同的高度
        if pokemonViews.count == 3 {
            NSLayoutConstraint.activate([
                pokemonViews[0].heightAnchor.constraint(equalTo: pokemonViews[1].heightAnchor),
                pokemonViews[1].heightAnchor.constraint(equalTo: pokemonViews[2].heightAnchor)
            ])
        }
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 4),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -4),
            
            stackView.topAnchor.constraint(equalTo: containerView.topAnchor),
            stackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
        ])
    }
    
    // MARK: - Configuration
    func configure(with pokemons: [PokemonDisplayData]) {
        for (index, pokemonView) in pokemonViews.enumerated() {
            if index < pokemons.count {
                let pokemon = pokemons[index]
                pokemonView.configure(with: pokemon)
                
                // 設定點擊回調
                pokemonView.onTapped = { [weak self] tappedPokemon in
                    self?.onPokemonTapped?(tappedPokemon)
                }
            }
        }
    }
}

// MARK: - Pokemon Cell View (單個 Pokemon 的 View)
class PokemonCellView: UIView {
    
    // MARK: - Callbacks
    /// 當 Cell 被點擊時的回調
    var onTapped: ((PokemonDisplayData) -> Void)?
    
    // MARK: - Properties
    private var currentPokemon: PokemonDisplayData?
    
    // MARK: - UI Components
    // 圖片背景容器（60x60，灰色圓角背景）
    private lazy var imageBackgroundView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6
        view.layer.cornerRadius = 8
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var pokemonImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.backgroundColor = .clear
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private lazy var numberLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 12, weight: .semibold)
        label.textColor = .systemGray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var typesStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 4
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    // 垂直 StackView 來包含標題行和屬性行，實現垂直置中
    private lazy var contentStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.distribution = .equalSpacing
        stack.alignment = .leading
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    // 水平容器來包含 numberLabel 和 nameLabel
    private lazy var titleContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var favoriteButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(UIImage(named: "greyBall"), for: .normal)
        button.setImage(UIImage(named: "redBall"), for: .selected)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(favoriteTapped), for: .touchUpInside)
        return button
    }()
    
    private var pokemonId: Int?
    
    // MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupNotificationObserver()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    deinit {
        // 移除通知觀察者
        NotificationCenter.default.removeObserver(self)
    }
    
    // MARK: - Setup UI
    private func setupUI() {
        // 建立層級結構
        addSubview(imageBackgroundView)
        imageBackgroundView.addSubview(pokemonImageView)
        addSubview(contentStackView)
        addSubview(favoriteButton)
        
        // 將 numberLabel 和 nameLabel 放入 titleContainerView
        titleContainerView.addSubview(numberLabel)
        titleContainerView.addSubview(nameLabel)
        
        // 將 titleContainerView 和 typesStackView 加入 contentStackView
        contentStackView.addArrangedSubview(titleContainerView)
        contentStackView.addArrangedSubview(typesStackView)
        
        // 添加點擊手勢
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        addGestureRecognizer(tapGesture)
        isUserInteractionEnabled = true
        
        NSLayoutConstraint.activate([
            // Image Background View (60x60 灰色背景)
            imageBackgroundView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            imageBackgroundView.centerYAnchor.constraint(equalTo: centerYAnchor),
            imageBackgroundView.widthAnchor.constraint(equalToConstant: 60),
            imageBackgroundView.heightAnchor.constraint(equalToConstant: 60),
            
            // Pokemon Image View (50x50，置中於背景中)
            pokemonImageView.centerXAnchor.constraint(equalTo: imageBackgroundView.centerXAnchor),
            pokemonImageView.centerYAnchor.constraint(equalTo: imageBackgroundView.centerYAnchor),
            pokemonImageView.widthAnchor.constraint(equalToConstant: 50),
            pokemonImageView.heightAnchor.constraint(equalToConstant: 50),
            
            // Favorite Button (右側，垂直置中)
            favoriteButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            favoriteButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            favoriteButton.widthAnchor.constraint(equalToConstant: 32),
            favoriteButton.heightAnchor.constraint(equalToConstant: 30),
            
            // Content StackView (中間，垂直置中)
            contentStackView.leadingAnchor.constraint(equalTo: imageBackgroundView.trailingAnchor, constant: 12),
            contentStackView.trailingAnchor.constraint(equalTo: favoriteButton.leadingAnchor, constant: -8),
            contentStackView.centerYAnchor.constraint(equalTo: centerYAnchor),
            
            // Title Container 內部佈局
            numberLabel.topAnchor.constraint(equalTo: titleContainerView.topAnchor),
            numberLabel.leadingAnchor.constraint(equalTo: titleContainerView.leadingAnchor),
            numberLabel.bottomAnchor.constraint(equalTo: titleContainerView.bottomAnchor),
            
            nameLabel.leadingAnchor.constraint(equalTo: numberLabel.trailingAnchor, constant: 6),
            nameLabel.centerYAnchor.constraint(equalTo: numberLabel.centerYAnchor),
            nameLabel.trailingAnchor.constraint(lessThanOrEqualTo: titleContainerView.trailingAnchor),
            
            // Types Stack View
            typesStackView.heightAnchor.constraint(equalToConstant: 22),
            typesStackView.widthAnchor.constraint(equalTo: contentStackView.widthAnchor),
        ])
    }
    
    // MARK: - Configuration
    func configure(with pokemon: PokemonDisplayData) {
        self.currentPokemon = pokemon
        self.pokemonId = pokemon.id
        numberLabel.text = "#\(pokemon.id)"
        nameLabel.text = pokemon.name
        
        // 載入 Pokemon 圖片
        ImageLoader.shared.loadImage(from: pokemon.imageURL, into: pokemonImageView)
        
        // 設定屬性標籤
        typesStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        for type in pokemon.types {
            let typeLabel = createTypeLabel(type: type)
            typesStackView.addArrangedSubview(typeLabel)
        }
        
        // 設定收藏狀態
        favoriteButton.isSelected = FavoriteManager.shared.isFavorited(id: pokemon.id)
    }
    
    
    // MARK: - Create Type Label
    private func createTypeLabel(type: String) -> UILabel {
        return PokemonUILabel.createTypeLabel(type: type)
    }
    
    // MARK: - Setup Notification Observer
    private func setupNotificationObserver() {
        // 監聽收藏狀態變化通知
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(favoriteDidChange(_:)),
            name: FavoriteManager.favoriteDidChangeNotification,
            object: nil
        )
    }
    
    // MARK: - Tap Actions
    @objc private func handleTap() {
        guard let pokemon = currentPokemon else { return }
        onTapped?(pokemon)
    }
    
    // MARK: - Favorite Actions
    @objc private func favoriteTapped() {
        guard let id = pokemonId else { return }
        
        // 使用 FavoriteManager 切換收藏狀態
        let isFavorited = FavoriteManager.shared.toggleFavorite(id: id)
        favoriteButton.isSelected = isFavorited
    }
    
    @objc private func favoriteDidChange(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let changedPokemonId = userInfo["pokemonId"] as? Int,
              let isFavorited = userInfo["isFavorited"] as? Bool,
              let currentPokemonId = pokemonId,
              changedPokemonId == currentPokemonId else {
            return
        }
        
        // 更新按鈕狀態
        DispatchQueue.main.async { [weak self] in
            self?.favoriteButton.isSelected = isFavorited
        }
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
