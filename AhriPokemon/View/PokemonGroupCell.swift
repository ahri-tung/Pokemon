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
        stack.spacing = 4  // Pokemon 之間的間距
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
                pokemonView.configure(with: pokemons[index])
            }
        }
    }
}

// MARK: - Pokemon Cell View (單個 Pokemon 的 View)
class PokemonCellView: UIView {
    
    // MARK: - UI Components
    private lazy var pokemonImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.backgroundColor = .systemGray6
        iv.layer.cornerRadius = 8
        iv.clipsToBounds = true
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
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup UI
    private func setupUI() {
        addSubview(pokemonImageView)
        addSubview(numberLabel)
        addSubview(nameLabel)
        addSubview(typesStackView)
        addSubview(favoriteButton)
        
        NSLayoutConstraint.activate([
            // Pokemon Image View (左側)
            pokemonImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            pokemonImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            pokemonImageView.widthAnchor.constraint(equalToConstant: 60),
            pokemonImageView.heightAnchor.constraint(equalToConstant: 60),
            
            // Favorite Button (右側)
            favoriteButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            favoriteButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            favoriteButton.widthAnchor.constraint(equalToConstant: 32),
            favoriteButton.heightAnchor.constraint(equalToConstant: 32),
            
            // Number Label
            numberLabel.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            numberLabel.leadingAnchor.constraint(equalTo: pokemonImageView.trailingAnchor, constant: 12),
            
            // Name Label
            nameLabel.topAnchor.constraint(equalTo: numberLabel.bottomAnchor, constant: 4),
            nameLabel.leadingAnchor.constraint(equalTo: pokemonImageView.trailingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(equalTo: favoriteButton.leadingAnchor, constant: -8),
            
            // Types Stack View
            typesStackView.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 6),
            typesStackView.leadingAnchor.constraint(equalTo: pokemonImageView.trailingAnchor, constant: 12),
            typesStackView.trailingAnchor.constraint(equalTo: favoriteButton.leadingAnchor, constant: -8),
            typesStackView.heightAnchor.constraint(equalToConstant: 22),
        ])
    }
    
    // MARK: - Configuration
    func configure(with pokemon: PokemonDisplayData) {
        self.pokemonId = pokemon.id
        numberLabel.text = "#\(pokemon.id)"
        nameLabel.text = pokemon.name
        
        // TODO: 載入圖片
        pokemonImageView.backgroundColor = .systemGray5
        
        // 設定屬性標籤
        typesStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        for type in pokemon.types {
            let typeLabel = createTypeLabel(type: type)
            typesStackView.addArrangedSubview(typeLabel)
        }
        
        // 設定收藏狀態
        favoriteButton.isSelected = isFavorited(id: pokemon.id)
    }
    
    // MARK: - Create Type Label
    private func createTypeLabel(type: String) -> UILabel {
        let label = UILabel()
        label.text = type
        label.font = UIFont.systemFont(ofSize: 10, weight: .medium)
        label.textColor = .white
        label.textAlignment = .center
        label.layer.cornerRadius = 6
        label.clipsToBounds = true
        label.backgroundColor = getTypeColor(type: type)
        
        return label
    }
    
    // MARK: - Type Colors
    private func getTypeColor(type: String) -> UIColor {
        switch type.lowercased() {
        case "grass": return UIColor(red: 0.48, green: 0.78, blue: 0.27, alpha: 1.0)
        case "poison": return UIColor(red: 0.64, green: 0.25, blue: 0.64, alpha: 1.0)
        case "fire": return UIColor(red: 0.93, green: 0.51, blue: 0.19, alpha: 1.0)
        case "water": return UIColor(red: 0.25, green: 0.53, blue: 0.96, alpha: 1.0)
        default: return .systemGray
        }
    }
    
    // MARK: - Favorite Actions
    @objc private func favoriteTapped() {
        guard let id = pokemonId else { return }
        
        favoriteButton.isSelected.toggle()
        
        if favoriteButton.isSelected {
            addFavorite(id: id)
        } else {
            removeFavorite(id: id)
        }
    }
    
    private func isFavorited(id: Int) -> Bool {
        let favorites = UserDefaults.standard.array(forKey: "FavoritePokemon") as? [Int] ?? []
        return favorites.contains(id)
    }
    
    private func addFavorite(id: Int) {
        var favorites = UserDefaults.standard.array(forKey: "FavoritePokemon") as? [Int] ?? []
        if !favorites.contains(id) {
            favorites.append(id)
            UserDefaults.standard.set(favorites, forKey: "FavoritePokemon")
        }
    }
    
    private func removeFavorite(id: Int) {
        var favorites = UserDefaults.standard.array(forKey: "FavoritePokemon") as? [Int] ?? []
        if let index = favorites.firstIndex(of: id) {
            favorites.remove(at: index)
            UserDefaults.standard.set(favorites, forKey: "FavoritePokemon")
        }
    }
}

