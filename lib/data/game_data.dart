import '../models/game_category.dart';
import '../models/game_item.dart';

class GameData {
  static Map<GameCategory, List<GameItem>> getGameData() {
    return {
      GameCategory.flags: [
        GameItem(
          id: 'flag_1',
          question: 'Which country does this flag belong to?',
          answer: 'France',
          imageUrl: 'https://flagcdn.com/w320/fr.png',
          options: ['USA', 'France', 'Canada'],
        ),
        GameItem(
          id: 'flag_2',
          question: 'Identify this flag',
          answer: 'USA',
          imageUrl: 'https://flagcdn.com/w320/us.png',
          options: ['USA', 'UK', 'Australia'],
        ),
        GameItem(
          id: 'flag_3',
          question: 'Which country?',
          answer: 'Japan',
          imageUrl: 'https://flagcdn.com/w320/jp.png',
          options: ['China', 'Japan', 'South Korea'],
        ),
        GameItem(
          id: 'flag_4',
          question: 'Name this country',
          answer: 'India',
          imageUrl: 'https://flagcdn.com/w320/in.png',
          options: ['India', 'Pakistan', 'Bangladesh'],
        ),
        GameItem(
          id: 'flag_5',
          question: 'Guess the country',
          answer: 'Brazil',
          imageUrl: 'https://flagcdn.com/w320/br.png',
          options: ['Brazil', 'Argentina', 'Mexico'],
        ),
      ],
      GameCategory.logos: [
        GameItem(
          id: 'logo_1',
          question: 'Which company logo is this?',
          answer: 'Nike',
          hint: 'Just Do It',
          options: ['Adidas', 'Nike', 'Puma'],
        ),
        GameItem(
          id: 'logo_2',
          question: 'Identify this brand',
          answer: 'Apple',
          hint: 'Think different',
          options: ['Apple', 'Samsung', 'Google'],
        ),
        GameItem(
          id: 'logo_3',
          question: 'Which tech company?',
          answer: 'Google',
          hint: 'Search engine',
          options: ['Google', 'Microsoft', 'Amazon'],
        ),
        GameItem(
          id: 'logo_4',
          question: 'Name this brand',
          answer: 'McDonald\'s',
          hint: 'Golden arches',
          options: ['Burger King', 'McDonald\'s', 'KFC'],
        ),
        GameItem(
          id: 'logo_5',
          question: 'Guess the company',
          answer: 'Coca-Cola',
          hint: 'Red and white',
          options: ['Pepsi', 'Coca-Cola', 'Sprite'],
        ),
      ],
      GameCategory.food: [
        GameItem(
          id: 'food_1',
          question: 'R + 🧊 = ?',
          answer: 'Rice',
          hint: 'R + Ice',
        ),
        GameItem(
          id: 'food_2',
          question: '🥚 + 🍞 = ?',
          answer: 'Egg Sandwich',
          hint: 'Egg + Bread',
        ),
        GameItem(
          id: 'food_3',
          question: '🍎 + 🥧 = ?',
          answer: 'Apple Pie',
          hint: 'Apple + Pie',
        ),
        GameItem(
          id: 'food_4',
          question: '🍌 + 🥛 = ?',
          answer: 'Banana Milkshake',
          hint: 'Banana + Milk',
        ),
        GameItem(
          id: 'food_5',
          question: '🍕 + 🍕 = ?',
          answer: 'Double Pizza',
          hint: 'Pizza + Pizza',
        ),
      ],
      GameCategory.drinks: [
        GameItem(
          id: 'drink_1',
          question: '🌀 + TA = ?',
          answer: 'Fanta',
          hint: 'Fan + TA',
        ),
        GameItem(
          id: 'drink_2',
          question: '🥤 + 🍋 = ?',
          answer: 'Lemonade',
          hint: 'Soda + Lemon',
        ),
        GameItem(
          id: 'drink_3',
          question: '☕ + 🥛 = ?',
          answer: 'Latte',
          hint: 'Coffee + Milk',
        ),
        GameItem(
          id: 'drink_4',
          question: '🍵 + 🍯 = ?',
          answer: 'Honey Tea',
          hint: 'Tea + Honey',
        ),
        GameItem(
          id: 'drink_5',
          question: '🧊 + 💧 = ?',
          answer: 'Ice Water',
          hint: 'Ice + Water',
        ),
      ],
      GameCategory.cities: [
        GameItem(
          id: 'city_1',
          question: '❤️ + ली = ?',
          answer: 'Delhi',
          hint: 'Heart (Dil) + Lee',
        ),
        GameItem(
          id: 'city_2',
          question: '🗼 + 🗼 = ?',
          answer: 'Paris',
          hint: 'Eiffel Tower',
        ),
        GameItem(
          id: 'city_3',
          question: '🗽 + 🏙️ = ?',
          answer: 'New York',
          hint: 'Statue of Liberty',
        ),
        GameItem(
          id: 'city_4',
          question: '🐻 + 🏔️ = ?',
          answer: 'Bern',
          hint: 'Bear + Mountain',
        ),
        GameItem(
          id: 'city_5',
          question: '🌉 + 🌁 = ?',
          answer: 'San Francisco',
          hint: 'Golden Gate Bridge',
        ),
      ],
      GameCategory.songs: [
        GameItem(
          id: 'song_1',
          question: '🎵 🎵 🎵',
          answer: 'Happy Birthday',
          hint: 'Celebration song',
        ),
        GameItem(
          id: 'song_2',
          question: '❤️ 💔 😢',
          answer: 'Love Story',
          hint: 'Romantic song',
        ),
        GameItem(
          id: 'song_3',
          question: '🎤 🎸 🥁',
          answer: 'Rock Song',
          hint: 'Music instruments',
        ),
        GameItem(
          id: 'song_4',
          question: '🌙 ⭐ 🌠',
          answer: 'Twinkle Twinkle',
          hint: 'Stars in the sky',
        ),
        GameItem(
          id: 'song_5',
          question: '🎉 🎊 🎈',
          answer: 'Celebration',
          hint: 'Party song',
        ),
      ],
      GameCategory.voices: [
        GameItem(
          id: 'voice_1',
          question: 'Guess the voice',
          answer: 'Amitabh Bachchan',
          hint: 'Bollywood legend',
          options: ['Amitabh Bachchan', 'Shah Rukh Khan', 'Salman Khan'],
        ),
        GameItem(
          id: 'voice_2',
          question: 'Who is speaking?',
          answer: 'Lata Mangeshkar',
          hint: 'Nightingale of India',
          options: ['Lata Mangeshkar', 'Asha Bhosle', 'Shreya Ghoshal'],
        ),
        GameItem(
          id: 'voice_3',
          question: 'Identify the voice',
          answer: 'Morgan Freeman',
          hint: 'Narrator voice',
          options: ['Morgan Freeman', 'James Earl Jones', 'David Attenborough'],
        ),
        GameItem(
          id: 'voice_4',
          question: 'Guess the singer',
          answer: 'Arijit Singh',
          hint: 'Romantic voice',
          options: ['Arijit Singh', 'Atif Aslam', 'Rahat Fateh Ali Khan'],
        ),
        GameItem(
          id: 'voice_5',
          question: 'Who is this?',
          answer: 'David Attenborough',
          hint: 'Nature documentary',
          options: ['David Attenborough', 'Morgan Freeman', 'Oprah Winfrey'],
        ),
      ],
    };
  }

  static List<GameItem> getItemsForCategory(GameCategory category) {
    return getGameData()[category] ?? [];
  }
}

