import 'package:flutter/material.dart';
class Wallet {
  String name;
  String currency;
  double balance;

  Wallet({required this.name, required this.currency, required this.balance});
}

class Category {
  String name;
  double limit;

  Category({required this.name, required this.limit});
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyFin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // фон + затемнение
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/background.png', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.3)),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'MyFin',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginScreen()),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.white),
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text('Войти',
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => RegisterScreen()),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.white),
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text('Зарегистрироваться',
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
//экран входа

class LoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController loginController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/background.png', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.3)),
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white,
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Text(
                      "ВХОД",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  buildTextField("Почта", emailController),
                  SizedBox(height: 12),
                  buildTextField("Логин", loginController),
                  SizedBox(height: 12),
                  buildTextField("Пароль", passwordController, isPassword: true),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => HomeScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding:
                      EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child:
                    Text("Войти", style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                  SizedBox(height: 20),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterScreen()),
                      );
                    },
                    child: Text("Нет аккаунта? Зарегистрироваться",
                        style: TextStyle(color: Colors.white70)),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
class RegisterScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController loginController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/background.png', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.3)),
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white,
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Text(
                      "РЕГИСТРАЦИЯ",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  buildTextField("Почта", emailController),
                  SizedBox(height: 12),
                  buildTextField("Логин", loginController),
                  SizedBox(height: 12),
                  buildTextField("Пароль", passwordController, isPassword: true),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () { //zaglushka
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding:
                      EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Text("Зарегистрироваться",
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                  SizedBox(height: 20),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text("Уже есть аккаунт? Войти",
                        style: TextStyle(color: Colors.white70)),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

//поля ввода
Widget buildTextField(String hint, TextEditingController controller,
    {bool isPassword = false}) {
  return TextField(
    controller: controller,
    obscureText: isPassword,
    style: TextStyle(color: Colors.black),
    decoration: InputDecoration(
      filled: true,
      fillColor: Colors.orange[100],
      hintText: hint,
      hintStyle: TextStyle(color: Colors.brown),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
  );
}
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Wallet> wallets = [
    Wallet(name: 'Основной', currency: '₽', balance: 198576),
    Wallet(name: 'Кошелек ', currency: '\$', balance: 25452.00),
  ];

  List<Category> categories = [
    Category(name: 'Питание', limit: 5000),
    Category(name: 'Транспорт', limit: 3000),
    Category(name: 'Развлечения', limit: 2000),
  ];

  //общий баланс счет по формуле
  double get totalBalance {
    double sum = 0;
    for (var w in wallets) sum += w.balance;
    return sum;
  }
  Future<void> _openCreateWallet() async {
    final Wallet? newWallet = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CreateWalletScreen()),
    );
    if (newWallet != null) {
      setState(() {
        wallets.add(newWallet);
      });
    }
  }
  Future<void> _openEditCategory(int index) async {
    final Category? edited = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditCategoryScreen(category: categories[index]),
      ),
    );
    if (edited != null) {
      setState(() {
        categories[index] = edited;
      });
    }
  }
  void _deleteCategory(int index) {
    setState(() {
      categories.removeAt(index);
    });
  }
  Future<void> _addCategoryDialog() async {
    final nameController = TextEditingController();
    final limitController = TextEditingController();

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Добавить категорию'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: InputDecoration(hintText: 'Название')),
            SizedBox(height: 8),
            TextField(controller: limitController, decoration: InputDecoration(hintText: 'Ограничение (число)'), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Отмена')),
          ElevatedButton(
            onPressed: () {
              final name = nameController.text.trim();
              final limit = double.tryParse(limitController.text.replaceAll(',', '.')) ?? 0;
              if (name.isNotEmpty) {
                setState(() {
                  categories.add(Category(name: name, limit: limit));
                });
                Navigator.pop(ctx);
              }
            },
            child: Text('Добавить'),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    // основные стили (чтобы не дублировать)
    const headerTextStyle = TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold);
    const blockTitleStyle = TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold);

    return Scaffold(
      appBar: AppBar(
        title: Text('MyFin'),
        backgroundColor: Colors.orange,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) =>Placeholder())); //нужна бд истории то нет
            },
            child: Text('История', style: TextStyle(color: Colors.white)),
          ),
          SizedBox(width: 8),
          TextButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => WelcomeScreen()), (route) => false);
            },
            child: Text('Выйти', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/background.png', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.3)),
          SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.orange.withOpacity(0.9), borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Баланс', style: headerTextStyle),
                      SizedBox(height: 10),
                      Text('${totalBalance.toStringAsFixed(2)} ₽', style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      //заглушки
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [Text('\$ 25452.00', style: TextStyle(color: Colors.white70)), Text('Income', style: TextStyle(color: Colors.white70))],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [Text('\$ 25452.21', style: TextStyle(color: Colors.white70)), Text('Expand', style: TextStyle(color: Colors.white70))],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [Text('\$ 2500', style: TextStyle(color: Colors.white70)), Text('Investment', style: TextStyle(color: Colors.white70))],
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.deepOrange.withOpacity(0.85), borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Кошельки и счета', style: blockTitleStyle),
                      SizedBox(height: 12),
                      SizedBox(
                        height: 90,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: wallets.length + 1,
                          separatorBuilder: (_, __) => SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            if (index == wallets.length) {
                              return GestureDetector(
                                onTap: _openCreateWallet,
                                child: Container(
                                  width: 80,
                                  decoration: BoxDecoration(color: Colors.orange[200], borderRadius: BorderRadius.circular(10)),
                                  child: Center(child: Icon(Icons.add)),
                                ),
                              );
                            }
                            final w = wallets[index];
                            return GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(12))),
                                  builder: (ctx) {
                                    final balController = TextEditingController(text: w.balance.toString());
                                    final nameController = TextEditingController(text: w.name);
                                    return Padding(
                                      padding: EdgeInsets.all(16),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text('Редактировать кошелёк', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                          SizedBox(height: 8),
                                          TextField(controller: nameController, decoration: InputDecoration(hintText: 'Название')),
                                          SizedBox(height: 8),
                                          TextField(controller: balController, decoration: InputDecoration(hintText: 'Баланс'), keyboardType: TextInputType.number),
                                          SizedBox(height: 12),
                                          Row(
                                            children: [
                                              ElevatedButton(
                                                onPressed: () {
                                                  setState(() {
                                                    w.name = nameController.text.trim();
                                                    w.balance = double.tryParse(balController.text.replaceAll(',', '.')) ?? w.balance;
                                                  });
                                                  Navigator.pop(ctx);
                                                },
                                                child: Text('Сохранить'),
                                              ),
                                              SizedBox(width: 8),
                                              TextButton(
                                                onPressed: () {
                                                  setState(() {
                                                    wallets.removeAt(index);
                                                  });
                                                  Navigator.pop(ctx);
                                                },
                                                child: Text('Удалить', style: TextStyle(color: Colors.red)),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Container(
                                width: 140,
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(w.name, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                    Spacer(),
                                    Text('${w.balance.toStringAsFixed(2)} ${w.currency}', style: TextStyle(color: Colors.white)),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.orange[200]!.withOpacity(0.95), borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Бюджет', style: blockTitleStyle.copyWith(color: Colors.brown)),
                      SizedBox(height: 8),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: categories.length,
                        separatorBuilder: (_, __) => SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final c = categories[index];
                          return Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('${index + 1}. ${c.name}', style: TextStyle(fontWeight: FontWeight.bold)),
                                      SizedBox(height: 6),
                                      Text('ограничение: ${c.limit.toStringAsFixed(0)}', style: TextStyle(color: Colors.black54)),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(Icons.edit),
                                  onPressed: () {
                                    _openEditCategory(index);
                                  },
                                ),
                                IconButton(
                                  icon: Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    _deleteCategory(index);
                                  },
                                )
                              ],
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 10),
                      TextButton(
                        onPressed: _addCategoryDialog,
                        child: Text('Добавить категорию', style: TextStyle(color: Colors.brown)),
                      )
                    ],
                  ),
                ),

                SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class CreateWalletScreen extends StatefulWidget {
  @override
  _CreateWalletScreenState createState() => _CreateWalletScreenState();
}

class _CreateWalletScreenState extends State<CreateWalletScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController balanceController = TextEditingController(text: '0');
  String selectedCurrency = '₽';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Создание кошелька'),
        backgroundColor: Colors.orange,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/background.png', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.3)),
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.orange[100],
                    hintText: 'Введите название',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: balanceController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.orange[100],
                          hintText: 'Начальный баланс',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    // выбор валюты
                    DropdownButton<String>(
                      value: selectedCurrency,
                      dropdownColor: Colors.orange[100],
                      items: ['₽', '\$', '¥'].map((s) {
                        return DropdownMenuItem(child: Text(s), value: s);
                      }).toList(),
                      onChanged: (v) {
                        setState(() {
                          selectedCurrency = v ?? '₽';
                        });
                      },
                    ),
                  ],
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    final name = nameController.text.trim();
                    final bal = double.tryParse(balanceController.text.replaceAll(',', '.')) ?? 0;
                    if (name.isEmpty) {
                      // простая валидация
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Введите название кошелька')));
                      return;
                    }
                    final wallet = Wallet(name: name, currency: selectedCurrency, balance: bal);
                    Navigator.pop(context, wallet);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  child: Text('Добавить кошелёк'),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
//редактор
class EditCategoryScreen extends StatefulWidget {
  final Category category;

  EditCategoryScreen({required this.category});

  @override
  _EditCategoryScreenState createState() => _EditCategoryScreenState();
}

class _EditCategoryScreenState extends State<EditCategoryScreen> {
  late TextEditingController nameController;
  late TextEditingController limitController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.category.name);
    limitController = TextEditingController(text: widget.category.limit.toStringAsFixed(0));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Редактор категории'),
        backgroundColor: Colors.orange,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/background.png', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.3)),
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(controller: nameController, decoration: InputDecoration(filled: true, fillColor: Colors.orange[100], hintText: 'Введите название', border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(8)))),
                SizedBox(height: 12),
                TextField(controller: limitController, keyboardType: TextInputType.number, decoration: InputDecoration(filled: true, fillColor: Colors.orange[100], hintText: 'Введите ограничение', border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(8)))),
                SizedBox(height: 20),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        final name = nameController.text.trim();
                        final limit = double.tryParse(limitController.text.replaceAll(',', '.')) ?? 0;
                        if (name.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Название не может быть пустым')));
                          return;
                        }
                        final edited = Category(name: name, limit: limit);
                        Navigator.pop(context, edited);
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                      child: Text('Сохранить'),
                    ),
                    SizedBox(width: 12),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context); //закр но не удалить
                      },
                      child: Text('Отмена'),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
