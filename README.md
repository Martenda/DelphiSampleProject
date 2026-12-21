# Delphi Sample Project

![DelphiSampleProject](https://github.com/user-attachments/assets/44aab9dc-6446-4afc-996c-ed8d472cf855)

## 📖 About

This is a **simple Delphi example project** that demonstrates how to build a full CRUD application with:

 🔹 **Clients**  
 🔹 **Products**  
 🔹 **Orders (with Order Items)**  

The project connects to a **MySQL database**, and the scripts for database creation and sample data population are included in the repository.  

## ✨ Features

 🔹 Create, Read, Update and Delete (CRUD) for Clients, Products and Orders.  
 🔹 Orders support multiple order items.  
 🔹 Database persistence with **MySQL**.  
 🔹 **MVC + DAO** design pattern  
 🔹 Styled interface for a modern look.  

## 🛠️ Tech Stack

 🔹 [Delphi](https://www.embarcadero.com/products/delphi)  
 🔹 [MySQL](https://www.mysql.com/)  
 🔹 [FireDAC](https://www.embarcadero.com/products/rad-studio/firedac) for database connection  
 🔹 [Raize](https://raize.com/) for UI components and styling  

## 📂 Project Structure

```

/src
├── Views                # Delphi forms for UI
├── DAOs                 # Data Access Objects
├── Models               # Business models
├── Controls             # Application logic
├── SQLFiles             # Database creation & population scripts

````

## 🚀 Getting Started

1. Clone this repository:
   ```bash
   git clone https://github.com/Martenda/DelphiSampleProject.git
   ```

2. Open the project in Delphi.
3. Copy `MySQLConnection.example.ini` to `MySQLConnection.ini` (next to the executable) and set your MySQL credentials.
4. Run the SQL scripts from the `/SQLFiles` folder to create and populate the database.
5. Build & Run the application.

---

Made with ❤️ by Martenda using Delphi.

