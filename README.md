# ✅ Daily Task App

**Daily Task App** is a Flutter-based mobile application designed to help users organize and manage their daily activities. It features onboarding for first-time users, category-based task management (Very Important, Important, Others), and a clean UI built with GetX state management. Tasks can be added, updated, marked as done, or deleted, with a modern card-based layout.

---

## 📱 Features

### Task Management
- 📝 **Add Tasks**: Create tasks with title, description, category, and start time.  
- ✏️ **Edit Tasks**: Update task details easily.  
- 🗑️ **Delete Tasks**: Remove tasks with confirmation dialogs.  
- ✅ **Mark as Done/Undone**: Toggle completion status with a single tap.  

### Categories
- 🔴 **Very Important**: Highlight critical tasks.  
- 🟠 **Important**: Manage medium-priority tasks.  
- 🟢 **Others**: Keep track of general tasks.  
- 📂 **Category Filter**: Switch between categories to view relevant tasks.  

### UI & UX
- 🕒 **Recent Section**: Shows the 3 most recent tasks in each category.  
- 📋 **All Tasks Section**: Displays the rest of the tasks.  
- 🚫 **Empty State**: Friendly message when no tasks exist in a category.  
- ➕ **Floating Action Button**: Quick access to add new tasks.  
- 🎨 **Modern Theme**: Deep purple background with accent colors for categories.  

### General
- 👋 **Onboarding Screen**: Shown only once for new users.  
- 💾 **Persistent Storage**: Uses SQLite (via DBHelper) and SharedPreferences.  
- 📅 **Date Formatting**: User-friendly display of task start times.  
- 📱 **Responsive UI**: Works smoothly on Android and iOS.  

---

## 🔧 Tech Stack
- **Flutter**: Cross-platform mobile framework  
- **Dart**: Programming language for Flutter  
- **GetX**: State management and navigation  
- **SQLite (sqflite)**: Local database for tasks  
- **SharedPreferences**: Store onboarding state  
- **Intl**: Date formatting  

---

## 🧑‍💻 Usage

1. **Onboarding**: First-time users see an onboarding screen.  
2. **Add Task**: Tap the floating action button to create a new task.  
3. **Filter by Category**: Switch between Very Important, Important, and Others.  
4. **Mark as Done**: Tap the check icon to mark tasks completed.  
5. **Edit/Delete**: Use the popup menu on each task card.  
6. **View Recent Tasks**: Top 3 tasks per category are highlighted.  

---

## 📁 Project Structure
```
lib/
├── screens/
│   ├── onboarding_screen.dart     # First-time user onboarding
│   ├── home_screen.dart           # Main task dashboard
│   └── add_task_screen.dart       # Add/Edit task form
├── controllers/
│   └── task_controller.dart       # Task state management
├── db_helper.dart                 # SQLite database helper
└── main.dart                      # Entry point
```

🤝 Contributing
Contributions are welcome!

Fork the repository

Create a new branch (git checkout -b feature-name)

Commit changes (git commit -m 'Add new feature')

Push your branch (git push origin feature-name)

Open a Pull Request

📄 License
This project is licensed under the MIT License. See the LICENSE file for details.

## 📚 Helpful Resources

- [Flutter Documentation](https://flutter.dev/docs)  
- [GetX Package](https://pub.dev/packages/get)  
- [Sqflite Package](https://pub.dev/packages/sqflite)  
- [SharedPreferences Package](https://pub.dev/packages/shared_preferences)  
- [Intl Package](https://pub.dev/packages/intl)  

📬 Contact
Feel free to reach out for questions, feedback, or collaboration:

Email: unwanaudofa49@gmail.com

GitHub: Finest321

💼 Open to job opportunities and collaborations — let’s connect!

