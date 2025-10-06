
<video src="https://github.com/user-attachments/assets/748f5b42-e7a8-4a26-adc9-287ac0fb5aaf" height="300"></video>

# Vélib Stations Watch App

Cette application Apple Watch vous permet de consulter les notes des stations Vélib de vos stations préférées.

## Configuration

1. **Fichier .env** : 
   - Copiez le fichier `.env` et personnalisez-le avec vos tokens
   - Remplacez `BEARER_TOKEN` par votre token complet obtenu depuis les cookies de l'API Vélib
   - Le token se trouve dans le cookie `BEARER=...`
   - Les autres cookies peuvent aussi être personnalisés si nécessaire

2. **Ajout au projet Xcode** :
   - Glissez le fichier `.env` dans votre projet Xcode
   - Assurez-vous qu'il est inclus dans le target "velibo Watch App"

## Stations préférées

L'application affiche 3 stations par défaut :
- Cordelières - Arago
- Esplanade du Foncet - Camille Desmoulins
- Chemin de Bretagne

## Utilisation

- **Page d'accueil** : Liste simple des stations (pas de chargement automatique)
- **Clic sur une station** : Navigation vers la page de détail
- **Page de détail** : Chargement des données et affichage de tous les vélos avec :
  - L'ID de chaque vélo
  - La note sous forme d'étoiles (maximum 3 étoiles)
  - Le type (électrique/mécanique)
  - Le statut de disponibilité
  - Le nombre d'avis

## Structure du projet

- `ContentView.swift` : Liste simple des stations (sans chargement)
- `StationDetailView.swift` : Vue détaillée avec tous les vélos d'une station
- `Constants.swift` : Configuration API et stations préférées  
- `EnvManager.swift` : Gestionnaire pour lire le fichier .env
- `VelibNetworkService.swift` : Service pour les appels API
- `StationRowView.swift` : Vue pour afficher une ligne de station (utilisée uniquement dans le détail)
- `StarRatingView.swift` : Vue pour afficher les étoiles de notation
- `.env` : Fichier de configuration avec les tokens (à personnaliser)

## API

L'application fait des requêtes POST vers :
`https://www.velib-metropole.fr/api/secured/searchStation`

Avec le payload :
```json
{
  "stationName": "Nom de la station",
  "disponibility": "yes"
}
```
