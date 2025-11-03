import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class FirestoreService {
  final CollectionReference _products =
      FirebaseFirestore.instance.collection('products');

  // Add a product
  Future<void> addProduct(Product product) async {
    await _products.add(product.toMap());
  }

  // Get all products (real-time updates)
  Stream<List<Product>> getProducts() {
    return _products.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Product.fromDocument(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  // Delete a product
  Future<void> deleteProduct(String id) async {
    await _products.doc(id).delete();
  }
}
