import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '相亲打分',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const GenderSelectionPage(),
    );
  }
}

enum Gender { male, female }

class UserData {
  Gender gender = Gender.male;

  int age = 25;
  double height = 175;
  double weight = 65;
  bool hasFitness = false;
  bool hasAbs = false;
  bool hasSportsAward = false;
  bool exercise3Times = false;
  int appearance = 5;
  int education = 5;
  bool isStudent = false;
  int salary = 5000;
  bool closeToHome = false;
  bool easyWork = false;
  bool goodProspect = false;
  bool isCivilServant = false;
  int relationshipCount = 2;
  bool hasDivorce = false;
  bool hasChild = false;
  int personality = 5;
  int lifestyle = 5;
  double familyAssets = 100;
  bool familyHarmonious = true;
  bool onlyChild = true;

  double get bmi => weight / ((height / 100) * (height / 100));
}

class ScoreCalculator {
  static double calculateAgeScore(int age) {
    if (age <= 22) return 10.0;
    if (age >= 40) return 1.0;
    return 10 - (age - 22) * 0.5;
  }

  static double calculateHeightScore(double height, Gender gender) {
    if (gender == Gender.male) {
      if (height <= 163) return 0.0;
      if (height >= 183) return 10.0;
      return (height - 163) * 0.5;
    } else {
      if (height <= 150) return 0.0;
      if (height >= 170) return 10.0;
      return (height - 150) * 0.5;
    }
  }

  static double calculateBodyScore(
    double bmi,
    bool hasFitness,
    bool hasAbs,
    bool hasSportsAward,
    bool exercise3Times,
  ) {
    double bmiScore;
    if (bmi < 16)
      bmiScore = 2.0;
    else if (bmi < 18.5)
      bmiScore = 4.0;
    else if (bmi < 20)
      bmiScore = 6.0;
    else if (bmi < 22)
      bmiScore = 7.0;
    else if (bmi < 24)
      bmiScore = 6.0;
    else if (bmi < 28)
      bmiScore = 4.0;
    else
      bmiScore = 2.0;

    double bonus = 0;
    if (hasFitness) bonus += 0.5;
    if (hasAbs) bonus += 0.5;
    if (hasSportsAward) bonus += 0.5;
    if (exercise3Times) bonus += 0.5;

    return (bmiScore + bonus).clamp(0.0, 10.0);
  }

  static double calculateAppearanceScore(int appearance) {
    return appearance.toDouble();
  }

  static const List<double> educationScores = [
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    6.5,
    7,
    7.5,
    8,
    9,
    9.5,
    10,
  ];

  static double calculateEducationScore(int index, bool isStudent) {
    double score = educationScores[index];
    if (isStudent) score -= 0.5;
    return score.clamp(0.0, 10.0);
  }

  static double calculateWorkScore(
    int salary,
    bool closeToHome,
    bool easyWork,
    bool goodProspect,
    bool isCivilServant,
  ) {
    double base;
    if (salary <= 1000)
      base = 1;
    else if (salary <= 2000)
      base = 2;
    else if (salary <= 3000)
      base = 3;
    else if (salary <= 4000)
      base = 4;
    else if (salary <= 5000)
      base = 5;
    else if (salary <= 6000)
      base = 5.5;
    else if (salary <= 7000)
      base = 6;
    else if (salary <= 10000)
      base = 7;
    else if (salary <= 15000)
      base = 8;
    else if (salary <= 25000)
      base = 9;
    else
      base = 10;

    double bonus = 0;
    if (closeToHome) bonus += 0.5;
    if (easyWork) bonus += 0.5;
    if (goodProspect) bonus += 0.5;
    if (isCivilServant) bonus += 0.5;

    return (base + bonus).clamp(0.0, 10.0);
  }

  static double calculateRelationshipScore(
    int count,
    bool hasDivorce,
    bool hasChild,
  ) {
    if (hasDivorce && hasChild) return 1.0;
    if (hasDivorce) return 2.0;
    if (count > 6) return 4.0;
    if (count == 5) return 5.0;
    if (count == 4) return 6.0;
    if (count == 3) return 7.0;
    if (count == 2) return 8.0;
    if (count == 1) return 9.0;
    return 10.0;
  }

  static double calculatePersonalityScore(int score) {
    return score.toDouble();
  }

  static double calculateLifestyleScore(int score) {
    return score.toDouble();
  }

  static double calculateFamilyScore(
    double assets,
    bool harmonious,
    bool onlyChild,
  ) {
    double base;
    if (assets <= 20)
      base = 1;
    else if (assets <= 40)
      base = 2;
    else if (assets <= 60)
      base = 3;
    else if (assets <= 80)
      base = 4;
    else if (assets <= 100)
      base = 5;
    else if (assets <= 140)
      base = 6;
    else if (assets <= 180)
      base = 7;
    else if (assets <= 220)
      base = 8;
    else if (assets <= 260)
      base = 9;
    else if (assets <= 300)
      base = 10;
    else if (assets <= 400)
      base = 11;
    else if (assets <= 500)
      base = 12;
    else if (assets <= 600)
      base = 13;
    else if (assets <= 700)
      base = 14;
    else if (assets <= 800)
      base = 15;
    else if (assets <= 900)
      base = 16;
    else if (assets <= 1000)
      base = 17;
    else if (assets <= 1200)
      base = 18;
    else if (assets <= 1400)
      base = 19;
    else if (assets <= 1650)
      base = 20;
    else if (assets <= 2000)
      base = 21;
    else if (assets <= 2500)
      base = 22;
    else if (assets <= 3000)
      base = 23;
    else if (assets <= 4000)
      base = 24;
    else if (assets <= 5000)
      base = 25;
    else if (assets <= 6000)
      base = 26;
    else if (assets <= 7000)
      base = 27;
    else if (assets <= 8000)
      base = 28;
    else if (assets <= 9000)
      base = 29;
    else
      base = 30;

    double deduction = 0;
    if (!harmonious) deduction += 0.5;
    if (!onlyChild) deduction += 0.5;

    return (base - deduction).clamp(0.0, 30.0);
  }

  static Map<String, double> calculateAllScores(UserData data) {
    double ageScore = calculateAgeScore(data.age);
    double heightScore = calculateHeightScore(data.height, data.gender);
    double bodyScore = calculateBodyScore(
      data.bmi,
      data.hasFitness,
      data.hasAbs,
      data.hasSportsAward,
      data.exercise3Times,
    );
    double appearanceScore = calculateAppearanceScore(data.appearance);
    double educationScore = calculateEducationScore(
      data.education,
      data.isStudent,
    );
    double workScore = calculateWorkScore(
      data.salary,
      data.closeToHome,
      data.easyWork,
      data.goodProspect,
      data.isCivilServant,
    );
    double relationshipScore = calculateRelationshipScore(
      data.relationshipCount,
      data.hasDivorce,
      data.hasChild,
    );
    double personalityScore = calculatePersonalityScore(data.personality);
    double lifestyleScore = calculateLifestyleScore(data.lifestyle);
    double familyScore = calculateFamilyScore(
      data.familyAssets,
      data.familyHarmonious,
      data.onlyChild,
    );

    List<double> maleWeights = [
      0.8,
      1.2,
      0.8,
      1.4,
      1.0,
      1.5,
      0.7,
      0.8,
      0.8,
      1.0,
    ];
    List<double> femaleWeights = [
      1.0,
      0.6,
      1.2,
      1.8,
      0.8,
      1.2,
      0.8,
      0.8,
      0.8,
      1.0,
    ];
    List<double> weights = data.gender == Gender.male
        ? maleWeights
        : femaleWeights;

    double total =
        ageScore * weights[0] +
        heightScore * weights[1] +
        bodyScore * weights[2] +
        appearanceScore * weights[3] +
        educationScore * weights[4] +
        workScore * weights[5] +
        relationshipScore * weights[6] +
        personalityScore * weights[7] +
        lifestyleScore * weights[8] +
        familyScore * weights[9];

    return {
      'age': ageScore,
      'height': heightScore,
      'body': bodyScore,
      'appearance': appearanceScore,
      'education': educationScore,
      'work': workScore,
      'relationship': relationshipScore,
      'personality': personalityScore,
      'lifestyle': lifestyleScore,
      'family': familyScore,
      'total': total,
    };
  }

  static double _erfApprox(double x) {
    const a1 = 0.254829592;
    const a2 = -0.284496736;
    const a3 = 1.421413741;
    const a4 = -1.453152027;
    const a5 = 1.061405429;
    const p = 0.3275911;
    double sign = x < 0 ? -1.0 : 1.0;
    x = x.abs();
    double t = 1.0 / (1.0 + p * x);
    double y =
        1.0 -
        (((((a5 * t + a4) * t) + a3) * t + a2) * t + a1) * t * exp(-x * x);
    return sign * y;
  }

  static double calculatePercentile(double totalScore) {
    double z = (totalScore - 50) / 20;
    double cdf = 0.5 * (1 + _erfApprox(z / sqrt(2)));
    return cdf * 100;
  }
}

class GenderSelectionPage extends StatelessWidget {
  const GenderSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.grey[100]!, Colors.white],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '请选择性别',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _GenderCard(
                    gender: Gender.male,
                    icon: Icons.male,
                    color: Colors.lightBlue[100]!,
                    accentColor: Colors.lightBlue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              InfoInputPage(gender: Gender.male),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 30),
                  _GenderCard(
                    gender: Gender.female,
                    icon: Icons.female,
                    color: Colors.pink[100]!,
                    accentColor: Colors.pink,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              InfoInputPage(gender: Gender.female),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GenderCard extends StatelessWidget {
  final Gender gender;
  final IconData icon;
  final Color color;
  final Color accentColor;
  final VoidCallback onTap;

  const _GenderCard({
    required this.gender,
    required this.icon,
    required this.color,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        height: 180,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 70, color: accentColor),
            const SizedBox(height: 15),
            Text(
              gender == Gender.male ? '男生' : '女生',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: accentColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoInputPage extends StatefulWidget {
  final Gender gender;

  const InfoInputPage({super.key, required this.gender});

  @override
  State<InfoInputPage> createState() => _InfoInputPageState();
}

class _InfoInputPageState extends State<InfoInputPage> {
  late UserData _data;
  final _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _data = UserData();
    _data.gender = widget.gender;
  }

  Color get primaryColor =>
      widget.gender == Gender.male ? Colors.lightBlue : Colors.pink;
  Color get lightColor =>
      widget.gender == Gender.male ? Colors.lightBlue[50]! : Colors.pink[50]!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('填写信息'), backgroundColor: lightColor),
      body: Container(
        color: Colors.grey[50],
        child: SingleChildScrollView(
          controller: _controller,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildAgeCard(),
              const SizedBox(height: 16),
              _buildHeightWeightCard(),
              const SizedBox(height: 16),
              _buildAppearanceCard(),
              const SizedBox(height: 16),
              _buildEducationCard(),
              const SizedBox(height: 16),
              _buildWorkCard(),
              const SizedBox(height: 16),
              _buildRelationshipCard(),
              const SizedBox(height: 16),
              _buildPersonalityCard(),
              const SizedBox(height: 16),
              _buildLifestyleCard(),
              const SizedBox(height: 16),
              _buildFamilyCard(),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultPage(data: _data),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  '计算得分',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAgeCard() {
    return _Card(
      title: '一维：年龄',
      color: lightColor,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('年龄', style: TextStyle(fontSize: 16)),
              Text(
                '${_data.age}岁',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          ),
          Slider(
            value: _data.age.toDouble(),
            min: 18,
            max: 40,
            divisions: 22,
            label: '${_data.age}',
            activeColor: primaryColor,
            onChanged: (value) {
              setState(() {
                _data.age = value.toInt();
              });
            },
          ),
          Text(
            '当前得分：${ScoreCalculator.calculateAgeScore(_data.age).toStringAsFixed(1)} / 10',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildHeightWeightCard() {
    return _Card(
      title: '二维、三维：身高、身材',
      color: lightColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('身高 (cm)'),
                    Slider(
                      value: _data.height,
                      min: widget.gender == Gender.male ? 160 : 145,
                      max: widget.gender == Gender.male ? 195 : 180,
                      divisions: 35,
                      label: '${_data.height.toInt()}',
                      activeColor: primaryColor,
                      onChanged: (value) {
                        setState(() {
                          _data.height = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              Text(
                '${_data.height.toInt()}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('体重 (kg)'),
                    Slider(
                      value: _data.weight,
                      min: 40,
                      max: 100,
                      divisions: 60,
                      label: '${_data.weight.toInt()}',
                      activeColor: primaryColor,
                      onChanged: (value) {
                        setState(() {
                          _data.weight = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              Text(
                '${_data.weight.toInt()}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'BMI: ${_data.bmi.toStringAsFixed(1)}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: primaryColor,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Checkbox(
                label: '有健身习惯',
                value: _data.hasFitness,
                onChanged: (v) => setState(() => _data.hasFitness = v!),
              ),
              _Checkbox(
                label: '有腹肌',
                value: _data.hasAbs,
                onChanged: (v) => setState(() => _data.hasAbs = v!),
              ),
              _Checkbox(
                label: '体育比赛获奖',
                value: _data.hasSportsAward,
                onChanged: (v) => setState(() => _data.hasSportsAward = v!),
              ),
              _Checkbox(
                label: '每周运动3次+',
                value: _data.exercise3Times,
                onChanged: (v) => setState(() => _data.exercise3Times = v!),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '身高得分：${ScoreCalculator.calculateHeightScore(_data.height, _data.gender).toStringAsFixed(1)} / 10',
            style: TextStyle(color: Colors.grey[600]),
          ),
          Text(
            '身材得分：${ScoreCalculator.calculateBodyScore(_data.bmi, _data.hasFitness, _data.hasAbs, _data.hasSportsAward, _data.exercise3Times).toStringAsFixed(1)} / 10',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildAppearanceCard() {
    final List<String> options = [
      '奇丑无比',
      '颜值欠佳',
      '差强人意',
      '中等偏下',
      '普通人',
      '长相端正',
      '帅哥/美女',
      '班花班草',
      '校花校草',
      '明星',
    ];
    return _Card(
      title: '四维：外貌',
      color: lightColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Slider(
            value: _data.appearance.toDouble(),
            min: 1,
            max: 10,
            divisions: 9,
            label: options[_data.appearance - 1],
            activeColor: primaryColor,
            onChanged: (value) {
              setState(() {
                _data.appearance = value.toInt();
              });
            },
          ),
          Center(
            child: Text(
              options[_data.appearance - 1],
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '当前得分：${ScoreCalculator.calculateAppearanceScore(_data.appearance).toStringAsFixed(1)} / 10',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            '考虑：穿搭、化妆、气质',
            style: TextStyle(color: Colors.grey[500], fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationCard() {
    final List<String> options = [
      '初中及以下',
      '中专/中职',
      '高中',
      '大专',
      '专升本',
      '本科',
      '一本',
      '双一流',
      '211',
      '985',
      '普通硕士',
      'top硕士',
      '普通博士',
      'top博士',
    ];
    return _Card(
      title: '五维：学历',
      color: lightColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DropdownButtonFormField<int>(
            value: _data.education,
            decoration: const InputDecoration(border: OutlineInputBorder()),
            items: List.generate(options.length, (index) {
              return DropdownMenuItem(
                value: index,
                child: Text(options[index]),
              );
            }),
            onChanged: (value) {
              setState(() {
                _data.education = value!;
              });
            },
          ),
          const SizedBox(height: 10),
          _Checkbox(
            label: '在读未毕业（-0.5分）',
            value: _data.isStudent,
            onChanged: (v) => setState(() => _data.isStudent = v!),
          ),
          const SizedBox(height: 10),
          Text(
            '当前得分：${ScoreCalculator.calculateEducationScore(_data.education, _data.isStudent).toStringAsFixed(1)} / 10',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkCard() {
    return _Card(
      title: '六维：工作',
      color: lightColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('月薪 (元)'),
                    Slider(
                      value: _data.salary.toDouble(),
                      min: 1000,
                      max: 50000,
                      divisions: 49,
                      label: '${_data.salary}',
                      activeColor: primaryColor,
                      onChanged: (value) {
                        setState(() {
                          _data.salary = value.toInt();
                        });
                      },
                    ),
                  ],
                ),
              ),
              Text(
                '${_data.salary}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Checkbox(
                label: '离家近',
                value: _data.closeToHome,
                onChanged: (v) => setState(() => _data.closeToHome = v!),
              ),
              _Checkbox(
                label: '工作轻松',
                value: _data.easyWork,
                onChanged: (v) => setState(() => _data.easyWork = v!),
              ),
              _Checkbox(
                label: '发展前景好',
                value: _data.goodProspect,
                onChanged: (v) => setState(() => _data.goodProspect = v!),
              ),
              _Checkbox(
                label: '公务员/编制/大厂',
                value: _data.isCivilServant,
                onChanged: (v) => setState(() => _data.isCivilServant = v!),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '当前得分：${ScoreCalculator.calculateWorkScore(_data.salary, _data.closeToHome, _data.easyWork, _data.goodProspect, _data.isCivilServant).toStringAsFixed(1)} / 10',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildRelationshipCard() {
    return _Card(
      title: '七维：情感经历',
      color: lightColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Checkbox(
            label: '离异',
            value: _data.hasDivorce,
            onChanged: (v) => setState(() => _data.hasDivorce = v!),
          ),
          if (_data.hasDivorce)
            _Checkbox(
              label: '有孩子',
              value: _data.hasChild,
              onChanged: (v) => setState(() => _data.hasChild = v!),
            ),
          if (!_data.hasDivorce) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('恋爱次数'),
                      Slider(
                        value: _data.relationshipCount.toDouble(),
                        min: 0,
                        max: 6,
                        divisions: 6,
                        label: '${_data.relationshipCount}',
                        activeColor: primaryColor,
                        onChanged: (value) {
                          setState(() {
                            _data.relationshipCount = value.toInt();
                          });
                        },
                      ),
                    ],
                  ),
                ),
                Text(
                  '${_data.relationshipCount}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Text(
            '当前得分：${ScoreCalculator.calculateRelationshipScore(_data.relationshipCount, _data.hasDivorce, _data.hasChild).toStringAsFixed(1)} / 10',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalityCard() {
    return _Card(
      title: '八维：性格',
      color: lightColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _data.personality.toDouble(),
                  min: 0,
                  max: 10,
                  divisions: 10,
                  label: '${_data.personality}',
                  activeColor: primaryColor,
                  onChanged: (value) {
                    setState(() {
                      _data.personality = value.toInt();
                    });
                  },
                ),
              ),
              Text(
                '${_data.personality}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '加分项：外向、社交能力强、阳光开朗、情绪稳定、有责任心、懂得换位思考、不冷暴力...',
            style: TextStyle(color: Colors.green[600], fontSize: 11),
          ),
          Text(
            '减分项：情绪不稳定、易怒、玻璃心、回避型人格、精神内耗、自私自我、控制欲强、丁克、妈宝/爸宝...',
            style: TextStyle(color: Colors.red[600], fontSize: 11),
          ),
          const SizedBox(height: 8),
          Text(
            '当前得分：${ScoreCalculator.calculatePersonalityScore(_data.personality).toStringAsFixed(1)} / 10',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildLifestyleCard() {
    return _Card(
      title: '九维：生活习惯',
      color: lightColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _data.lifestyle.toDouble(),
                  min: 0,
                  max: 10,
                  divisions: 10,
                  label: '${_data.lifestyle}',
                  activeColor: primaryColor,
                  onChanged: (value) {
                    setState(() {
                      _data.lifestyle = value.toInt();
                    });
                  },
                ),
              ),
              Text(
                '${_data.lifestyle}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '加分项：无不良习惯、会做饭、爱干净、兴趣广泛、消费理性、生活态度积极...',
            style: TextStyle(color: Colors.green[600], fontSize: 11),
          ),
          Text(
            '减分项：酗酒、抽烟、过度沉迷游戏/短视频、缺乏自理能力、邋遢、过度消费、有负债、纹身、犯罪经历...',
            style: TextStyle(color: Colors.red[600], fontSize: 11),
          ),
          const SizedBox(height: 8),
          Text(
            '当前得分：${ScoreCalculator.calculateLifestyleScore(_data.lifestyle).toStringAsFixed(1)} / 10',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildFamilyCard() {
    return _Card(
      title: '十维：家庭（满分30）',
      color: lightColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('家庭资产 (万元)'),
                    Slider(
                      value: _data.familyAssets,
                      min: 20,
                      max: 10000,
                      divisions: 998,
                      label: '${_data.familyAssets.toInt()}',
                      activeColor: primaryColor,
                      onChanged: (value) {
                        setState(() {
                          _data.familyAssets = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              Text(
                '${_data.familyAssets.toInt()}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Checkbox(
                label: '家庭健康和谐',
                value: _data.familyHarmonious,
                onChanged: (v) => setState(() => _data.familyHarmonious = v!),
              ),
              _Checkbox(
                label: '独生子女',
                value: _data.onlyChild,
                onChanged: (v) => setState(() => _data.onlyChild = v!),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '当前得分：${ScoreCalculator.calculateFamilyScore(_data.familyAssets, _data.familyHarmonious, _data.onlyChild).toStringAsFixed(1)} / 30',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final String title;
  final Color color;
  final Widget child;

  const _Card({required this.title, required this.color, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _Checkbox extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool?> onChanged;

  const _Checkbox({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(value: value, onChanged: onChanged),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}

class ResultPage extends StatelessWidget {
  final UserData data;

  const ResultPage({super.key, required this.data});

  Color get primaryColor =>
      data.gender == Gender.male ? Colors.blue : Colors.pink;
  Color get lightColor =>
      data.gender == Gender.male ? Colors.blue[50]! : Colors.pink[50]!;

  String _getAgeDesc() {
    return '${data.age}岁';
  }

  String _getHeightDesc() {
    return '${data.height}cm';
  }

  String _getBodyDesc() {
    final bmi = data.weight / ((data.height / 100) * (data.height / 100));
    String bmiCategory;
    if (bmi < 18.5)
      bmiCategory = '偏瘦';
    else if (bmi < 24)
      bmiCategory = '正常';
    else if (bmi < 28)
      bmiCategory = '偏胖';
    else
      bmiCategory = '肥胖';

    List<String> habits = [];
    if (data.hasFitness) habits.add('有健身习惯');
    if (data.hasAbs) habits.add('有腹肌');
    if (data.hasSportsAward) habits.add('体育比赛获奖');
    if (data.exercise3Times) habits.add('每周锻炼3次以上');
    String habitStr = habits.isEmpty ? '无健身习惯' : habits.join('、');

    return '身高${data.height}cm，体重${data.weight}kg，BMI ${bmi.toStringAsFixed(1)}，$bmiCategory，$habitStr';
  }

  String _getAppearanceDesc() {
    final options = [
      '奇丑无比',
      '颜值欠佳',
      '差强人意',
      '中等偏下',
      '普通人',
      '长相端正',
      '帅哥/美女',
      '班花班草',
      '校花校草',
      '明星',
    ];
    return options[data.appearance];
  }

  String _getEducationDesc() {
    final options = [
      '初中及以下',
      '中专/中职',
      '高中',
      '大专',
      '专升本',
      '本科',
      '一本',
      '双一流本科',
      '211本科',
      '985本科',
      '普通硕士',
      'top硕士',
      '普通博士',
      'top博士',
    ];
    String desc = options[data.education];
    if (data.isStudent) desc += '（在读）';
    return desc;
  }

  String _getWorkDesc() {
    List<String> bonuses = [];
    if (data.closeToHome) bonuses.add('离家近');
    if (data.easyWork) bonuses.add('工作轻松');
    if (data.goodProspect) bonuses.add('发展前景好');
    if (data.isCivilServant) bonuses.add('公务员/编制/大厂');
    String bonusStr = bonuses.isEmpty ? '' : '，${bonuses.join('、')}';
    return '月薪${data.salary.toInt()}元$bonusStr';
  }

  String _getRelationshipDesc() {
    if (data.hasDivorce && data.hasChild) return '离异有孩子';
    if (data.hasDivorce) return '离异无孩子';
    return '${data.relationshipCount}段情感经历';
  }

  String _getPersonalityDesc() {
    return '性格自评${data.personality}分';
  }

  String _getLifestyleDesc() {
    return '生活习惯自评${data.lifestyle}分';
  }

  String _getFamilyDesc() {
    List<String> conditions = [];
    if (data.familyHarmonious) conditions.add('家庭健康和谐');
    if (data.onlyChild) conditions.add('独生子女');
    String condStr = conditions.isEmpty ? '' : '，${conditions.join('、')}';
    return '家庭资产${data.familyAssets.toInt()}万元$condStr';
  }

  @override
  Widget build(BuildContext context) {
    final scores = ScoreCalculator.calculateAllScores(data);
    final percentile = ScoreCalculator.calculatePercentile(scores['total']!);
    final List<String> labels = [
      '年龄',
      '身高',
      '身材',
      '外貌',
      '学历',
      '工作',
      '情感',
      '性格',
      '习惯',
      '家庭',
    ];
    final List<double> values = [
      scores['age']! / 10 * 10,
      scores['height']! / 10 * 10,
      scores['body']! / 10 * 10,
      scores['appearance']! / 10 * 10,
      scores['education']! / 10 * 10,
      scores['work']! / 10 * 10,
      scores['relationship']! / 10 * 10,
      scores['personality']! / 10 * 10,
      scores['lifestyle']! / 10 * 10,
      scores['family']! / 30 * 10,
    ];

    String genderText = data.gender == Gender.male ? '男性' : '女性';

    final List<String> dimNames = [
      '年龄',
      '身高',
      '身材',
      '外貌',
      '学历',
      '工作',
      '情感经历',
      '性格',
      '兴趣习惯',
      '家庭',
    ];
    final List<String> descs = [
      _getAgeDesc(),
      _getHeightDesc(),
      _getBodyDesc(),
      _getAppearanceDesc(),
      _getEducationDesc(),
      _getWorkDesc(),
      _getRelationshipDesc(),
      _getPersonalityDesc(),
      _getLifestyleDesc(),
      _getFamilyDesc(),
    ];
    final List<String> scoreKeys = [
      'age',
      'height',
      'body',
      'appearance',
      'education',
      'work',
      'relationship',
      'personality',
      'lifestyle',
      'family',
    ];
    final List<double> maxScores = [10, 10, 10, 10, 10, 10, 10, 10, 10, 30];
    final List<double> maleWeights = [
      0.8,
      1.2,
      0.8,
      1.4,
      1.0,
      1.5,
      0.7,
      0.8,
      0.8,
      1.0,
    ];
    final List<double> femaleWeights = [
      1.0,
      0.6,
      1.2,
      1.8,
      0.8,
      1.2,
      0.8,
      0.8,
      0.8,
      1.0,
    ];
    final weights = data.gender == Gender.male ? maleWeights : femaleWeights;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    '综合评分',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    scores['total']!.toStringAsFixed(1),
                    style: TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '满分120分 | 50分为普通人（小飞原创）',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '你超过了${percentile.toStringAsFixed(1)}%的人',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '详细评分表',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(10, (index) {
                    final raw = scores[scoreKeys[index]]!;
                    final max = maxScores[index];
                    final w = weights[index];
                    final weighted = raw * w;
                    final isLast = index == 9;
                    final progress = raw / max;
                    return Container(
                      margin: EdgeInsets.only(bottom: isLast ? 0 : 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: (progress * 1000).toInt(),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                          colors: [
                                            primaryColor.withOpacity(0.6),
                                            primaryColor.withOpacity(0.1),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: ((1 - progress) * 1000).toInt(),
                                    child: Container(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 80,
                                  child: Text(
                                    dimNames[index],
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          descs[index],
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey[700],
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '×$w = ${weighted.toStringAsFixed(1)}',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey[500],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Text(
                                  raw.toStringAsFixed(1),
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '能力雷达图',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 300,
                    child: RadarChart(
                      RadarChartData(
                        radarShape: RadarShape.polygon,
                        getTitle: (index, angle) {
                          return RadarChartTitle(text: labels[index], angle: 0);
                        },
                        titleTextStyle: const TextStyle(fontSize: 12),
                        radarTouchData: RadarTouchData(enabled: false),
                        dataSets: [
                          RadarDataSet(
                            fillColor: primaryColor.withOpacity(0.3),
                            borderColor: primaryColor,
                            borderWidth: 2,
                            entryRadius: 4,
                            dataEntries: values
                                .map((v) => RadarEntry(value: v))
                                .toList(),
                          ),
                        ],
                        gridBorderData: BorderSide(
                          color: Colors.grey[300]!,
                          width: 1,
                        ),
                        tickBorderData: BorderSide(
                          color: Colors.grey[200]!,
                          width: 1,
                        ),
                        ticksTextStyle: const TextStyle(
                          color: Colors.transparent,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
