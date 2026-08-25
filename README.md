# ecommerce_rest_api_crud

A Flutter application developed for the **Module 10 Assignment** that demonstrates complete CRUD operations using a REST API.

The application allows users to view, create, update, and delete products while handling loading states, API errors, form validation, and automatic data refresh after CRUD operations.

## Features

* View all products
* Add new products
* Update existing products
* Delete products with confirmation
* Form validation
* Loading and API error handling
* Pull-to-refresh
* Automatic refresh after CRUD operations

## API

**Base URL**

```text
https://crud-api-ostad-live.onrender.com/api/v1
```

| Operation      | Method | Endpoint              |
| -------------- | ------ | --------------------- |
| Read Products  | GET    | `/ReadProduct`        |
| Create Product | POST   | `/CreateProduct`      |
| Update Product | POST   | `/UpdateProduct/{id}` |
| Delete Product | GET    | `/DeleteProduct/{id}` |

> The HTTP methods above follow the provided API collection.

## Technologies Used

* Flutter
* Dart
* REST API
* HTTP Package

## Screenshots

### Product List

<p align="center">
  <img src="assets/screenshots/01_product_list.png" width="300"/>
</p>

### Add Product

<p align="center">
  <img src="assets/screenshots/02_add_product.png" width="300"/>
</p>

### Product Added Successfully

<p align="center">
  <img src="assets/screenshots/03_product_added.png" width="300"/>
</p>

### Edit Product

<p align="center">
  <img src="assets/screenshots/04_edit_product.png" width="300"/>
</p>

### Product Updated Successfully

<p align="center">
  <img src="assets/screenshots/05_product_updated.png" width="300"/>
</p>

### Delete Confirmation

<p align="center">
  <img src="assets/screenshots/06_delete_confirmation.png" width="300"/>
</p>

### Product Deleted Successfully

<p align="center">
  <img src="assets/screenshots/07_product_deleted.png" width="300"/>
</p>


## Project Structure

```text
lib/
├── main.dart
├── models/
│   └── product_model.dart
├── services/
│   └── api_service.dart
└── screens/
    ├── product_list_screen.dart
    └── product_form_screen.dart

assets/
└── screenshots/
```

## Run the Project

```bash
flutter pub get
flutter run
```

## Developer

**Imtiaz Uddin**
Flutter Developer
