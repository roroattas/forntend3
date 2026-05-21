import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:university_app/core/theme/app_theme.dart';
import 'package:university_app/features/requests/widgets/form_inputs.dart';

class GradesScreen extends StatefulWidget {
  const GradesScreen({super.key});

  @override
  State<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends State<GradesScreen> {
  String? _selectedLevel;
  String? _selectedSemester;

  final List<String> _levels = [
    'المستوى الأول', 'المستوى الثاني', 'المستوى الثالث', 'المستوى الرابع',
    'المستوى الخامس', 'المستوى السادس', 'المستوى السابع', 'المستوى الثامن'
  ];

  final List<String> _semesters = [
    'الفصل الأول', 'الفصل الثاني'
  ];

  final List<Map<String, String>> _allGrades = [
    {
      'course': 'مقدمة في البرمجة',
      'semester': 'الفصل الأول',
      'coursework': '15',
      'midterm': '20',
      'final': '45',
      'control': '80',
      'compassion': '0',
      'firstRoundStatus': 'ناجح',
      'retakeExam': '-',
      'retakeStatus': '-',
      'retakeYear': '-',
      'gpa': '4.00',
      'grade': 'A+',
    },
    {
      'course': 'تفاضل وتكامل 1',
      'semester': 'الفصل الأول',
      'coursework': '12',
      'midterm': '18',
      'final': '40',
      'control': '70',
      'compassion': '2',
      'firstRoundStatus': 'ناجح',
      'retakeExam': '-',
      'retakeStatus': '-',
      'retakeYear': '-',
      'gpa': '3.00',
      'grade': 'B',
    },
    {
      'course': 'لغة إنجليزية 1',
      'semester': 'الفصل الثاني',
      'coursework': '14',
      'midterm': '19',
      'final': '42',
      'control': '75',
      'compassion': '0',
      'firstRoundStatus': 'ناجح',
      'retakeExam': '-',
      'retakeStatus': '-',
      'retakeYear': '-',
      'gpa': '3.50',
      'grade': 'A',
    },
    {
      'course': 'فيزياء عامة 1',
      'semester': 'الفصل الثاني',
      'coursework': '10',
      'midterm': '15',
      'final': '35',
      'control': '60',
      'compassion': '3',
      'firstRoundStatus': 'راسب',
      'retakeExam': '55',
      'retakeStatus': 'ناجح',
      'retakeYear': '2024',
      'gpa': '2.00',
      'grade': 'C',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bool isReady = _selectedLevel != null && _selectedSemester != null;
    final displayedGrades = isReady
        ? _allGrades.where((g) => g['semester'] == _selectedSemester).toList()
        : <Map<String, String>>[];

    return Scaffold(
      appBar: AppBar(title: const Text('كشف الدرجات')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Student Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'نورة أحمد',
                        style: GoogleFonts.almarai(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '20241010',
                        style: GoogleFonts.almarai(
                          color: AppTheme.goldAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'المعدل التراكمي (GPA): 3.65',
                      style: GoogleFonts.almarai(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Filters
            Row(
              children: [
                Expanded(
                  child: DropdownField(
                    label: 'المستوى',
                    items: _levels,
                    value: _selectedLevel,
                    onChanged: (val) => setState(() => _selectedLevel = val),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownField(
                    label: 'الفصل الدراسي',
                    items: _semesters,
                    value: _selectedSemester,
                    onChanged: (val) => setState(() => _selectedSemester = val),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            if (isReady) ...[
              if (displayedGrades.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Text('لا توجد درجات متوفرة لهذا الفصل'),
                  ),
                )
              else
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).dividerColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowColor: WidgetStateProperty.all(
                          Theme.of(context).colorScheme.surface,
                        ),
                        columns: const [
                          DataColumn(label: Text('اسم المقرر',       style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('الأعمال الدراسية', style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('امتحان نصفي',      style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('امتحان نهائي',     style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('درجة الكنترول',    style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('درجة الرأفة',      style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('حالة دور أول',     style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('دور الإعادة',      style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('حالة الإعادة',     style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('سنة الإعادة',      style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('المعدل',           style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text('التقدير',          style: TextStyle(fontWeight: FontWeight.bold))),
                        ],
                        rows: displayedGrades.map((course) {
                          return DataRow(
                            cells: [
                              DataCell(SizedBox(
                                width: 130,
                                child: Text(course['course']!, overflow: TextOverflow.ellipsis),
                              )),
                              DataCell(Text(course['coursework']!)),
                              DataCell(Text(course['midterm']!)),
                              DataCell(Text(course['final']!)),
                              DataCell(Text(course['control']!)),
                              DataCell(Text(course['compassion']!)),
                              DataCell(_statusChip(course['firstRoundStatus']!)),
                              DataCell(Text(course['retakeExam']!)),
                              DataCell(Text(course['retakeStatus']!)),
                              DataCell(Text(course['retakeYear']!)),
                              DataCell(Text(course['gpa']!)),
                              DataCell(_gradeChip(course['grade']!)),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
            ] else
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: Text(
                    'يرجى اختيار المستوى والفصل الدراسي لعرض الدرجات',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _statusChip(String status) {
    final isPass = status == 'ناجح';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: (isPass ? Colors.green : Colors.red).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: isPass ? Colors.green[700] : Colors.red[700],
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _gradeChip(String grade) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _gradeColor(grade).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        grade,
        style: TextStyle(
          color: _gradeColor(grade),
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
    );
  }

  Color _gradeColor(String grade) {
    switch (grade) {
      case 'A+': return Colors.green[800]!;
      case 'A':  return Colors.green[600]!;
      case 'B+': return Colors.blue[700]!;
      case 'B':  return Colors.blue[500]!;
      case 'C+': return Colors.orange[700]!;
      case 'C':  return Colors.orange[500]!;
      case 'D':  return Colors.deepOrange[600]!;
      default:   return Colors.red[700]!;
    }
  }
}
