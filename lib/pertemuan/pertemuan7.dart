import 'package:flutter/material.dart';

class RadiobuttonPage extends StatefulWidget {
  const RadiobuttonPage({super.key});

  @override
  _CompleteRadioButtonFormState createState() =>
      _CompleteRadioButtonFormState();
}

class _CompleteRadioButtonFormState extends State<RadiobuttonPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _umurController = TextEditingController();

  String? _selectedGender;
  String? _selectedJob;
  String? _selectedWorkType;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> _jobOptions = [
    {
      'value': 'Admin',
      'icon': Icons.support_agent,
      'color': Color(0xFF2196F3),
      'description': 'Mengelola Data',
    },
    {
      'value': 'Guru',
      'icon': Icons.school,
      'color': Color(0xFF9C27B0),
      'description': 'Mendidik generasi',
    },
    {
      'value': 'Programmer',
      'icon': Icons.code,
      'color': Color(0xFF4CAF50),
      'description': 'Mengembangkan software',
    },
    {
      'value': 'Pengusaha',
      'icon': Icons.business,
      'color': Color(0xFFFFA4336),
      'description': 'Mengelola bisnis',
    },
    {
      'value': 'Desainer',
      'icon': Icons.design_services,
      'color': Color(0xFF00BCD4),
      'description': 'Kreativitas visual',
    },
  ];

  final List<Map<String, dynamic>> _workTypeOptions = [
    {
      'value': 'Full Time',
      'subtitle': 'Bekerja 40 jam/minggu',
      'icon': Icons.work,
      'color': Color(0xFF00897B),
      'benefits': ['Asuransi kesehatan', 'Tunjangan hari raya'],
    },
    {
      'value': 'Part Time',
      'subtitle': 'Bekerja < 40 jam/minggu',
      'icon': Icons.access_time,
      'color': Color(0xFF0288D1),
      'benefits': ['Jadwal fleksibel', 'Liburan panjang'],
    },
    {
      'value': 'Freelance',
      'subtitle': 'Pekerja lepas',
      'icon': Icons.laptop,
      'color': Color(0xFFF7B1FA2),
      'benefits': ['Kerja remote', 'Rate per project'],
    },
    {
      'value': 'Kontrak',
      'subtitle': 'Perjanjian waktu tertentu',
      'icon': Icons.description,
      'color': Color(0xFFFF65100),
      'benefits': ['Bonus kontrak', 'Evaluasi berkala'],
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _namaController.dispose();
    _umurController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'Form dengan RadioButton',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
            fontSize: 18,
          ),
        ),

        backgroundColor: const Color(0xFF00897B),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [const Color(0xFF00897B), const Color(0xFF00897B)],
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(24),
            ),
          ),
        ),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section: Data Diri
                _buildModernSection('Data Diri', Icons.person_outline, [
                  Card(
                    elevation: 2,
                    shadowColor: Colors.black12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          _buildModernTextField(
                            controller: _namaController,
                            label: 'Nama Lengkap',
                            hint: 'Masukkan nama lengkap Anda',
                            icon: Icons.person_outline,
                            validator: (value) {
                              if (value == null || value.isEmpty)
                                return 'Nama tidak boleh kosong';
                              if (value.length < 3)
                                return 'Nama minimal 3 karakter';
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),
                          _buildModernTextField(
                            controller: _umurController,
                            label: 'Umur',
                            hint: 'Masukkan umur Anda',
                            icon: Icons.cake_outlined,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty)
                                return 'Umur tidak boleh kosong';
                              int? age = int.tryParse(value);
                              if (age == null || age < 17 || age > 100)
                                return 'Umur harus antara 17-100 tahun';
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ]),

                const SizedBox(height: 24),

                // RadioButton Jenis Kelamin
                _buildModernSection('Jenis Kelamin', Icons.people_outline, [
                  Card(
                    elevation: 2,
                    shadowColor: Colors.black12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: FormField<String>(
                        builder: (FormFieldState<String> state) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildAnimatedGenderCard(
                                      title: 'Laki-laki',
                                      value: 'Laki-laki',
                                      groupValue: _selectedGender,
                                      icon: Icons.male,
                                      color: const Color(0xFF2196F3),
                                      gradient: const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFF2196F3),
                                          Color(0xFF64B5F6),
                                        ],
                                      ),
                                      onChanged: (value) {
                                        setState(() => _selectedGender = value);
                                        state.didChange(value);
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildAnimatedGenderCard(
                                      title: 'Perempuan',
                                      value: 'Perempuan',
                                      groupValue: _selectedGender,
                                      icon: Icons.female,
                                      color: const Color(0xFFE91E63),
                                      gradient: const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFFE91E63),
                                          Color(0xFFF06292),
                                        ],
                                      ),
                                      onChanged: (value) {
                                        setState(() => _selectedGender = value);
                                        state.didChange(value);
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              if (state.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 8,
                                    top: 12,
                                  ),
                                  child: _buildErrorText(state.errorText!),
                                ),
                            ],
                          );
                        },
                        validator: (value) => value == null || value.isEmpty
                            ? 'Jenis kelamin harus dipilih'
                            : null,
                      ),
                    ),
                  ),
                ]),

                const SizedBox(height: 24),

                // Pilihan Pekerjaan
                _buildModernSection('Pekerjaan', Icons.work, [
                  FormField<String>(
                    builder: (FormFieldState<String> state) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: _jobOptions.asMap().entries.map((entry) {
                              final index = entry.key;
                              final job = entry.value;

                              return _buildAnimatedChoiceChip(
                                job: job,
                                isSelected: _selectedJob == job['value'],
                                index: index,
                                onSelected: (selected) {
                                  setState(() {
                                    _selectedJob = selected
                                        ? job['value']
                                        : null;
                                  });
                                  state.didChange(_selectedJob);
                                },
                              );
                            }).toList(),
                          ),
                          if (state.hasError)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: _buildErrorText(state.errorText!),
                            ),
                        ],
                      );
                    },
                    validator: (value) => value == null || value.isEmpty
                        ? 'Pekerjaan harus dipilih'
                        : null,
                  ),
                ]),

                const SizedBox(height: 24),

                // Tipe Pekerjaan
                _buildModernSection('Tipe Pekerjaan', Icons.business_center, [
                  FormField<String>(
                    builder: (FormFieldState<String> state) {
                      return Column(
                        children: _workTypeOptions.map((work) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _buildModernWorkTile(
                              work: work,
                              groupValue: _selectedWorkType,
                              onChanged: (value) {
                                setState(() {
                                  _selectedWorkType = value;
                                });
                                state.didChange(value);
                              },
                            ),
                          );
                        }).toList(),
                      );
                    },
                    validator: (value) => value == null || value.isEmpty
                        ? 'Tipe pekerjaan harus dipilih'
                        : null,
                  ),
                ]),

                const SizedBox(height: 32),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _submitForm,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                          backgroundColor: const Color(0xFF00897B),
                        ),
                        child: const Text(
                          'Submit',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _resetForm,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: const BorderSide(color: Color(0xFF00897B)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Reset',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF00897B),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Text('Data Berhasil Disimpan'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nama: ${_namaController.text}'),
                Text('Umur: ${_umurController.text}'),
                Text('Jenis Kelamin: $_selectedGender'),
                Text('Pekerjaan: $_selectedJob'),
                Text('Tipe: $_selectedWorkType'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    setState(() {
      _namaController.clear();
      _umurController.clear();
      _selectedGender = null;
      _selectedJob = null;
      _selectedWorkType = null;
    });
  }

  Widget _buildModernSection(
    String title,
    IconData icon,
    List<Widget> children,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: const Color(0xFF00897B)),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildModernTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _buildErrorText(String text) {
    return Text(text, style: const TextStyle(color: Colors.red, fontSize: 12));
  }

  Widget _buildAnimatedGenderCard({
    required String title,
    required String value,
    required String? groupValue,
    required IconData icon,
    required Color color,
    required Gradient gradient,
    required Function(String?) onChanged,
  }) {
    final isSelected = value == groupValue;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: isSelected ? gradient : null,
          color: isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.white : color),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedChoiceChip({
    required Map<String, dynamic> job,
    required bool isSelected,
    required int index,
    required Function(bool) onSelected,
  }) {
    return ChoiceChip(
      label: Text(job['value']),
      selected: isSelected,
      onSelected: onSelected,
    );
  }

  Widget _buildModernWorkTile({
    required Map<String, dynamic> work,
    required String? groupValue,
    required Function(String?) onChanged,
  }) {
    return RadioListTile<String>(
      value: work['value'],
      groupValue: groupValue,
      onChanged: onChanged,
      title: Text(work['value']),
      subtitle: Text(work['subtitle']),
    );
  }
}
