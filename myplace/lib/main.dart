import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

/* ===================== APP ROOT ===================== */

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const MenuScreen(),
    );
  }
}

/* ===================== MENU SCREEN ===================== */

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tổng hợp bài tập'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildMenuItem(
            context,
            title: 'Bài 1: My Place',
            icon: Icons.view_quilt,
            screen: const MyPlace(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 2: Classroom',
            icon: Icons.list,
            screen: const MyWidget(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 3: Đổi màu',
            icon: Icons.color_lens,
            screen: const ChangeColorApp(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 4: Đếm số',
            icon: Icons.exposure,
            screen: const CounterApp(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 5: Guide Screen (Saved Places)',
            icon: Icons.place,
            screen: const GuideScreen(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 6: Form đăng nhập',
            icon: Icons.login,
            screen: const LoginForm(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 7: Đăng ký',
            icon: Icons.app_registration,
            screen: const RegistrationScreen(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 8: Gửi phản hồi',
            icon: Icons.feedback,
            screen: const PhanHoiForm(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 9: Tính BMI',
            icon: Icons.fitness_center,
            screen: const BmiCalculatorScreen(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 10: Thương mại điện tử',
            icon: Icons.shopping_bag,
            screen: const ProductListScreen(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 11: News API',
            icon: Icons.article,
            screen: const NewsScreen(),
          ),
          buildMenuItem(
            context,
            title: 'Bài 12: Đăng nhập',
            icon: Icons.account_circle,
            screen: const LoginPage(), // Bắt đầu từ màn hình đăng nhập
          ),
        ],
      ),
    );
  }

  Widget buildMenuItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Widget screen,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
        },
      ),
    );
  }
}
/* ===================== BÀI 1 ===================== */

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 1: My Place'), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeaderImage(),
            TitleSection(),
            Divider(indent: 20, endIndent: 20),
            ActionSection(),
            Divider(indent: 20, endIndent: 20),
            DescriptionSection(),
          ],
        ),
      ),
    );
  }
}

/* ---------- Bài 1 widgets ---------- */

class HeaderImage extends StatelessWidget {
  const HeaderImage({super.key});

  @override
  Widget build(BuildContext context) {
    const src = "https://images.unsplash.com/photo-1528041119984-da3a9f8d04d1";

    return Padding(
      padding: const EdgeInsets.all(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
          src,
          height: 220,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Disneyland", style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              const Text("Disney, China", style: TextStyle(color: Colors.teal)),
            ],
          ),
          Row(
            children: const [
              Icon(Icons.star, color: Colors.orange),
              SizedBox(width: 4),
              Text("41"),
            ],
          ),
        ],
      ),
    );
  }
}

class ActionSection extends StatelessWidget {
  const ActionSection({super.key});

  Widget buildButton(IconData icon, String label) {
    return Column(
      children: [Icon(icon, size: 28), const SizedBox(height: 6), Text(label)],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildButton(Icons.call, 'CALL'),
          buildButton(Icons.near_me, 'ROUTE'),
          buildButton(Icons.share, 'SHARE'),
        ],
      ),
    );
  }
}

class DescriptionSection extends StatelessWidget {
  const DescriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    const data =
        "Disneyland là công viên giải trí đầu tiên thuộc Công ty Walt Disney "
        "được khai trương vào năm 1955.";

    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        data,
        style: TextStyle(fontSize: 15, height: 1.5),
        textAlign: TextAlign.justify,
      ),
    );
  }
}
/* ===================== BÀI 2 ===================== */

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  final List<Map<String, dynamic>> courses = const [
    {
      "title": "XML và ứng dụng - Nhóm 1",
      "code": "2025-2026.1.TIN4583.001",
      "students": 58,
      "image": "assets/images/bg1.png",
      "color": null,
    },
    {
      "title": "Lập trình ứng dụng cho các thiêt bị di động",
      "code": "2025-2026.1.TIN4403.006",
      "students": 55,
      "image": "assets/images/bg1.png",
      "color": null,
    },
    {
      "title": "Lập trình ứng dụng cho các thiêt bị di động",
      "code": "2025-2026.1.TIN4403.005",
      "students": 52,
      "image": "assets/images/bg1.png",
      "color": null,
    },
    {
      "title": "Lập trình ứng dụng cho các thiêt bị di động",
      "code": "2025-2026.1.TIN4403.004",
      "students": 50,
      "image": null,
      "color": Colors.blue,
    },
    {
      "title": "Lập trình ứng dụng cho các thiêt bị di động",
      "code": "2025-2026.1.TIN4403.003",
      "students": 52,
      "image": "assets/images/bg1.png",
      "color": null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bài 2: Danh sách môn học")),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          return CourseCard(course: courses[index]);
        },
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Map<String, dynamic> course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: course["color"] ?? Colors.grey.shade800,
        image: course["image"] != null
            ? DecorationImage(
                image: AssetImage(course["image"]),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.4),
                  BlendMode.darken,
                ),
              )
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    course["title"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.more_vert, color: Colors.white),
              ],
            ),
            const Spacer(),
            Text(course["code"], style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 4),
            Text(
              "${course["students"]} học viên",
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
/* ===================== BÀI 3 ===================== */

class ChangeColorApp extends StatefulWidget {
  const ChangeColorApp({super.key});

  @override
  State<ChangeColorApp> createState() => _ChangeColorApp();
}

class _ChangeColorApp extends State<ChangeColorApp> {
  late Color currentColor = Colors.purple;

  List<Color> colors = [
    Colors.purple,
    Colors.orange,
    Colors.green,
    Colors.blue,
  ];

  @override
  void initState() {
    super.initState();
    currentColor = Colors.purple;
  }

  void changeColor() {
    var random = Random();
    setState(() {
      currentColor = colors[random.nextInt(colors.length)];
    });
  }

  void resetColor() {
    setState(() {
      currentColor = Colors.purple;
    });
  }

  String getColorName(Color color) {
    if (color == Colors.purple) return "Tím";
    if (color == Colors.orange) return "Cam";
    if (color == Colors.green) return "Xanh lá";
    if (color == Colors.blue) return "Xanh dương";
    return "Không xác định";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: myAppBar(), body: myBody());
  }

  myBody() {
    return Container(
      decoration: BoxDecoration(color: currentColor),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Màu sắc hiện tại"),
          Text(
            getColorName(currentColor),
            style: TextStyle(
              color: currentColor == Colors.purple ? Colors.purple : Colors.red,
              fontSize: 30,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: changeColor,
                label: const Text("Đổi màu"),
                icon: const Icon(Icons.color_lens),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: resetColor,
                label: const Text("Reset"),
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
        ],
      ),
    );
  }

  myAppBar() {
    return AppBar(
      title: const Text("Ứng dụng đổi màu"),
      backgroundColor: Colors.teal,
      foregroundColor: Colors.white,
      centerTitle: true,
    );
  }
}
/* ===================== BÀI 4 ===================== */

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0;

  void _incrementCounter() => setState(() => _counter++);
  void _decrementCounter() => setState(() => _counter--);
  void _resetCounter() => setState(() => _counter = 0);

  Color _getTextColor() {
    if (_counter > 0) return Colors.green;
    if (_counter < 0) return Colors.red;
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ứng dụng đếm số')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Giá trị hiện tại:', style: TextStyle(fontSize: 24)),
            Text(
              '$_counter',
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: _getTextColor(),
              ),
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _decrementCounter,
                  icon: const Icon(Icons.remove),
                  label: const Text('Giảm'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 15),
                ElevatedButton.icon(
                  onPressed: _resetCounter,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 15),
                ElevatedButton.icon(
                  onPressed: _incrementCounter,
                  icon: const Icon(Icons.add),
                  label: const Text('Tăng'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
// ===================== BÀI 5: GUIDE SCREEN (Saved Places) - Giống ảnh chính xác =====================
// ===================== BÀI 5: GUIDE SCREEN (Saved Places) =====================

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon thông báo góc trên bên phải
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Icon(Icons.notifications_none_rounded, size: 28),
                ],
              ),
              const SizedBox(height: 20),
              // Lời chào
              const Text(
                'Welcome,',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Charlie',
                style: TextStyle(fontSize: 24, color: Colors.black54),
              ),
              const SizedBox(height: 20),
              // Ô tìm kiếm
              TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search',
                  filled: true,
                  fillColor: Colors.grey[100],
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Saved Places',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              // Lưới 4 ảnh Saved Places (dùng ảnh mạng để chạy ngay)
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.0, // Vuông đẹp
                  children: [
                    _buildPlaceCard(
                      'https://images.unsplash.com/photo-1501594907352-04cda38ebc29?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
                    ),
                    _buildPlaceCard(
                      'https://images.unsplash.com/photo-1519985176271-43f2f3e7e9c9?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
                    ),
                    _buildPlaceCard(
                      'https://images.unsplash.com/photo-1494526585095-c41746248156?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
                    ),
                    _buildPlaceCard(
                      'https://images.unsplash.com/photo-1519046905209-875d7e356675?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget con hiển thị ảnh với bo góc và xử lý lỗi/loading
  static Widget _buildPlaceCard(String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: Colors.grey[200],
            child: const Center(child: CircularProgressIndicator()),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[300],
            child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
          );
        },
      ),
    );
  }
}
/* ===================== BÀI 6 ===================== */

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;

  void _login() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Đăng nhập thành công')));
    }
  }

  OutlineInputBorder _outlineBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color, width: 1.4),
    );
  }

  @override
  Widget build(BuildContext context) {
    final blue = Colors.blue;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Form Đăng nhập',
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.blue),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _usernameController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person),
                  labelText: 'Tên người dùng',
                  border: _outlineBorder(Colors.grey.shade300),
                  enabledBorder: _outlineBorder(Colors.grey.shade300),
                  focusedBorder: _outlineBorder(blue),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tên người dùng';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: _obscure,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock),
                  labelText: 'Mật khẩu',
                  border: _outlineBorder(Colors.grey.shade300),
                  enabledBorder: _outlineBorder(Colors.grey.shade300),
                  focusedBorder: _outlineBorder(blue),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscure ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập mật khẩu';
                  } else if (value.length < 6) {
                    return 'Mật khẩu phải ít nhất 6 ký tự';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.login),
                  label: const Text('Đăng nhập'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: _login,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
/* ===================== BÀI 7 ===================== */

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài tập Form và State'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Padding(
              padding: EdgeInsets.all(24.0),
              child: RegistrationForm(),
            ),
          ),
        ),
      ),
    );
  }
}

/* ---------- FORM ĐĂNG KÝ (GIỮ NGUYÊN) ---------- */

class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('🎉 Đăng ký tài khoản thành công!'),
          backgroundColor: Colors.green.shade600,
          duration: const Duration(seconds: 3),
        ),
      );

      _nameController.clear();
      _emailController.clear();
      _passwordController.clear();
      _confirmPasswordController.clear();
      _formKey.currentState!.reset();

      setState(() {
        _isPasswordVisible = false;
        _isConfirmPasswordVisible = false;
      });
    }
  }

  Widget _buildValidatedTextField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    required IconData icon,
    required FormFieldValidator<String> validator,
    bool isPassword = false,
    bool isVisible = false,
    Function? toggleVisibility,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword && !isVisible,
      validator: validator,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        labelText: labelText,
        hintText: hintText,
        border: const OutlineInputBorder(),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(isVisible ? Icons.visibility_off : Icons.visibility),
                onPressed: () {
                  if (toggleVisibility != null) toggleVisibility();
                },
              )
            : null,
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          const Text(
            'Form Đăng ký tài khoản',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          const SizedBox(height: 30),
          _buildValidatedTextField(
            controller: _nameController,
            labelText: 'Họ tên',
            hintText: 'Nhập họ tên',
            icon: Icons.person,
            validator: (value) =>
                value == null || value.isEmpty ? 'Không được để trống' : null,
          ),
          const SizedBox(height: 20),
          _buildValidatedTextField(
            controller: _emailController,
            labelText: 'Email',
            hintText: 'Nhập email',
            icon: Icons.email,
            validator: (value) => value == null || !value.contains('@')
                ? 'Email không hợp lệ'
                : null,
          ),
          const SizedBox(height: 20),
          _buildValidatedTextField(
            controller: _passwordController,
            labelText: 'Mật khẩu',
            hintText: 'Nhập mật khẩu',
            icon: Icons.lock,
            isPassword: true,
            isVisible: _isPasswordVisible,
            toggleVisibility: () =>
                setState(() => _isPasswordVisible = !_isPasswordVisible),
            validator: (value) =>
                value == null || value.length < 6 ? 'Ít nhất 6 ký tự' : null,
          ),
          const SizedBox(height: 20),
          _buildValidatedTextField(
            controller: _confirmPasswordController,
            labelText: 'Xác nhận mật khẩu',
            hintText: 'Nhập lại mật khẩu',
            icon: Icons.lock_outline,
            isPassword: true,
            isVisible: _isConfirmPasswordVisible,
            toggleVisibility: () => setState(
              () => _isConfirmPasswordVisible = !_isConfirmPasswordVisible,
            ),
            validator: (value) =>
                value != _passwordController.text ? 'Không khớp' : null,
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: _submitForm,
            icon: const Icon(Icons.person_add),
            label: const Text('Đăng ký'),
          ),
        ],
      ),
    );
  }
}
/* ===================== BÀI 8 ===================== */

class PhanHoiForm extends StatefulWidget {
  const PhanHoiForm({super.key});

  @override
  State<PhanHoiForm> createState() => _PhanHoiFormState();
}

class _PhanHoiFormState extends State<PhanHoiForm> {
  final _formKey = GlobalKey<FormState>();

  String? hoTen;
  int? danhGia;
  String? noiDung;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gửi phản hồi thành công!'),
          backgroundColor: Colors.green,
        ),
      );

      _formKey.currentState!.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Gửi phản hồi",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Họ tên
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Họ tên",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Vui lòng nhập họ tên";
                  }
                  return null;
                },
                onSaved: (value) => hoTen = value,
              ),

              const SizedBox(height: 16),

              // Đánh giá 1–5 sao
              DropdownButtonFormField<int>(
                decoration: const InputDecoration(
                  labelText: "Đánh giá (1 – 5 sao)",
                  border: OutlineInputBorder(),
                ),
                items: List.generate(
                  5,
                  (index) => DropdownMenuItem(
                    value: index + 1,
                    child: Text("${index + 1} sao"),
                  ),
                ),
                onChanged: (value) => danhGia = value,
                validator: (value) {
                  if (value == null) {
                    return "Vui lòng chọn số sao";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Nội dung góp ý
              TextFormField(
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Nội dung góp ý",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Vui lòng nhập nội dung góp ý";
                  }
                  return null;
                },
                onSaved: (value) => noiDung = value,
              ),

              const SizedBox(height: 24),

              // Nút gửi
              Center(
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    "Gửi phản hồi",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
/* ===================== BÀI 9 ===================== */

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});

  @override
  _BmiCalculatorScreenState createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  String _bmiResult = '';
  String _bmiCategory = '';

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _categorizeBMI(double bmi) {
    String category;
    if (bmi < 18.5) {
      category = 'Thiếu cân';
    } else if (bmi <= 24.9) {
      category = 'Bình thường';
    } else if (bmi <= 29.9) {
      category = 'Thừa cân';
    } else {
      category = 'Béo phì';
    }

    setState(() {
      _bmiResult = 'Chỉ số BMI: ${bmi.toStringAsFixed(2)}';
      _bmiCategory = 'Phân loại: $category';
    });
  }

  void _calculateBMI() {
    final double? weight = double.tryParse(_weightController.text);
    final double? heightCm = double.tryParse(_heightController.text);

    if (weight == null || heightCm == null || heightCm <= 0) {
      setState(() {
        _bmiResult = 'Vui lòng nhập số liệu hợp lệ.';
        _bmiCategory = '';
      });
      return;
    }

    final double heightM = heightCm / 100;
    final double bmi = weight / (heightM * heightM);

    _categorizeBMI(bmi);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tính chỉ số BMI'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Chiều cao (cm)',
                hintText: 'Ví dụ: 170',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.height),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Cân nặng (kg)',
                hintText: 'Ví dụ: 65',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.monitor_weight),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _calculateBMI,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'TÍNH BMI',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.teal.shade200),
              ),
              child: Column(
                children: [
                  Text(
                    _bmiResult.isEmpty ? 'Chưa có kết quả' : _bmiResult,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: _bmiResult.isEmpty
                          ? Colors.grey
                          : Colors.blueGrey.shade800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _bmiCategory,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ===================== MODEL PRODUCT ===================== */

class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image;
  final double rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      image: json['image'],
      rating: (json['rating']['rate'] as num).toDouble(),
    );
  }
}

/* ===================== BÀI 10 SCREEN ===================== */

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  late Future<List<Product>> futureProducts;

  @override
  void initState() {
    super.initState();
    futureProducts = fetchProducts();
  }

  Future<List<Product>> fetchProducts() async {
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((product) => Product.fromJson(product)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = MediaQuery.of(context).size.width > 600 ? 4 : 2;

    return Scaffold(
      appBar: AppBar(title: const Text('Danh sách sản phẩm')),
      body: FutureBuilder<List<Product>>(
        future: futureProducts,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: 0.7,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final product = snapshot.data![index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(product: product),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Image.network(
                            product.image,
                            fit: BoxFit.contain,
                            width: double.infinity,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            product.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            '\$${product.price}',
                            style: const TextStyle(color: Colors.green),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Lỗi: ${snapshot.error}'));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chi tiết sản phẩm')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                product.image,
                height: 250,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              product.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              '\$${product.price}',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange),
                const SizedBox(width: 4),
                Text(product.rating.toString()),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Mô tả sản phẩm',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(product.description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Đã thêm vào giỏ hàng')),
                  );
                },
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Thêm vào giỏ hàng'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NewsArticle {
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final DateTime publishedAt;
  final String sourceName;

  NewsArticle({
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.sourceName,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json['title'] ?? 'Không có tiêu đề',
      description: json['description'] ?? 'Không có mô tả',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'] ?? '',
      publishedAt:
          DateTime.tryParse(json['publishedAt'] ?? '') ?? DateTime.now(),
      sourceName: json['source']['name'] ?? 'Nguồn không rõ',
    );
  }
}

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late Future<List<NewsArticle>> futureNews;

  // ⚠️ QUAN TRỌNG: Thay YOUR_API_KEY_HERE bằng key thật của bạn
  final String apiKey =
      '35616f9e7ad545c7ad4117b8401d8199'; // <-- ĐỔI THÀNH KEY CỦA BẠN
  final String country = 'us'; // Tin tức Việt Nam

  @override
  void initState() {
    super.initState();
    futureNews = fetchNews();
  }

  Future<List<NewsArticle>> fetchNews() async {
    if (apiKey == 'YOUR_API_KEY_HERE') {
      // Nếu chưa thay key, trả về dữ liệu giả để test giao diện
      return [
        NewsArticle(
          title: "Chưa cấu hình API Key",
          description:
              "Vui lòng đăng ký tại newsapi.org và thay API Key trong code.",
          url: "https://newsapi.org/register",
          urlToImage: "",
          publishedAt: DateTime.now(),
          sourceName: "Hướng dẫn",
        ),
      ];
    }

    final url = Uri.parse(
      'https://newsapi.org/v2/top-headlines?country=$country&apiKey=$apiKey',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if (data['status'] == 'ok') {
        final List articles = data['articles'];
        return articles
            .map((json) => NewsArticle.fromJson(json))
            .where(
              (article) =>
                  article.urlToImage.isNotEmpty && article.url.isNotEmpty,
            )
            .toList();
      } else {
        throw Exception(data['message'] ?? 'Lỗi từ server');
      }
    } else {
      throw Exception('Không thể tải tin tức (mã lỗi: ${response.statusCode})');
    }
  }

  Future<void> _refreshNews() async {
    setState(() {
      futureNews = fetchNews();
    });
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Không thể mở liên kết')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tin Tức Hàng Ngày'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshNews,
        child: FutureBuilder<List<NewsArticle>>(
          future: futureNews,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              final articles = snapshot.data!;
              if (articles.isEmpty) {
                return const Center(child: Text('Không có tin tức nào'));
              }
              return ListView.builder(
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  final article = articles[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => _launchURL(article.url),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (article.urlToImage.isNotEmpty)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  article.urlToImage,
                                  width: 110,
                                  height: 110,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 110,
                                    height: 110,
                                    color: Colors.grey[300],
                                    child: const Icon(
                                      Icons.broken_image,
                                      size: 40,
                                    ),
                                  ),
                                ),
                              )
                            else
                              Container(
                                width: 110,
                                height: 110,
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.image_not_supported,
                                  size: 40,
                                ),
                              ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    article.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    article.description,
                                    style: TextStyle(color: Colors.grey[700]),
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        article.sourceName,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.blueGrey,
                                        ),
                                      ),
                                      Text(
                                        DateFormat(
                                          'dd/MM HH:mm',
                                        ).format(article.publishedAt),
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 60,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text('Lỗi: ${snapshot.error}'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _refreshNews,
                      child: const Text('Thử lại'),
                    ),
                  ],
                ),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
// ===================== BÀI 12: ĐĂNG NHẬP & PROFILE =====================

// Dữ liệu người dùng mô phỏng sau khi đăng nhập thành công
const Map<String, dynamic> mockUserData = {
  "id": 1,
  "firstName": "Emily",
  "lastName": "Johnson",
  "maidenName": "Smith",
  "age": 29,
  "gender": "female",
  "email": "emily.johnson@x.dummyjson.com",
  "phone": "+81 965-431-3024",
  "username": "emilys",
  "password": "emilyspass",
  "birthDate": "1996-5-30",
  "image": "https://dummyjson.com/icon/emilys/128", // Đã sửa dấu nháy thừa
  "bloodGroup": "O-",
  "height": 193.24,
  "weight": 63.16,
  "eyeColor": "Green",
  "hair": {"color": "Brown", "type": "Curly"},
  "ip": "42.48.100.32",
  "address": {
    "address": "626 Main Street",
    "city": "Phoenix",
    "state": "Mississippi",
    "stateCode": "MS",
    "postalCode": "29112",
    "coordinates": {"lat": -77.16213, "lng": -92.084824},
    "country": "United States",
  },
  "macAddress": "47:fa:41:18:ec:eb",
  "university": "University of Wisconsin--Madison",
  "bank": {
    "cardExpire": "05/28",
    "cardNumber": "3693233511855044",
    "cardType": "Diners Club International",
    "currency": "GBP",
    "iban": "GB74MH2UZLR9TRPHYNU8F8",
  },
  "company": {
    "department": "Engineering",
    "name": "Dooley, Kozey and Cronin",
    "title": "Sales Manager",
    "address": {
      "address": "263 Tenth Street",
      "city": "San Francisco",
      "state": "Wisconsin",
      "stateCode": "WI",
      "postalCode": "37657",
      "coordinates": {"lat": 71.814525, "lng": -161.150263},
      "country": "United States",
    },
  },
  "ein": "977-175",
  "ssn": "900-590-289",
  "userAgent":
      "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.93 Safari/537.36",
  "crypto": {
    "coin": "Bitcoin",
    "wallet": "0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a",
    "network": "Ethereum (ERC20)",
  },
  "role": "admin",
  "accessToken": "mock_jwt_access_token_1234567890",
};

/// ----------------------------------------------------------------------------
/// Màn hình Đăng nhập (LoginPage)
/// ----------------------------------------------------------------------------
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  void _handleLogin() {
    String username = _usernameController.text.trim();
    String password = _passwordController.text;

    if (username == mockUserData['username'] &&
        password == mockUserData['password']) {
      print('HTTP Status Code: 200');
      print('Access Token: ${mockUserData['accessToken']}');

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => ProfilePage(userData: mockUserData),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tên người dùng hoặc mật khẩu không đúng.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7FC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Form Đăng nhập',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 249, 225, 104),
                ),
              ),
              const SizedBox(height: 30),
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: 'Tên người dùng',
                  prefixIcon: const Icon(Icons.person_outline),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _passwordController,
                obscureText: !_isPasswordVisible,
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _handleLogin,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text(
                    'Đăng nhập',
                    style: TextStyle(fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 233, 250, 137),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ----------------------------------------------------------------------------
/// Màn hình Profile (ProfilePage)
/// ----------------------------------------------------------------------------
class ProfilePage extends StatelessWidget {
  final Map<String, dynamic> userData;

  const ProfilePage({super.key, required this.userData});

  void _handleLogout(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hồ sơ Người dùng'),
        backgroundColor: const Color.fromARGB(255, 246, 246, 104),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _handleLogout(context),
            tooltip: 'Đăng xuất',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(userData['image'] as String),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${userData['firstName']} ${userData['lastName']}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${userData['email']}',
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            const Divider(),
            _buildUserInfoTile(
              icon: Icons.person_outline,
              title: 'Tên đăng nhập',
              subtitle: userData['username'],
            ),
            _buildUserInfoTile(
              icon: Icons.work_outline,
              title: 'Chức danh',
              subtitle: userData['company']['title'],
            ),
            _buildUserInfoTile(
              icon: Icons.phone_android,
              title: 'Điện thoại',
              subtitle: userData['phone'],
            ),
            _buildUserInfoTile(
              icon: Icons.cake_outlined,
              title: 'Ngày sinh',
              subtitle: userData['birthDate'],
            ),
            _buildUserInfoTile(
              icon: Icons.location_on_outlined,
              title: 'Địa chỉ',
              subtitle:
                  '${userData['address']['address']}, ${userData['address']['city']}',
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: () => _handleLogout(context),
                icon: const Icon(Icons.logout),
                label: const Text('Đăng xuất'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 236, 252, 118),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF1E88E5)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
    );
  }
}
