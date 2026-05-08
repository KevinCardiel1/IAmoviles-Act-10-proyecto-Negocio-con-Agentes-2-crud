import 'package:cloud_firestore/cloud_firestore.dart';

typedef FromFirestore<T> = T Function(
    DocumentSnapshot<Map<String, dynamic>> snapshot);
typedef ToFirestore<T> = Map<String, dynamic> Function(T model);

class FirestoreService<T> {
  final String collectionPath;
  final FromFirestore<T> fromFirestore;
  final ToFirestore<T> toFirestore;
  late final CollectionReference<T> _collectionRef;

  FirestoreService(this.collectionPath, this.fromFirestore, this.toFirestore) {
    _collectionRef =
        FirebaseFirestore.instance.collection(collectionPath).withConverter<T>(
              fromFirestore: (snapshot, _) => fromFirestore(snapshot),
              toFirestore: (model, _) => toFirestore(model),
            );
  }

  Stream<List<T>> getStream() {
    return _collectionRef.snapshots().map(
          (snapshot) => snapshot.docs.map((doc) => doc.data()).toList(),
        );
  }

  Future<void> add(T item) async {
    await _collectionRef.add(item);
  }

  Future<void> update(String id, T item) async {
    await _collectionRef.doc(id).set(item);
  }

  Future<void> delete(String id) async {
    await _collectionRef.doc(id).delete();
  }
}
