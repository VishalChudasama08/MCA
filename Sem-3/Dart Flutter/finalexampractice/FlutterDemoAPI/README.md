# FlutterDemoAPI

A beginner-friendly Spring Boot 3 REST API backend built for practising Flutter application development and practical exam preparation. It provides simple authentication endpoints (Register, Login, Logout) with BCrypt password hashing and full Product CRUD endpoints backed by MySQL.

---

## 1. Technology Stack

- **Java**: 21
- **Spring Boot**: 3.4.5
- **Build Tool**: Maven
- **Web & JSON**: Spring Web (`spring-boot-starter-web`), Jackson
- **Validation**: Jakarta Bean Validation (`spring-boot-starter-validation`)
- **Persistence**: Spring Data JPA + Hibernate
- **Database**: MySQL 8 (`flutter_demo_db`)
- **Password Hashing**: `BCryptPasswordEncoder` (`spring-security-crypto`, without Spring Security filters/sessions/JWT)

Architecture: `Controller → Service → Repository → MySQL`

---

## 2. Prerequisites

1. **JDK 21** installed (`java -version`)
2. **Apache Maven 3.9+** installed (`mvn -version`)
3. **MySQL Server 8.x** running locally on port `3306`
4. An empty MySQL database named `flutter_demo_db`

---

## 3. MySQL Database Setup

Create the database manually in MySQL (the application never creates or drops databases):

```sql
CREATE DATABASE IF NOT EXISTS flutter_demo_db;
```

Tables (`users` and `products`) are automatically created/updated by Hibernate (`spring.jpa.hibernate.ddl-auto=update`) when the application starts. On first startup, `DataSeeder` inserts **25 realistic demo products** across 6 categories (`Electronics`, `Fashion`, `Home Appliances`, `Accessories`, `Sports`, `Furniture`) only if the `products` table is empty.

---

## 4. Application Configuration

File: `src/main/resources/application.properties`

```properties
spring.application.name=FlutterDemoAPI
server.port=8080

spring.datasource.url=jdbc:mysql://localhost:3306/flutter_demo_db
spring.datasource.username=root
spring.datasource.password=vishal08
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
```

- **Default Port**: `8080`
- **Base API URL**: `http://localhost:8080/api`

---

## 5. How to Run the Project

Open a terminal inside the `FlutterDemoAPI` directory:

### Option A: Run directly with Maven
```powershell
mvn spring-boot:run
```

### Option B: Build JAR and run
```powershell
mvn clean package
java -jar target/flutter-demo-api-1.0.0.jar
```

Verify the server is running by opening `http://localhost:8080/api/products` in your browser or API client.

---

## 6. Package Structure

```text
com.example.flutterdemoapi
├── FlutterDemoApiApplication.java
├── config
│   ├── CorsConfig.java
│   └── DataSeeder.java
├── controller
│   ├── AuthController.java
│   └── ProductController.java
├── dto
│   ├── ApiResponse.java
│   ├── AuthResponse.java
│   ├── LoginRequest.java
│   ├── ProductRequest.java
│   ├── ProductResponse.java
│   └── RegisterRequest.java
├── entity
│   ├── Product.java
│   └── User.java
├── exception
│   ├── DuplicateResourceException.java
│   ├── GlobalExceptionHandler.java
│   ├── InvalidCredentialsException.java
│   └── ResourceNotFoundException.java
├── repository
│   ├── ProductRepository.java
│   └── UserRepository.java
├── service
│   ├── AuthService.java
│   └── ProductService.java
└── util
    └── DtoMapper.java
```

---

## 7. Standard JSON Response & HTTP Status Codes

All endpoints return a consistent JSON structure:

**Success**
```json
{
  "success": true,
  "message": "Operation successful",
  "data": {}
}
```

**Failure**
```json
{
  "success": false,
  "message": "Error message",
  "data": null
}
```

**HTTP Status Codes**
- `200 OK`: Successful `GET`, `PUT`, `DELETE`, login, logout
- `201 Created`: Successful registration or product creation
- `400 Bad Request`: Validation error or malformed JSON
- `401 Unauthorized`: Invalid login credentials
- `404 Not Found`: Product or endpoint not found
- `409 Conflict`: Duplicate email or username during registration
- `500 Internal Server Error`: Unexpected server error

---

## 8. API Endpoints Reference

### Authentication APIs

| Method | Endpoint | Description |
| ------ | -------- | ----------- |
| `POST` | `/api/register` | Register a new user (BCrypt password) |
| `POST` | `/api/login` | Verify username & password |
| `POST` | `/api/logout` | Demo logout endpoint |

### Product CRUD APIs

| Method | Endpoint | Description |
| ------ | -------- | ----------- |
| `GET` | `/api/products` | Fetch all products |
| `GET` | `/api/products/{id}` | Fetch single product by ID |
| `POST` | `/api/products` | Add a new product |
| `PUT` | `/api/products/{id}` | Update an existing product |
| `DELETE` | `/api/products/{id}` | Delete a product |

---

## 9. Postman / Bruno API Testing Guide (All 14 Scenarios)

Common headers for requests with a JSON body:
- `Content-Type: application/json`
- `Accept: application/json`

### 1. Register a New User
- **Method & URL**: `POST http://localhost:8080/api/register`
- **Headers**: `Content-Type: application/json`, `Accept: application/json`
- **Request JSON**:
```json
{
  "name": "Vishal Chudasama",
  "email": "vishal@example.com",
  "username": "vishal",
  "password": "123456"
}
```
- **Expected Response (`201 Created`)**:
```json
{
  "success": true,
  "message": "Registration successful",
  "data": {
    "id": 1,
    "name": "Vishal Chudasama",
    "email": "vishal@example.com",
    "username": "vishal"
  }
}
```

### 2. Register Using an Existing Email
- **Method & URL**: `POST http://localhost:8080/api/register`
- **Headers**: `Content-Type: application/json`, `Accept: application/json`
- **Request JSON**:
```json
{
  "name": "Another User",
  "email": "vishal@example.com",
  "username": "vishal_new",
  "password": "123456"
}
```
- **Expected Failure Response (`409 Conflict`)**:
```json
{
  "success": false,
  "message": "Email is already registered",
  "data": null
}
```

### 3. Register Using an Existing Username
- **Method & URL**: `POST http://localhost:8080/api/register`
- **Headers**: `Content-Type: application/json`, `Accept: application/json`
- **Request JSON**:
```json
{
  "name": "Another User",
  "email": "vishal_new@example.com",
  "username": "vishal",
  "password": "123456"
}
```
- **Expected Failure Response (`409 Conflict`)**:
```json
{
  "success": false,
  "message": "Username is already taken",
  "data": null
}
```

### 4. Login with Correct Credentials
- **Method & URL**: `POST http://localhost:8080/api/login`
- **Headers**: `Content-Type: application/json`, `Accept: application/json`
- **Request JSON**:
```json
{
  "username": "vishal",
  "password": "123456"
}
```
- **Expected Response (`200 OK`)**:
```json
{
  "success": true,
  "message": "Login successful",
  "data": {
    "id": 1,
    "name": "Vishal Chudasama",
    "email": "vishal@example.com",
    "username": "vishal"
  }
}
```

### 5. Login with Incorrect Credentials
- **Method & URL**: `POST http://localhost:8080/api/login`
- **Headers**: `Content-Type: application/json`, `Accept: application/json`
- **Request JSON**:
```json
{
  "username": "vishal",
  "password": "wrongpassword"
}
```
- **Expected Failure Response (`401 Unauthorized`)**:
```json
{
  "success": false,
  "message": "Invalid username or password",
  "data": null
}
```

### 6. Logout
- **Method & URL**: `POST http://localhost:8080/api/logout`
- **Headers**: `Accept: application/json`
- **Request JSON**: None
- **Expected Response (`200 OK`)**:
```json
{
  "success": true,
  "message": "Logout successful",
  "data": null
}
```

### 7. Fetch All Products
- **Method & URL**: `GET http://localhost:8080/api/products`
- **Headers**: `Accept: application/json`
- **Expected Response (`200 OK`)**:
```json
{
  "success": true,
  "message": "Products fetched successfully",
  "data": [
    {
      "id": 1,
      "name": "Studio Wireless Headphones",
      "description": "Over-ear Bluetooth 5.3 headphones with active noise cancellation and 35-hour battery life.",
      "price": 2499.0,
      "category": "Electronics",
      "imageUrl": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80",
      "stock": 28
    }
  ]
}
```

### 8. Fetch an Existing Product
- **Method & URL**: `GET http://localhost:8080/api/products/1`
- **Headers**: `Accept: application/json`
- **Expected Response (`200 OK`)**:
```json
{
  "success": true,
  "message": "Product fetched successfully",
  "data": {
    "id": 1,
    "name": "Studio Wireless Headphones",
    "description": "Over-ear Bluetooth 5.3 headphones with active noise cancellation and 35-hour battery life.",
    "price": 2499.0,
    "category": "Electronics",
    "imageUrl": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80",
    "stock": 28
  }
}
```

### 9. Fetch a Nonexistent Product
- **Method & URL**: `GET http://localhost:8080/api/products/999`
- **Headers**: `Accept: application/json`
- **Expected Failure Response (`404 Not Found`)**:
```json
{
  "success": false,
  "message": "Product not found with id: 999",
  "data": null
}
```

### 10. Add a New Product
- **Method & URL**: `POST http://localhost:8080/api/products`
- **Headers**: `Content-Type: application/json`, `Accept: application/json`
- **Request JSON**:
```json
{
  "name": "Wireless Headphones",
  "description": "Bluetooth wireless headphones",
  "price": 1999.00,
  "category": "Electronics",
  "imageUrl": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80",
  "stock": 25
}
```
- **Expected Response (`201 Created`)**:
```json
{
  "success": true,
  "message": "Product created successfully",
  "data": {
    "id": 26,
    "name": "Wireless Headphones",
    "description": "Bluetooth wireless headphones",
    "price": 1999.0,
    "category": "Electronics",
    "imageUrl": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80",
    "stock": 25
  }
}
```

### 11. Update an Existing Product
- **Method & URL**: `PUT http://localhost:8080/api/products/26`
- **Headers**: `Content-Type: application/json`, `Accept: application/json`
- **Request JSON**:
```json
{
  "name": "Updated Wireless Headphones",
  "description": "Updated description",
  "price": 2499.00,
  "category": "Electronics",
  "imageUrl": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80",
  "stock": 30
}
```
- **Expected Response (`200 OK`)**:
```json
{
  "success": true,
  "message": "Product updated successfully",
  "data": {
    "id": 26,
    "name": "Updated Wireless Headphones",
    "description": "Updated description",
    "price": 2499.0,
    "category": "Electronics",
    "imageUrl": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80",
    "stock": 30
  }
}
```

### 12. Update a Nonexistent Product
- **Method & URL**: `PUT http://localhost:8080/api/products/999`
- **Headers**: `Content-Type: application/json`, `Accept: application/json`
- **Request JSON**: Same valid product body as above.
- **Expected Failure Response (`404 Not Found`)**:
```json
{
  "success": false,
  "message": "Product not found with id: 999",
  "data": null
}
```

### 13. Delete an Existing Product
- **Method & URL**: `DELETE http://localhost:8080/api/products/26`
- **Headers**: `Accept: application/json`
- **Expected Response (`200 OK`)**:
```json
{
  "success": true,
  "message": "Product deleted successfully",
  "data": null
}
```

### 14. Delete a Nonexistent Product
- **Method & URL**: `DELETE http://localhost:8080/api/products/999`
- **Headers**: `Accept: application/json`
- **Expected Failure Response (`404 Not Found`)**:
```json
{
  "success": false,
  "message": "Product not found with id: 999",
  "data": null
}
```

---

## 10. CORS Configuration (Flutter Web)

`CorsConfig` enables cross-origin requests to `/api/**` for:
- Origins: `http://localhost:*` and `http://127.0.0.1:*`
- Methods: `GET`, `POST`, `PUT`, `PATCH`, `DELETE`, `OPTIONS`
- Headers: `Content-Type`, `Accept`

---

## 11. Flutter Integration Examples (`http` package)

Add `http` to `pubspec.yaml`:

```yaml
dependencies:
  http: ^1.2.0
```

Choose the right `baseUrl` depending on where your Flutter app runs:
- **Flutter Web / Windows Desktop**: `http://localhost:8080/api`
- **Android Emulator**: `http://10.0.2.2:8080/api`
- **Physical Android/iOS Device on same Wi-Fi**: `http://<YOUR_PC_IP>:8080/api`

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:8080/api';

  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String username,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: _headers,
      body: jsonEncode({
        'name': name,
        'email': email,
        'username': username,
        'password': password,
      }),
    );
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: _headers,
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> logout() async {
    final response = await http.post(
      Uri.parse('$baseUrl/logout'),
      headers: {'Accept': 'application/json'},
    );
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<dynamic>> fetchProducts() async {
    final response = await http.get(
      Uri.parse('$baseUrl/products'),
      headers: {'Accept': 'application/json'},
    );
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    if (response.statusCode == 200 && body['success'] == true) {
      return body['data'] as List<dynamic>;
    }
    throw Exception(body['message'] ?? 'Failed to load products');
  }

  Future<Map<String, dynamic>> addProduct(Map<String, dynamic> product) async {
    final response = await http.post(
      Uri.parse('$baseUrl/products'),
      headers: _headers,
      body: jsonEncode(product),
    );
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateProduct(
    int id,
    Map<String, dynamic> product,
  ) async {
    final response = await http.put(
      Uri.parse('$baseUrl/products/$id'),
      headers: _headers,
      body: jsonEncode(product),
    );
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> deleteProduct(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/products/$id'),
      headers: {'Accept': 'application/json'},
    );
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
```
