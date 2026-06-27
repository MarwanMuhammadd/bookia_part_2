// import 'dart:convert';

// class Data {
//   int? id;
//   String? name;
//   String? email;
//   dynamic address;
//   dynamic city;
//   dynamic phone;
//   bool? emailVerified;
//   String? image;

//   Data({
//     this.id,
//     this.name,
//     this.email,
//     this.address,
//     this.city,
//     this.phone,
//     this.emailVerified,
//     this.image,
//   });

//   factory Data.fromMap(Map<String, dynamic> data) => Data(
//     id: data['id'] as int?,
//     name: data['name'] as String?,
//     email: data['email'] as String?,
//     address: data['address'] as dynamic,
//     city: data['city'] as dynamic,
//     phone: data['phone'] as dynamic,
//     emailVerified: data['email_verified'] as bool?,
//     image: data['image'] as String?,
//   );

//   Map<String, dynamic> toMap() => {
//     'id': id,
//     'name': name,
//     'email': email,
//     'address': address,
//     'city': city,
//     'phone': phone,
//     'email_verified': emailVerified,
//     'image': image,
//   };

//   /// `dart:convert`
//   ///
//   /// Parses the string and returns the resulting Json object as [Data].
//   factory Data.fromJson(String data) {
//     return Data.fromMap(json.decode(data) as Map<String, dynamic>);
//   }

//   /// `dart:convert`
//   ///
//   /// Converts [Data] to a JSON string.
//   String toJson() => json.encode(toMap());
// }
