import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ResumeMakerApp());
}

class ResumeMakerApp extends StatelessWidget {
  const ResumeMakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resume Maker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Changed to gray and white color scheme
        scaffoldBackgroundColor: Colors.grey[50],
        colorScheme: ColorScheme.light(
          primary: Colors.grey[800]!,
          secondary: Colors.grey[600]!,
          surface: Colors.white,
          background: Colors.grey[100]!,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Colors.grey[800]!,
          onBackground: Colors.grey[800]!,
        ),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[600]!, width: 2),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey[800],
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.grey[800],
            side: BorderSide(color: Colors.grey[800]!, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const ResumeHomePage(),
    );
  }
}

class ResumeHomePage extends StatefulWidget {
  const ResumeHomePage({super.key});

  @override
  State<ResumeHomePage> createState() => _ResumeHomePageState();
}

class _ResumeHomePageState extends State<ResumeHomePage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController educationController = TextEditingController();

  // ✅ Dynamic Skills
  final TextEditingController skillInputController = TextEditingController();
  final List<String> skills = [];

  // ✅ Dynamic Work Experience
  final TextEditingController experienceInputController =
      TextEditingController();
  final List<String> experiences = [];

  // ✅ Dynamic Projects
  final TextEditingController projectInputController =
      TextEditingController();
  final List<String> projects = [];

  void addSkill() {
    final skill = skillInputController.text.trim();
    if (skill.isNotEmpty) {
      setState(() => skills.add(skill));
      skillInputController.clear();
    }
  }

  void removeSkill(String skill) {
    setState(() => skills.remove(skill));
  }

  void addExperience() {
    final exp = experienceInputController.text.trim();
    if (exp.isNotEmpty) {
      setState(() => experiences.add(exp));
      experienceInputController.clear();
    }
  }

  void removeExperience(String exp) {
    setState(() => experiences.remove(exp));
  }

  // ✅ Add project functionality
  void addProject() {
    final project = projectInputController.text.trim();
    if (project.isNotEmpty) {
      setState(() => projects.add(project));
      projectInputController.clear();
    }
  }

  void removeProject(String project) {
    setState(() => projects.remove(project));
  }

  void clearAll() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    educationController.clear();
    skills.clear();
    experiences.clear();
    projects.clear();
    skillInputController.clear();
    experienceInputController.clear();
    projectInputController.clear();
    setState(() {});
  }

  // ✅ Save resume data
  Future<void> saveResume() async {
    final prefs = await SharedPreferences.getInstance();
    final resumeData = {
      'name': nameController.text,
      'email': emailController.text,
      'phone': phoneController.text,
      'education': educationController.text,
      'skills': skills,
      'experiences': experiences,
      'projects': projects,
    };
    await prefs.setString('resumeData', jsonEncode(resumeData));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Resume saved successfully')),
      );
    }
  }

  // ✅ Load resume data
  Future<void> loadResume() async {
    final prefs = await SharedPreferences.getInstance();
    final String? resumeDataString = prefs.getString('resumeData');
    if (resumeDataString != null) {
      final resumeData = jsonDecode(resumeDataString);
      nameController.text = resumeData['name'] ?? '';
      emailController.text = resumeData['email'] ?? '';
      phoneController.text = resumeData['phone'] ?? '';
      educationController.text = resumeData['education'] ?? '';
      skills.clear();
      skills.addAll(List<String>.from(resumeData['skills'] ?? []));
      experiences.clear();
      experiences.addAll(List<String>.from(resumeData['experiences'] ?? []));
      projects.clear();
      projects.addAll(List<String>.from(resumeData['projects'] ?? []));
      setState(() {});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Resume loaded successfully')),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No saved resume found')),
        );
      }
    }
  }

  void generateResume() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Padding(
            padding: const pw.EdgeInsets.all(20),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  nameController.text,
                  style: pw.TextStyle(
                    fontSize: 28,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                    '${emailController.text} ${phoneController.text.isNotEmpty ? " • ${phoneController.text}" : ""}'),
                pw.Divider(thickness: 2, color: PdfColors.grey),

                if (educationController.text.isNotEmpty) ...[
                  pw.SizedBox(height: 10),
                  pw.Text('Education',
                      style: pw.TextStyle(
                          fontSize: 18, fontWeight: pw.FontWeight.bold)),
                  pw.Text(educationController.text),
                ],

                if (experiences.isNotEmpty) ...[
                  pw.SizedBox(height: 10),
                  pw.Text('Experience',
                      style: pw.TextStyle(
                          fontSize: 18, fontWeight: pw.FontWeight.bold)),
                  ...experiences.map((exp) => pw.Bullet(text: exp)),
                ],

                if (projects.isNotEmpty) ...[
                  pw.SizedBox(height: 10),
                  pw.Text('Projects',
                      style: pw.TextStyle(
                          fontSize: 18, fontWeight: pw.FontWeight.bold)),
                  ...projects.map((project) => pw.Bullet(text: project)),
                ],

                if (skills.isNotEmpty) ...[
                  pw.SizedBox(height: 10),
                  pw.Text('Skills',
                      style: pw.TextStyle(
                          fontSize: 18, fontWeight: pw.FontWeight.bold)),
                  pw.Wrap(
                    spacing: 5,
                    runSpacing: 5,
                    children: skills
                        .map((skill) => pw.Container(
                              padding: const pw.EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 3),
                              decoration: pw.BoxDecoration(
                                color: PdfColors.grey100,
                                borderRadius: pw.BorderRadius.circular(4),
                              ),
                              child: pw.Text(skill),
                            ))
                        .toList(),
                  )
                ]
              ],
            ),
          );
        },
      ),
    );

    await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf.save());
  }

  // ✅ Preview resume functionality
  void previewResume() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (_, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.all(16),
                    height: 5,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Resume Preview',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(Icons.close, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Name
                            if (nameController.text.isNotEmpty)
                              Text(
                                nameController.text,
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[800],
                                ),
                              ),
                            SizedBox(height: 5),
                            // Contact Info
                            if (emailController.text.isNotEmpty ||
                                phoneController.text.isNotEmpty)
                              Text(
                                '${emailController.text}${emailController.text.isNotEmpty && phoneController.text.isNotEmpty ? ' • ' : ''}${phoneController.text}',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                            Divider(
                              thickness: 1,
                              color: Colors.grey[300],
                              height: 20,
                            ),
                            SizedBox(height: 10),

                            // Education
                            if (educationController.text.isNotEmpty) ...[
                              Text(
                                'Education',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[800],
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                educationController.text,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[700],
                                ),
                              ),
                              SizedBox(height: 15),
                            ],

                            // Experience
                            if (experiences.isNotEmpty) ...[
                              Text(
                                'Experience',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[800],
                                ),
                              ),
                              SizedBox(height: 5),
                              ...experiences.map((exp) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('• ',
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.grey[700])),
                                        Expanded(
                                          child: Text(
                                            exp,
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.grey[700],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )),
                              SizedBox(height: 15),
                            ],

                            // Projects
                            if (projects.isNotEmpty) ...[
                              Text(
                                'Projects',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[800],
                                ),
                              ),
                              SizedBox(height: 5),
                              ...projects.map((project) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('• ',
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.grey[700])),
                                        Expanded(
                                          child: Text(
                                            project,
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.grey[700],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )),
                              SizedBox(height: 15),
                            ],

                            // Skills
                            if (skills.isNotEmpty) ...[
                              Text(
                                'Skills',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[800],
                                ),
                              ),
                              SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: skills
                                    .map((skill) => Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: Colors.grey[100],
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            border: Border.all(
                                                color: Colors.grey[300]!),
                                          ),
                                          child: Text(
                                            skill,
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.grey[700],
                                            ),
                                          ),
                                        ))
                                    .toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget buildTextField(
      String label, IconData icon, TextEditingController controller,
      {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey[600]),
          prefixIcon: Icon(icon, color: Colors.grey[600]),
        ),
      ),
    );
  }

  Widget buildSkillsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Skills",
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold, color: Colors.grey[800])),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: skillInputController,
                decoration: InputDecoration(
                  labelText: "Enter a skill",
                  labelStyle: TextStyle(color: Colors.grey[600]),
                  prefixIcon: Icon(Icons.star, color: Colors.grey[600]),
                ),
                onSubmitted: (_) => addSkill(),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: addSkill,
              child: const Icon(Icons.add, color: Colors.white),
            )
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: skills
              .map((skill) => Chip(
                    label: Text(skill, style: TextStyle(color: Colors.grey[700])),
                    deleteIcon: const Icon(Icons.close),
                    onDeleted: () => removeSkill(skill),
                    backgroundColor: Colors.grey[100],
                    side: BorderSide(color: Colors.grey[300]!),
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget buildExperienceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Work Experience",
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold, color: Colors.grey[800])),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: experienceInputController,
                decoration: InputDecoration(
                  labelText: "Enter role, company, duration",
                  labelStyle: TextStyle(color: Colors.grey[600]),
                  prefixIcon: Icon(Icons.work, color: Colors.grey[600]),
                ),
                onSubmitted: (_) => addExperience(),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: addExperience,
              child: const Icon(Icons.add, color: Colors.white),
            )
          ],
        ),
        const SizedBox(height: 10),
        Column(
          children: experiences
              .map((exp) => ListTile(
                    tileColor: Colors.grey[100],
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.grey[300]!)),
                    leading: const Icon(Icons.work, color: Colors.grey),
                    title: Text(exp, style: TextStyle(color: Colors.grey[800])),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => removeExperience(exp),
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }

  // ✅ Projects section
  Widget buildProjectsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Projects",
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold, color: Colors.grey[800])),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: projectInputController,
                decoration: InputDecoration(
                  labelText: "Enter project name and description",
                  labelStyle: TextStyle(color: Colors.grey[600]),
                  prefixIcon: Icon(Icons.folder, color: Colors.grey[600]),
                ),
                onSubmitted: (_) => addProject(),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: addProject,
              child: const Icon(Icons.add, color: Colors.white),
            )
          ],
        ),
        const SizedBox(height: 10),
        Column(
          children: projects
              .map((project) => ListTile(
                    tileColor: Colors.grey[100],
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.grey[300]!)),
                    leading: const Icon(Icons.folder, color: Colors.grey),
                    title: Text(project, style: TextStyle(color: Colors.grey[800])),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => removeProject(project),
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Maker'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.grey[800],
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              shadowColor: Colors.black12,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text('Fill Your Details',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold, color: Colors.grey[800])),
                    const Divider(),
                    buildTextField('Full Name', Icons.person, nameController),
                    buildTextField('Email', Icons.email, emailController),
                    buildTextField('Phone Number', Icons.phone, phoneController),
                    buildTextField('Education', Icons.school, educationController,
                        maxLines: 3),
                    const SizedBox(height: 10),
                    buildExperienceSection(),
                    const SizedBox(height: 10),
                    buildProjectsSection(),
                    const SizedBox(height: 10),
                    buildSkillsSection(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // ✅ Preview button
            OutlinedButton.icon(
              onPressed: previewResume,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              icon: const Icon(Icons.visibility),
              label: const Text('Preview Resume'),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: generateResume,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('Generate Resume'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: saveResume,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    icon: const Icon(Icons.save),
                    label: const Text('Save'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: loadResume,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    icon: const Icon(Icons.download),
                    label: const Text('Load'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: clearAll,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.redAccent,
                side: const BorderSide(color: Colors.redAccent, width: 1.5),
                minimumSize: const Size(double.infinity, 50),
              ),
              icon: const Icon(Icons.delete),
              label: const Text('Clear All'),
            ),
          ],
        ),
      ),
    );
  }
}
