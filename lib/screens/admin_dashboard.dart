StreamBuilder(
  stream: FirebaseFirestore.instance
      .collection('payments')
      .where('orgId', isEqualTo: orgId)
      .snapshots(),
  builder: (context, snapshot) {
    if (!snapshot.hasData) return CircularProgressIndicator();
    return ListView(
      children: snapshot.data!.docs.map((doc) {
        return ListTile(
          title: Text("\$${doc['amount']}"),
          subtitle: Text(doc['memberName']),
        );
      }).toList(),
    );
  },
);

