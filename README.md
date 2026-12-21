# Reading Room — Want to Read Books

A public book app by Aileen, managed by Muse.

- Find books by title, author, or ISBN, or browse genre shelves
  (book data and covers come from the Open Library catalog).
- Tap any book to read its back blurb, plus a "Where to get this book"
  section linking to Open Library, library search (WorldCat), Google
  Books, Bookshop.org, and Amazon.
- Save books to a **Want to Read** list.
- **Check out** a book from the list — it gets a due date three weeks out,
  and can be renewed, returned, or marked finished with a star rating.
- Books can also be added by hand.
- Everyone gets their own account: sign in with an email link (Gmail sign-in coming once the app is registered with Google) from the little circle in the top-right corner — it shows your name and profile pic once you're in — and your
  shelf saves in a Supabase Postgres database (table `shelf_books`,
  see `database.sql`), so it follows you to any device. Row-level
  security means each person can only see their own books. Guests'
  shelves save in their browser and move into their account on sign-in.

Style: light pink, peach, and pastel yellow, Comic Sans, books in one
vertical scroll, with kawaii reading cats.

## Run it

Open `index.html` in a browser, or serve this folder with any static host
(such as GitHub Pages).
