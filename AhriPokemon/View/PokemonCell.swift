//
//  PokemonCell.swift
//  AhriPokemon
//
//  Created by 鄒雨彤 on 2025/11/14.
//

import UIKit

// MARK: - Pokemon Cell
class PokemonCell: UICollectionViewCell {
    
    static let identifier = "PokemonCell"
    
    // MARK: - UI Components
    private lazy var containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear  // 移除背景，讓 3 個 cell 共用外框
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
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
    
    private lazy var separatorLine: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.systemGray5
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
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
        contentView.addSubview(containerView)
        containerView.addSubview(pokemonImageView)
        containerView.addSubview(numberLabel)
        containerView.addSubview(nameLabel)
        containerView.addSubview(typesStackView)
        containerView.addSubview(favoriteButton)
        containerView.addSubview(separatorLine)
        
        NSLayoutConstraint.activate([
            // Container View
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            // Pokemon Image View (左側，正方形背景)
            pokemonImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 12),
            pokemonImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            pokemonImageView.widthAnchor.constraint(equalToConstant: 60),
            pokemonImageView.heightAnchor.constraint(equalToConstant: 60),
            
            // Favorite Button (右側中間)
            favoriteButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            favoriteButton.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            favoriteButton.widthAnchor.constraint(equalToConstant: 32),
            favoriteButton.heightAnchor.constraint(equalToConstant: 32),
            
            // Number Label (圖片右邊，靠上)
            numberLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 16),
            numberLabel.leadingAnchor.constraint(equalTo: pokemonImageView.trailingAnchor, constant: 12),
            
            // Name Label (編號下方)
            nameLabel.topAnchor.constraint(equalTo: numberLabel.bottomAnchor, constant: 4),
            nameLabel.leadingAnchor.constraint(equalTo: pokemonImageView.trailingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(equalTo: favoriteButton.leadingAnchor, constant: -8),
            
            // Types Stack View (名稱下方)
            typesStackView.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 6),
            typesStackView.leadingAnchor.constraint(equalTo: pokemonImageView.trailingAnchor, constant: 12),
            typesStackView.trailingAnchor.constraint(equalTo: favoriteButton.leadingAnchor, constant: -8),
            typesStackView.heightAnchor.constraint(equalToConstant: 22),
            
            // Separator Line (底部分隔線)
            separatorLine.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 12),
            separatorLine.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            separatorLine.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            separatorLine.heightAnchor.constraint(equalToConstant: 1),
        ])
    }
    
    // MARK: - Configuration (使用寫死的資料)
    func configure(with pokemon: PokemonDisplayData, isLastInGroup: Bool = false) {
        self.pokemonId = pokemon.id
        numberLabel.text = "#\(pokemon.id)"
        nameLabel.text = pokemon.name
        
        // TODO: 之後載入真實圖片
        // 現在先用系統圖示或顏色佔位
        pokemonImageView.backgroundColor = .systemGray5
        
        // 設定屬性標籤
        typesStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        for type in pokemon.types {
            let typeLabel = createTypeLabel(type: type)
            typesStackView.addArrangedSubview(typeLabel)
        }
        
        // 設定收藏狀態
        favoriteButton.isSelected = isFavorited(id: pokemon.id)
        
        // 如果是每組的最後一個，隱藏分隔線
        separatorLine.isHidden = isLastInGroup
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
        case "bug": return UIColor(red: 0.65, green: 0.75, blue: 0.13, alpha: 1.0)
        case "normal": return UIColor(red: 0.65, green: 0.65, blue: 0.47, alpha: 1.0)
        case "electric": return UIColor(red: 0.98, green: 0.82, blue: 0.18, alpha: 1.0)
        case "ground": return UIColor(red: 0.89, green: 0.75, blue: 0.42, alpha: 1.0)
        case "fairy": return UIColor(red: 0.95, green: 0.59, blue: 0.76, alpha: 1.0)
        case "fighting": return UIColor(red: 0.75, green: 0.19, blue: 0.16, alpha: 1.0)
        case "psychic": return UIColor(red: 0.98, green: 0.33, blue: 0.45, alpha: 1.0)
        case "rock": return UIColor(red: 0.72, green: 0.63, blue: 0.39, alpha: 1.0)
        case "ghost": return UIColor(red: 0.44, green: 0.35, blue: 0.60, alpha: 1.0)
        case "ice": return UIColor(red: 0.40, green: 0.85, blue: 0.87, alpha: 1.0)
        case "dragon": return UIColor(red: 0.44, green: 0.22, blue: 0.98, alpha: 1.0)
        case "dark": return UIColor(red: 0.44, green: 0.35, blue: 0.29, alpha: 1.0)
        case "steel": return UIColor(red: 0.73, green: 0.73, blue: 0.82, alpha: 1.0)
        case "flying": return UIColor(red: 0.66, green: 0.70, blue: 0.95, alpha: 1.0)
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

