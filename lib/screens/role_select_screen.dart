ElevatedButton(
  onPressed: () {
    FirebaseFirestore.instance
      .collection('users')
      .doc(uid)
      .set({'role': 'admin'});
  },
  child: const Text("I'm an Admin"),
);

