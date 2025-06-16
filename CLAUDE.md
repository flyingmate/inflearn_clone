# Inflearn Clone - Rails Application

## Overview
This is a Rails 8.0.2 application that mimics Inflearn's online course platform. It includes user authentication, course management, enrollment system, payment processing, and a comprehensive admin interface.

## Tech Stack
- Ruby on Rails 8.0.2
- SQLite3 database
- Tailwind CSS for styling
- Turbo Rails & Stimulus
- BCrypt for authentication
- Will Paginate for pagination
- Solid Cache, Queue, and Cable

## Key Features
- User registration and authentication
- Course browsing and enrollment
- Shopping cart functionality
- Payment processing
- Lesson viewing for enrolled students
- Review and rating system
- Comprehensive admin management interface

## Models and Relationships
- **User**: Has many courses (as instructor), enrollments, reviews, cart_items, payments
- **Course**: Belongs to instructor (User), has many lessons, enrollments, reviews, cart_items
- **Lesson**: Belongs to course, has title, content, video_url, duration, order_position
- **Enrollment**: Join table between User and Course
- **Review**: Belongs to user and course, has rating (1-5) and content
- **CartItem**: Belongs to user and course
- **Payment**: Belongs to user, has amount and approved status

## Admin Interface
Complete admin management system at `/admin` with authentication:
- User management (view, edit, delete)
- Course management (CRUD operations)
- Lesson management (CRUD operations)
- Review management (view, edit, delete)
- Payment management (view, delete)

Admin access requires `current_user&.admin?` to be true.

## Important Notes
- Delete operations use `button_to` with `method: :delete` (not `link_to`)
- Review model uses `content` field (not `comment`)
- Payment model uses `amount` field (not `total_amount`) and `approved` status (not `completed`)
- Safe nil checking implemented for deleted course associations in reviews
- N+1 query prevention using `includes` in admin controllers

## Development Commands
- `rails server` - Start development server
- `rails db:migrate` - Run database migrations
- `rails db:seed` - Seed database with sample data
- `rails test` - Run test suite
- `rubocop` - Code style checking

## Admin Access
Ensure users have `admin` attribute set to `true` to access admin interface at `/admin`.