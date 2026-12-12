# YourBlogs - Modernized ASP.NET Web Forms Application

This is a modernized version of the YourBlogs application, featuring a responsive Bootstrap 5 UI, secure password hashing, and rich text editing.

## Prerequisites

- **OS**: Windows
- **IDE**: Visual Studio 2022 (or older)
- **Workload**: ASP.NET and Web Development (installed via Visual Studio Installer)
- **Framework**: .NET Framework 4.8 (as configured in `Web.config`)

## How to Run

### Option 1: Using Visual Studio (Recommended)

1.  **Open the Solution**:
    - Double-click on `yourblogs.sln` to open it in Visual Studio.
2.  **Build**:
    - Go to **Build** > **Build Solution** (or press `Ctrl+Shift+B`) to ensure everything is correct.
3.  **Run**:
    - Press **F5** (Start Debugging) or **Ctrl+F5** (Start Without Debugging).
    - Visual Studio will launch IIS Express and open the application in your default browser.

### Option 2: Using IIS Express Command Line

If you don't want to open the full Visual Studio IDE:

1.  Open a command prompt.
2.  Navigate to standard IIS Express folder:
    ```cmd
    cd "C:\Program Files\IIS Express"
    ```
3.  Run the site pointing to the project folder:
    ```cmd
    iisexpress /path:"C:\yourblogs" /port:8080
    ```
4.  Open your browser and verify: `http://localhost:8080/Default.aspx`

## Login & Database

- **Database**: The project uses a local SQL Server file (`App_Data/Database.mdf`). No extra SQL setup is usually required if you have SQL Server Express LocalDB installed (standard with VS).
- **First Run**:
    - Since password hashing was implemented, old passwords in the database might not work.
    - Click **Register** to create a new account.
    - Or use **Forgot Password** to reset an existing account's password securely (in dev/demo mode, it will display the temp password on screen).
