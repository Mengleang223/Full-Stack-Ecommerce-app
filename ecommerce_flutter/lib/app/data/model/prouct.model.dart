class Product {
  List<GroupedProducts>? groupedProducts;
  List<FeaturedProducts>? featuredProducts;

  Product({this.groupedProducts, this.featuredProducts});

  Product.fromJson(Map<String, dynamic> json) {
    if (json['groupedProducts'] != null) {
      groupedProducts = <GroupedProducts>[];
      json['groupedProducts'].forEach((v) {
        groupedProducts!.add(new GroupedProducts.fromJson(v));
      });
    }
    if (json['featuredProducts'] != null) {
      featuredProducts = <FeaturedProducts>[];
      json['featuredProducts'].forEach((v) {
        featuredProducts!.add(new FeaturedProducts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.groupedProducts != null) {
      data['groupedProducts'] =
          this.groupedProducts!.map((v) => v.toJson()).toList();
    }
    if (this.featuredProducts != null) {
      data['featuredProducts'] =
          this.featuredProducts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GroupedProducts {
  int? categoryId;
  String? categoryName;
  Null? categoryDescription;
  List<Products>? products;

  GroupedProducts(
      {this.categoryId,
        this.categoryName,
        this.categoryDescription,
        this.products});

  GroupedProducts.fromJson(Map<String, dynamic> json) {
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    categoryDescription = json['category_description'];
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(new Products.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['category_description'] = this.categoryDescription;
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Products {
  int? id;
  String? name;
  String? price;
  String? image;
  String? stockStatus;
  int? isFeatured;
  int? categoryId;
  String? description;

  Products(
      {this.id,
        this.name,
        this.price,
        this.image,
        this.stockStatus,
        this.isFeatured,
        this.categoryId,
        this.description});

  Products.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'];
    image = json['image'];
    stockStatus = json['stock_status'];
    isFeatured = json['is_featured'];
    categoryId = json['category_id'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['image'] = this.image;
    data['stock_status'] = this.stockStatus;
    data['is_featured'] = this.isFeatured;
    data['category_id'] = this.categoryId;
    data['description'] = this.description;
    return data;
  }
}

class FeaturedProducts {
  int? id;
  String? name;
  String? price;
  String? image;
  String? description;

  FeaturedProducts(
      {this.id, this.name, this.price, this.image, this.description});

  FeaturedProducts.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'];
    image = json['image'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['image'] = this.image;
    data['description'] = this.description;
    return data;
  }
}