class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final double price;
  final String imageUrl;
  final String genre;
  final double rating;
  final int pages;
  final String publishedDate;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.genre,
    required this.rating,
    required this.pages,
    required this.publishedDate,
  });

  // Sample books data
  static List<Book> getSampleBooks() {
    return [
      Book(
        id: '1',
        title: 'The Great Gatsby',
        author: 'F. Scott Fitzgerald',
        description: 'A classic American novel set in the Jazz Age, following the mysterious Jay Gatsby and his obsession with the beautiful Daisy Buchanan. This masterpiece explores themes of wealth, love, and the American Dream.',
        price: 12.99,
        imageUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=300&h=400&fit=crop',
        genre: 'Classic Literature',
        rating: 4.2,
        pages: 180,
        publishedDate: '1925',
      ),
      Book(
        id: '2',
        title: 'To Kill a Mockingbird',
        author: 'Harper Lee',
        description: 'A gripping tale of racial injustice and childhood innocence in the American South. Through the eyes of Scout Finch, we witness her father\'s courageous defense of a black man falsely accused of rape.',
        price: 14.99,
        imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&h=400&fit=crop',
        genre: 'Fiction',
        rating: 4.5,
        pages: 281,
        publishedDate: '1960',
      ),
      Book(
        id: '3',
        title: '1984',
        author: 'George Orwell',
        description: 'A dystopian masterpiece that explores totalitarianism, surveillance, and the manipulation of truth. Winston Smith\'s struggle against the oppressive Party in a world where Big Brother is always watching.',
        price: 13.99,
        imageUrl: 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=300&h=400&fit=crop',
        genre: 'Dystopian Fiction',
        rating: 4.3,
        pages: 328,
        publishedDate: '1949',
      ),
      Book(
        id: '4',
        title: 'Pride and Prejudice',
        author: 'Jane Austen',
        description: 'A romantic novel that follows Elizabeth Bennet as she navigates love, class, and social expectations in Regency England. A timeless story of first impressions and second chances.',
        price: 11.99,
        imageUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=300&h=400&fit=crop',
        genre: 'Romance',
        rating: 4.4,
        pages: 432,
        publishedDate: '1813',
      ),
      Book(
        id: '5',
        title: 'The Catcher in the Rye',
        author: 'J.D. Salinger',
        description: 'A coming-of-age story following Holden Caulfield, a teenager expelled from prep school who wanders New York City. A profound exploration of teenage alienation and the transition to adulthood.',
        price: 10.99,
        imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&h=400&fit=crop',
        genre: 'Coming-of-Age',
        rating: 3.9,
        pages: 277,
        publishedDate: '1951',
      ),
      Book(
        id: '6',
        title: 'Lord of the Flies',
        author: 'William Golding',
        description: 'A group of British boys stranded on an uninhabited island must govern themselves. This allegorical novel explores the thin veneer of civilization and the darkness within human nature.',
        price: 12.49,
        imageUrl: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=300&h=400&fit=crop',
        genre: 'Allegory',
        rating: 4.0,
        pages: 224,
        publishedDate: '1954',
      ),
      Book(
        id: '7',
        title: 'The Hobbit',
        author: 'J.R.R. Tolkien',
        description: 'A fantasy adventure following Bilbo Baggins, a hobbit who joins a quest to reclaim a dwarf kingdom from the dragon Smaug. A prelude to the epic Lord of the Rings trilogy.',
        price: 15.99,
        imageUrl: 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=300&h=400&fit=crop',
        genre: 'Fantasy',
        rating: 4.6,
        pages: 310,
        publishedDate: '1937',
      ),
      Book(
        id: '8',
        title: 'Fahrenheit 451',
        author: 'Ray Bradbury',
        description: 'In a dystopian future where books are banned and firemen burn them, Guy Montag begins to question his role in society. A powerful commentary on censorship and the importance of literature.',
        price: 13.49,
        imageUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=300&h=400&fit=crop',
        genre: 'Science Fiction',
        rating: 4.1,
        pages: 256,
        publishedDate: '1953',
      ),
    ];
  }
}
