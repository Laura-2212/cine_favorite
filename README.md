# CineFavorite 

Aplicativo mobile desenvolvido em **Flutter/Dart** para busca de filmes e séries utilizando a API do **TMDB**, criação de perfil de usuário e gerenciamento de lista pessoal de favoritos.

---

##  Funcionalidades

- **Perfil de Usuário:** Cadastro de nome e foto de perfil (`shared_preferences` + `image_picker`).
- **Busca REST:** Pesquisa de filmes e séries em tempo real na API do TMDB.
- **Favoritos & Avaliação:** Persistência local em banco **SQLite** (`sqflite`) com notas de 0 a 5.
- **Interface Responsiva:** Layout intuitivo construído em Flutter com Material Design.

---

##  Tecnologias Utilizadas

- **Flutter & Dart** - Desenvolvimento mobile
- **TMDB API & HTTP** - Consumo de dados e posters (`cached_network_image`)
- **SQLite (`sqflite`)** - Banco de dados local para favoritos
- **SharedPreferences** - Persistência dos dados de perfil

---

##  Estrutura de Pastas

```text
lib/
├── config/     # api_config.dart (Chave de API)
├── database/   # db_helper.dart (SQLite)
├── models/     # movie.dart, user.dart
├── services/   # tmdb_service.dart, user_service.dart, database_service.dart
└── views/      # login, home, search, favorites, movie_detail