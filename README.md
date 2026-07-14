# **Skyline Weather App**

A modern, responsive, and visually stunning **Java Web Application** that fetches real-time weather details for any city
around the globe. Designed with a sleek Glassmorphism (frosted glass) user interface, the app dynamically displays live
temperature, weather conditions, humidity, and wind speeds using the OpenWeatherMap API.

## **Features**

**Real-time Analytics:** Fetches live atmospheric data directly from the OpenWeatherMap API.

**Modern Glassmorphic UI:** Features a gorgeous, animated sky-gradient background with a frosted glass dashboard.

**Fully Responsive:** Adapts seamlessly across mobile phones, tablets, and desktop monitors.

**Zero Client-Side JS Frameworks:** Built purely using classic Java backend architectures, Servlets, and JSP Expression
Language (EL).

**Automated Dependencies:** Powered by Maven—no manual .jar tracking or downloads required.

## **Tech Stack**

**Backend:** Java (JDK 22), Jakarta Servlet API 6.0

**Frontend:** JSP (JavaServer Pages), HTML5, CSS3, FontAwesome Icons, Google Fonts

**JSON Parsing:** Google Gson 2.11.0

**Build Tool:** Maven

**Application Server:** Apache Tomcat 11.0

## 📂 Project Directory Structure

### Make sure your project folders match this layout inside IntelliJ IDEA:

```text
WeatherApp
├── src
│   └── main
│       ├── java
│       │   └── MyPackage
│       │       └── MyServlet.java      # Processes API requests & parses JSON
│       ├── resources
│       └── webapp
│           ├── WEB-INF
│           ├── index.jsp              # Main application dashboard
│           └── style.css              # Custom layout responsive styling
├── pom.xml                            # Maven project configurations
└── README.md
```

# **Setup Instructions**

### **1. Prerequisites**

Before starting, ensure you have the following installed on your machine:

**IntelliJ IDEA** (Ultimate Edition recommended, or Community Edition with the Smart Tomcat plugin).

**Java JDK 17 or higher** (JDK 22 was used for development).

**Apache Tomcat 10+ or 11+.**

### **2. Import & Dependency Load**

1. Open the project folder inside IntelliJ IDEA.

2. Open the pom.xml file located at the root directory.

3. Make sure the following dependencies are included inside your ```<dependencies>``` tag:

XML
```
<!-- Jakarta Servlet API -->
<dependency>
    <groupId>jakarta.servlet</groupId>
    <artifactId>jakarta.servlet-api</artifactId>
    <version>6.0.0</version>
    <scope>provided</scope>
</dependency>
<!-- Google Gson -->
<dependency>
    <groupId>com.google.code.gson</groupId>
    <artifactId>gson</artifactId>
    <version>2.11.0</version>
</dependency>
```
4. **Important:** Click the floating Maven Sync Icon in the top-right corner of the editor window to trigger the automated
library download.

# **Server Configuration & Execution**

**Follow these steps to link your local Apache Tomcat server and launch the app:**

### **Step 1: Open Run Configurations**

In the top menu bar of IntelliJ, click the dropdown next to the green play triangle button and select Edit Configurations...

### **Step 2: Add Tomcat Server**

Click the + (Add New Configuration) button in the top-left corner.

Scroll down and select Tomcat **Server ➔ Local.**

### **Step 3: Link Tomcat Installation Path**

Next to the Application Server field, click Configure...

Click the folder icon, navigate to your local directory where Apache Tomcat is extracted/installed, and click OK.

### **Step 4: Configure Auto-Redeployment**

To make sure frontend tweaks display instantly without manual restarts, update these settings in the Server tab window:

Set On 'Update' action to Redeploy.

Set On frame deactivation to Update classes and resources.

### **Step 5: Mark Project for Deployment**

Click the Deployment tab at the top center of the configuration screen.

Click the small + icon ➔ select Artifact...

Choose WeatherApp:war exploded from the popup menu.

Click Apply, then click OK.

### **Step 6: Hit Play!**

Click the green Play (Run) button at the top-right corner of IntelliJ (or press Shift + F10).

IntelliJ will automatically launch your browser to http://localhost:8080/WeatherApp_war_exploded/.

## **How to Use**

Once the application loads, you will see a clean, centered weather search bar.

Type any global city name (e.g., Ranchi, London, New York) into the field.

Click the Search button.

The backend servlet will securely process the request, pull data from the OpenWeatherMap API, parse it using Gson, and
seamlessly update the UI to show the local temperature badges and analytics grids.

## **Screenshots**

![img_1.png](img_1.png)
![img_2.png](img_2.png)
![img_3.png](img_3.png)

## Author

Developed by: Niraj

Project Type: Dynamic Java Servlet & JSP Dashboard (2026)