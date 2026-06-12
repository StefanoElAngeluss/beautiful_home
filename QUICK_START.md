# 🚀 Quick Start Guide

## Installation & Setup (3 minutes)

### 1. Install dependencies
```bash
bundle install
```

### 2. Setup database
```bash
rails db:migrate
rails db:seed
```

### 3. Start the server
```bash
bin/rails server
```

Visit: **http://localhost:3000**

---

## 🔐 Test Accounts (After db:seed)

### Admin Account
- **Email**: admin@example.com
- **Username**: @admin
- **Password**: password123

### Regular User
- **Email**: user@example.com  
- **Username**: @john_doe
- **Password**: password123

---

## ✅ What's Included

- **Devise Authentication** - Full user auth with username support
- **Articles System** - Users can create/edit their own articles, admins manage all
- **Admin Dashboard** - Stats, user management, article management
- **Notifications** - Database + Email (letter_opener in dev)
- **Modern Design** - Responsive navbar, Tailwind CSS styling
- **Access Control** - Admin-only routes protected

---

## 🎯 Quick Routes

| Route | Purpose |
|-------|---------|
| / | Home page |
| /users/sign_up | Register |
| /users/sign_in | Login |
| /articles | View all articles |
| /articles/new | Create article |
| /admin/dashboard | Admin dashboard |
| /admin/users | Manage users |
| /admin/articles | Manage articles |

---

## 📧 Emails in Development

Emails are automatically opened in your browser via **letter_opener**:
- New user registration → Email to all admins
- New article created → Email to all admins

---

## 🐛 Common Issues

**"Rails command not found"**
```bash
bundle exec rails server
```

**Database errors**
```bash
rails db:reset
rails db:seed
```

**Want to make someone admin?**
```bash
rails c
User.find_by(email: "user@example.com").update(admin: true)
```

---

## 📚 Documentation

For detailed documentation, see:
- `IMPLEMENTATION_GUIDE.md` - Complete feature overview
- Models: `app/models/*.rb`
- Controllers: `app/controllers/**/*.rb`
- Views: `app/views/**/*.erb`

---

**Ready to go? Start the server and enjoy! 🎉**
