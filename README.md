# 📖 Recueil de Cantiques – Mont-Sinaï de Dang

Application mobile Flutter de **recueil de cantiques chrétiens**, développée pour l’église **Mont-Sinaï de Dang**.  
L’application est **entièrement hors-ligne**, moderne, simple à utiliser et pensée pour un usage en culte, répétitions et méditation personnelle.

---

## ✨ Fonctionnalités principales

- 📚 **Liste complète des cantiques**
- 🔢 **Navigation par numéros** (comme dans le recueil papier)
- 🔍 **Recherche rapide** par titre ou numéro
- ⭐ **Gestion des chants favoris**
- 📤 **Partage des chants** (WhatsApp, SMS, Email, etc.)
- 🌙 **Mode clair / sombre** (adapté au système)
- 📴 **Fonctionnement 100% hors-ligne**
- 📖 **Page “À propos”** avec le texte officiel du recueil
- 🎨 **Interface moderne et épurée**
- 🧊 **Menu Drawer avec effet verre (flou + transparence)**

---

## 🏛️ Contexte

Cette application est conçue pour faciliter l’utilisation du recueil de cantiques de l’église **Mont-Sinaï de Dang**, en offrant :
- un accès rapide aux chants
- une navigation intuitive
- une meilleure lisibilité sur téléphone

Elle s’inspire directement de l’organisation du recueil papier, tout en apportant les avantages du numérique.

---

## 🛠️ Technologies utilisées

- **Flutter** (Dart)
- **SQLite** (stockage local des chants)
- **Shared Preferences** (gestion des favoris)
- **share_plus** (partage des chants)
- **Material Design / Material 3**

---

## 📂 Structure du projet (simplifiée)
lib/
├── screens/ # Écrans de l’application
├── models/ # Modèles de données (Chant)
├── data/ # SQLite & chargement des données
├── services/ # Favoris, logique métier
assets/
├── data/ # Fichiers JSON (chants, à propos)
└── images/ # Logo de l’église


---

## 🚀 Installation & lancement

### Prérequis
- Flutter installé
- Android Studio ou VS Code
- Un téléphone Android ou un émulateur

### Lancer le projet
```bash
flutter pub get
flutter run

📱 Plateformes ciblées

✅ Android

⏳ iOS (prévu)

⏳ Web / Desktop (optionnel)

🔮 Améliorations futures (idées)

📌 Aller directement à un numéro précis

🖼️ Partage des chants sous forme d’image

🎼 Ajout de partitions ou audios (optionnel)

🌍 Gestion de plusieurs langues

☁️ Synchronisation cloud (optionnelle)

🙏 Remerciements

Projet réalisé pour l’église Mont-Sinaï de Dang,
avec pour objectif de servir l’adoration, la louange et la diffusion des cantiques chrétiens à travers le numérique.

👤 Auteur

TODOU Felix
Développeur Flutter / Ingénieur en génie numérique


« Chantez à l’Éternel un cantique nouveau ! » – Psaume 96:1
