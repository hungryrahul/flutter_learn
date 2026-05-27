import 'dart:async';

void main() async {
  print('Running Dart basics mini tasks...');

  verifyVariablesAndDataTypes();
  verifyFunctionsAndParameters();
  verifyControlFlow();
  verifyCollections();
  verifyClassesAndObjects();
  verifyConstructors();
  verifyNullSafety();
  await verifyAsyncBasics();

  print('\nAll mini tasks verified successfully.');
}

void report(String label, bool passed) {
  final status = passed ? 'PASS' : 'FAIL';
  print('[$status] $label');
  assert(passed, 'Verification failed: $label');
}

void verifyVariablesAndDataTypes() {
  var userName = 'Rahul';
  const appVersion = '1.0.0';
  final profileSummary = 'User: $userName | Version: $appVersion';

  report('variables: user name value', userName == 'Rahul');
  report('variables: app version constant', appVersion == '1.0.0');
  report(
    'variables: formatted profile summary',
    profileSummary == 'User: Rahul | Version: 1.0.0',
  );
}

String greetUser(String name) => 'Hello, $name!';

double calculateTotalPrice(double price, int quantity) => price * quantity;

String buildLabel({required String title, String category = 'general'}) {
  return '$title [$category]';
}

void verifyFunctionsAndParameters() {
  report('functions: greetUser', greetUser('Rahul') == 'Hello, Rahul!');
  report(
    'functions: calculateTotalPrice',
    calculateTotalPrice(99.5, 2) == 199.0,
  );
  report(
    'functions: buildLabel with named params',
    buildLabel(title: 'Profile', category: 'user') == 'Profile [user]',
  );
}

String getAgeCategory(int age) {
  if (age >= 18) {
    return 'adult';
  }
  return 'minor';
}

String mapScoreToGrade(int score) {
  switch (score) {
    case >= 90:
      return 'A';
    case >= 75:
      return 'B';
    case >= 60:
      return 'C';
    default:
      return 'D';
  }
}

List<String> listProductNames(List<String> products) {
  final names = <String>[];
  for (final product in products) {
    names.add(product);
  }
  return names;
}

void verifyControlFlow() {
  report('control flow: adult check', getAgeCategory(21) == 'adult');
  report('control flow: minor check', getAgeCategory(12) == 'minor');
  report('control flow: score mapping', mapScoreToGrade(88) == 'B');
  report(
    'control flow: loop through product list',
    listProductNames(['Phone', 'Tablet']).join(', ') == 'Phone, Tablet',
  );
}

List<String> buildTodoList() {
  final todos = <String>['Read Dart', 'Build Flutter UI'];
  todos.add('Practice async');
  return todos;
}

Set<String> uniqueCategories(List<String> categories) {
  return categories.toSet();
}

Map<String, Object> buildUserData() {
  return <String, Object>{'id': 1, 'name': 'Rahul', 'isActive': true};
}

List<Map<String, Object>> filterActiveUsers(List<Map<String, Object>> users) {
  return users.where((user) => user['isActive'] == true).toList();
}

void verifyCollections() {
  final todos = buildTodoList();
  final categories = uniqueCategories(['ai', 'flutter', 'ai']);
  final userData = buildUserData();
  final activeUsers = filterActiveUsers([
    {'name': 'Rahul', 'isActive': true},
    {'name': 'Sam', 'isActive': false},
    {'name': 'Asha', 'isActive': true},
  ]);

  report('collections: todo list length', todos.length == 3);
  report('collections: unique set count', categories.length == 2);
  report('collections: map stores user name', userData['name'] == 'Rahul');
  report('collections: filter active users', activeUsers.length == 2);
}

class User {
  User({required this.id, required this.name, this.profileImageUrl});

  final int id;
  final String name;
  final String? profileImageUrl;

  String get displayName => 'User($id): $name';

  User.guest() : id = 0, name = 'Guest', profileImageUrl = null;
}

class Product {
  Product({required this.name, required this.price});

  final String name;
  final double price;

  Product.empty() : name = 'Unknown', price = 0;

  double totalPrice(int quantity) => price * quantity;
}

void verifyClassesAndObjects() {
  final user = User(id: 1, name: 'Rahul');
  final product = Product(name: 'Course', price: 49.0);
  final users = [user, User(id: 2, name: 'Asha')];

  report('classes: user display name', user.displayName == 'User(1): Rahul');
  report('classes: product total price', product.totalPrice(2) == 98.0);
  report('classes: multiple instances', users.length == 2);
}

void verifyConstructors() {
  final user = User(id: 10, name: 'Priya');
  final guest = User.guest();
  final emptyProduct = Product.empty();

  report('constructors: required fields user', user.name == 'Priya');
  report('constructors: guest constructor', guest.name == 'Guest');
  report('constructors: empty product constructor', emptyProduct.price == 0);
}

class Profile {
  Profile({this.imageUrl});

  final String? imageUrl;
}

class SessionUser {
  SessionUser({this.name, this.profile});

  final String? name;
  final Profile? profile;
}

String getSafeUserName(String? name) => name ?? 'Anonymous';

String getSafeImageUrl(SessionUser? user) {
  return user?.profile?.imageUrl ?? 'no-image';
}

void verifyNullSafety() {
  final userWithImage = SessionUser(
    name: null,
    profile: Profile(imageUrl: 'avatar.png'),
  );
  final userWithoutImage = SessionUser(name: 'Rahul');

  report(
    'null safety: fallback user name',
    getSafeUserName(null) == 'Anonymous',
  );
  report(
    'null safety: nested nullable read success',
    getSafeImageUrl(userWithImage) == 'avatar.png',
  );
  report(
    'null safety: nested nullable fallback',
    getSafeImageUrl(userWithoutImage) == 'no-image',
  );
}

Future<Map<String, Object>> loadUserData() async {
  await Future<void>.delayed(const Duration(milliseconds: 20));
  return <String, Object>{'id': 1, 'name': 'Rahul'};
}

Future<List<String>> fetchMockProducts() async {
  await Future<void>.delayed(const Duration(milliseconds: 20));
  return ['Phone', 'Tablet', 'Watch'];
}

Future<String> simulateApiFailure() async {
  await Future<void>.delayed(const Duration(milliseconds: 20));
  throw Exception('API request failed');
}

Future<void> verifyAsyncBasics() async {
  final userData = await loadUserData();
  final products = await fetchMockProducts();
  var errorHandled = false;

  try {
    await simulateApiFailure();
  } catch (_) {
    errorHandled = true;
  }

  report('async: load user data', userData['name'] == 'Rahul');
  report('async: fetch mock products', products.length == 3);
  report('async: handle fake API failure', errorHandled);
}
