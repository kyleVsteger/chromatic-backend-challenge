# Projectator

A GraphQL API for creating and managing projects, built with Elixir, Phoenix, and Absinthe.

---

## Prerequisites

- **Elixir** 1.16+
- **PostgreSQL** 14+ ([Postgresapp](https://postgresapp.com/) is an easy install if you're on a mac)
  - If you already have Postgres running locally, this will use the default port and create a couple new databases

If you don't have Elixir installed, [asdf](https://asdf-vm.com/) is a good version manager. With asdf:

```bash
asdf plugin add erlang
asdf plugin add elixir
asdf install
```

---

## Setup

```bash
# Install dependencies
mix deps.get

# Create the database, run migrations, and seed data
mix ecto.setup

# Start the server
mix phx.server
```

The GraphQL endpoint is available at:

- **GraphiQL (interactive playground):** http://localhost:4000/graphiql
- **GraphQL API:** http://localhost:4000/graphql
- **Health check:** http://localhost:4000/health

---

## Example queries

### Create a user

```graphql
mutation {
  createUser(name: "Alice", email: "alice@example.com") {
    id
    name
    email
  }
}
```

### List projects

```graphql
query {
  projects {
    id
    name
    type
    owner {
      id
      name
      email
    }
  }
}
```

### Get a single project

```graphql
query {
  project(id: "your-project-id-here") {
    id
    name
    type
    githubRepoOwner
    githubRepoName
    owner {
      name
      email
    }
  }
}
```

### Create a project

```graphql
mutation {
  createProject(name: "my-project", type: "storybook") {
    id
    name
    type
  }
}
```

### Connect a repository

```graphql
mutation {
  connectRepository(
    projectId: "your-project-id-here"
    repoOwner: "acme-corp"
    repoName: "frontend"
  ) {
    id
    name
    githubRepoOwner
    githubRepoName
  }
}
```

---

## Project structure

```
lib/
  projectator/
    accounts/
      user.ex              # User schema
    projects/
      project.ex           # Project schema
    fake_deps/
      github_api.ex        # Simulated GitHub API (external, do not modify)
      segment_api.ex       # Simulated Segment analytics (external, do not modify)
      sendgrid_api.ex      # Simulated SendGrid email (external, do not modify)
    accounts.ex            # Accounts context
    projects.ex            # Projects context
    repo.ex                # Ecto repo
    application.ex         # OTP application
  projectator_web/
    schema.ex              # Absinthe GraphQL schema
    resolvers.ex           # GraphQL resolvers
    context.ex             # Absinthe context plug
    router.ex              # Phoenix router
    endpoint.ex            # Phoenix endpoint
priv/
  repo/
    migrations/            # Ecto migrations
    seeds.exs              # Seed data
```

---

## Running tests

```bash
mix test
```

---

## Environment variables

See `.env.example` for available environment variables. In development, defaults from `config/dev.exs` are used and no `.env` file is needed.
