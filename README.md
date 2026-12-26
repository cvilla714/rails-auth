# REST API in Rails

> Project was about creating a REST API in rails
> that can be consumed in the Front End Using React and RTK Query
> based on the following ERD Model
> ![screenshot](./erd_model_for_rest_api.png)

## Built With

- Ruby
- Rails
- PostgreSQL

## Live Demo

[Expenses Tracker, the app that uses this API](https://upbeat-montalcini-94dc0b.netlify.app)

## Getting Started

**To get a copy of the code please click on the green button on the top right corner that says Code**

### Prerequisites

- Ruby 3.3 or newer
- PostgreSQL

### Install

**Now to clone it to your local machine please open your terminal and paste this code `git@github.com:cvilla714/rails-auth.git`**

**Then you can go into the directory by typig `cd rails-auth`**

**Finally run `bin/setup`. It installs the gems and prepares the database with example data**

### Usage

**Run `bin/rails s` to start the API at http://localhost:3001. The [React app](https://github.com/cvilla714/tracker-expenses-app) uses it from there. You can log in with `luffy@onepiece.com` and `local-only-password`**

### Endpoints

| Request | Use |
| --- | --- |
| `POST /api/registrations` | Create an account and sign in |
| `POST /api/sessions` | Sign in |
| `GET /api/logged_in` | See who is signed in |
| `DELETE /api/logout` | Sign out |
| `GET, POST /api/expenses` | List or add your expenses |
| `PUT, DELETE /api/expenses/:id` | Change or delete one of your expenses |

### Deploy

The `Dockerfile` runs the API on Vercel or any other container host. Set `SECRET_KEY_BASE` to a long random text and `DATABASE_URL` to a PostgreSQL database. The tables are created or updated when the server starts.

### Test

**In order to run the test please type the following command from the terminal `rspec --format=documentation`**

## Authors

👤 **Cosmel Villalobos**

- Github: [@cvilla714](https://github.com/cvilla714)
- Twitter: [@kckeyti](https://twitter.com/kckeyti)
- LinkedIn: [Cosmel Villalobos](https://www.linkedin.com/in/cosvilla/)

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

Feel free to check the [issues page](https://github.com/cvilla714/rails-auth/issues).

## Show your support

Give a ⭐️ if you like this project!

## Acknowledgment

- Microverse
- Gregoire Vella on Behance

## 📝 License

This project is [MIT](https://github.com/cvilla714/rails-auth/blob/master/LICENSE) licensed.
