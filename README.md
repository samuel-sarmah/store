# Spree Store

A modern e-commerce platform built with **Ruby on Rails 8** and **Spree**, featuring a comprehensive admin panel, responsive storefront, and full e-commerce capabilities.

## Features

- **Complete E-Commerce Platform**: Product catalog management, shopping cart, checkout, and order management
- **Admin Dashboard**: Powerful admin interface for managing products, orders, customers, and configurations
- **Responsive Storefront**: Mobile-friendly shopping experience with Hotwire for dynamic interactions
- **User Authentication**: Secure user registration and login with Devise
- **Multi-Language Support**: Internationalization (i18n) support for multiple languages
- **Email Notifications**: Automated order and system email notifications
- **Payment Processing Ready**: Integrated architecture for payment processor integration
- **Modern UI**: Tailwind CSS-powered design for both admin and storefront
- **Docker Support**: Production-ready Docker configuration with Kamal deployment support

## Technology Stack

- **Language**: Ruby 3.4.2
- **Framework**: Rails 8.0.4
- **Database**: PostgreSQL
- **E-Commerce**: Spree 5.1+
- **Frontend Framework**: Hotwire (Turbo + Stimulus)
- **CSS**: Tailwind CSS
- **Asset Pipeline**: Propshaft
- **Authentication**: Devise
- **Web Server**: Puma
- **Job Queue**: Solid Queue
- **Cache Store**: Solid Cache
- **Caching Protocol**: Action Cable (Solid Cable)
- **Testing**: Capybara, Selenium WebDriver

## System Requirements

- **Ruby**: 3.4.2 (see `.ruby-version`)
- **Rails**: 8.0.4
- **PostgreSQL**: 12 or higher
- **Node.js**: 20+ (for JavaScript bundling)
- **Bundler**: Latest version

## Getting Started

### 1. Clone the Repository

```bash
git clone git@github.com:samuel-sarmah/store.git
cd spree-store
```

### 2. Install Dependencies

```bash
bin/setup
```

This script will:
- Install Ruby gems via Bundler
- Prepare the database (create, migrate, seed sample data)
- Clear old logs and temporary files
- Start the development server

Alternatively, for manual setup:

```bash
bundle install
bin/rails db:prepare
```

### 3. Start Development Server

```bash
bin/dev
```

This command starts all required services:
- Rails web server (port 3000)
- Tailwind CSS watchers for admin and storefront
- Solid Queue job processor (if configured)

The application will be available at:
- **Storefront**: [http://localhost:3000](http://localhost:3000)
- **Admin Panel**: [http://localhost:3000/admin](http://localhost:3000/admin)

## Database

### Database Setup

```bash
bin/rails db:create        # Create database
bin/rails db:migrate       # Run migrations
bin/rails db:seed          # Load sample data (from spree_sample gem)
```

### Database Reset

```bash
bin/rails db:reset         # Drop, create, and seed database
```

### Database Schema

The application uses Spree's comprehensive schema for:
- Products, variants, and options
- Users and authentication
- Orders, payments, and shipments
- Inventory and stock management
- Promotions and discounts

See `db/schema.rb` for complete schema details.

## Admin Access

After setup, you can access the admin panel at `/admin` with the default credentials created by the sample data.

Common admin URLs:
- Products: `/admin/products`
- Orders: `/admin/orders`
- Users: `/admin/users`
- Settings: `/admin/configuration`

## Testing

### Run All Tests

```bash
bin/rails test
```

### Run Specific Test Suite

```bash
bin/rails test:models      # Run model tests
bin/rails test:controllers # Run controller tests
bin/rails test:system      # Run system/feature tests (Capybara)
```

## Code Quality

### Static Analysis

```bash
bin/brakeman              # Security vulnerability scanning
bin/rubocop               # Ruby style guide enforcement
```

## Project Structure

```
app/
├── assets/               # Stylesheets, images, fonts
├── controllers/          # Request handlers (Spree routes)
├── helpers/              # View helper methods
├── javascript/           # Stimulus controllers and JavaScript
├── jobs/                 # Background job classes
├── mailers/              # Email notification classes
├── models/               # Data models and business logic
└── views/                # View templates (ERB)

config/
├── environments/         # Environment-specific settings
├── initializers/         # Application initialization
├── routes.rb             # Route definitions
├── database.yml          # Database configuration
├── cable.yml             # Action Cable configuration
├── cache.yml             # Caching configuration
└── queue.yml             # Job queue configuration

db/
├── migrate/              # Database migration files
├── schema.rb             # Current database schema
└── seeds.rb              # Sample data seeding

spec/                      # Test files (RSpec)
lib/                       # Library code and custom tasks
public/                    # Static files and error pages
storage/                   # Active Storage file uploads
```

## Customization

### Custom Admin Features

Admin customizations are added in `app/controllers/spree/admin/` using Spree's decorator pattern.

### Custom Models and Controllers

Use the decorator pattern to extend Spree models:

```ruby
# app/models/spree/product_decorator.rb
module Spree
  Product.class_eval do
    # Add custom methods
  end
end
```

### Styling

- **Admin CSS**: Configure in `app/assets/stylesheets/admin/`
- **Storefront CSS**: Configure in `app/assets/stylesheets/storefront/`
- Both use Tailwind CSS with configuration in `config/tailwind.config.js`

## Deployment

### Docker

Build and run with Docker:

```bash
docker build -t spree_store .
docker run -d -p 80:80 \
  -e RAILS_MASTER_KEY=$(cat config/master.key) \
  --name spree_store spree_store
```

### Kamal

Deploy to production using Kamal:

```bash
bin/kamal setup         # First-time setup
bin/kamal deploy        # Deploy updates
```

Configure deployment in `config/deploy.yml`.

## Environment Configuration

### Required Environment Variables

- `RAILS_MASTER_KEY`: Rails credentials encryption key (in `config/master.key`)
- `DATABASE_URL`: PostgreSQL connection string (default: local development database)

### Development Configuration

Configuration is managed through Rails credentials:

```bash
bin/rails credentials:edit  # Edit encrypted credentials
```

## Useful Rake Tasks

```bash
bin/rails spree:install              # Setup Spree
bin/rails spree:load_seed_data       # Load sample data
bin/rails tailwindcss:build          # Build CSS
bin/rails assets:precompile          # Precompile assets
bin/rails log:clear                  # Clear log files
```

## Background Jobs

Solid Queue handles background job processing. Configure job execution in `config/queue.yml`.

## Email Configuration

### Development

By default, emails are intercepted and displayed. Use `letter_opener` gem to preview emails at `/letter_opener`.

### Production

Configure SMTP settings in `config/credentials.yml.enc` or environment variables.

## Support and Documentation

- **Spree Guides**: [guides.spreecommerce.org](https://guides.spreecommerce.org)
- **Rails Guides**: [guides.rubyonrails.org](https://guides.rubyonrails.org)
- **GitHub**: Check Spree repository for issues and discussions

## License

This project uses Spree and is subject to its licensing terms.
