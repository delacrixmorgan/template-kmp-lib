# KMP Library Template

![Maven Central Version](https://img.shields.io/maven-central/v/com.dontsaybojio/xxx?color=%234c1)

A Kotlin Multiplatform library template with support for Android, iOS, Desktop (JVM), and WebAssembly.

## 🚀 Quick Start

### Setting Up Your New Library

1. **Clone or fork this template repository**
   ```bash
   git clone https://github.com/delacrixmorgan/template-kmp-lib.git my-new-library
   cd my-new-library
   ```

2. **Run the interactive setup script**
   ```bash
   ./setup.sh
   ```
   
   The script will guide you through configuring:
   - **Project Name** - Your library name (e.g., `myawesomelib`)
   - **Base Package** - Your base package name (defaults to `com.dontsaybojio`)
     - Press Enter to keep the default
     - Or customize with your own package (e.g., `com.yourcompany`)
   - **GitHub Username** - Your GitHub username
   - **Developer Name** - Your full name for Maven publishing
   - **Developer Email** - Your email address
   - **Copyright Year** - Project inception year (defaults to current year)
   - **Project URL** - Repository URL (auto-suggested based on username)
   
   After you provide the information, the script will:
   - ✓ Replace all placeholders throughout the project
   - ✓ Update package names (`com.dontsaybojio.xxx` → `yourpackage.projectname`)
   - ✓ Rename package directories to match your chosen package
   - ✓ Update Maven publishing configuration
   - ✓ Configure developer information
   - ✓ Update all configuration files
   - ✓ Optionally delete itself when complete

3. **Review and commit the changes**
   ```bash
   git diff  # Review what changed
   git add .
   git commit -m "Initial setup: Configure project"
   ```

4. **Build your library**
   ```bash
   ./gradlew clean build
   ```

## 📦 What's Included

- **Kotlin Multiplatform** library module (`lib/`)
- **Sample application** demonstrating library usage (`sample/`)
- **Android app** sample (`androidApp/`)
- **iOS app** sample (`iosApp/`)
- **Compose Multiplatform** UI support
- **Maven publishing** configuration ready for Maven Central
- **Multi-platform targets**: Android, iOS, JVM Desktop, WebAssembly

## 🔧 Manual Setup (Alternative)

If you prefer not to use the setup script, you can manually replace `xxx` with your library name throughout the project. This includes:

- File contents (Kotlin files, Gradle scripts, etc.)
- Package names (`com.dontsaybojio.xxx` → `com.dontsaybojio.yourlibname`)
- Directory names
- Configuration files

## 📝 License

See [LICENSE.md](LICENSE.md) for details.
