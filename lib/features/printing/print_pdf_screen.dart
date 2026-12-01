import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';


class PrintPdfScreen extends StatefulWidget {
  const PrintPdfScreen({super.key});

  @override
  State<PrintPdfScreen> createState() => _PrintPdfScreenState();
}

class _PrintPdfScreenState extends State<PrintPdfScreen> {
  File? _selectedFile;
  PdfControllerPinch? _pdfController;

  String _colorMode = 'Color';
  String _sideMode = 'Single-sided';
  String _pageRange = 'All pages';

  final TextEditingController _customPagesController =
      TextEditingController();

  bool _isLoading = false;

  bool get _isArabic =>
      Localizations.localeOf(context).languageCode == 'ar';

  String t(String ar, String en) => _isArabic ? ar : en;

  @override
  void dispose() {
    _pdfController?.dispose();
    _customPagesController.dispose();
    super.dispose();
  }

  Future<void> _pickPdf() async {
    final files = await FilePicker.pickFiles(
  type: FileType.custom,
  allowedExtensions: ['pdf'],
);

    if (files == null || files.single.path == null) return;

    final file = File(files.single.path!);

    try {
      final document = await PdfDocument.openFile(file.path);
      final pageCount = document.pagesCount;
      await document.close();

      _pdfController?.dispose();

      setState(() {
        _selectedFile = file;
        _pdfController = PdfControllerPinch(
          document: PdfDocument.openFile(file.path),
        );
        _pageRange = 'All pages';
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            t('تم اختيار الملف بنجاح - عدد الصفحات: $pageCount',
              'PDF selected successfully - Pages: $pageCount'),
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            t('تعذر فتح ملف PDF. تأكد أن الملف سليم.',
              'Could not open this PDF file. Please check the file.'),
          ),
        ),
      );
    }
  }

  void _showPreview() {
    if (_selectedFile == null || _pdfController == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _PdfPreviewScreen(
          fileName: _selectedFile!.path.split(Platform.pathSeparator).last,
          controller: _pdfController!,
        ),
      ),
    );
  }

  void _submitRequest() {
    if (_selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t('اختر ملف PDF أولًا', 'Please select a PDF file first')),
        ),
      );
      return;
    }

    if (_pageRange == 'Custom pages' &&
        _customPagesController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t('أدخل أرقام الصفحات', 'Enter the page numbers')),
        ),
      );
      return;
    }

    final requestNumber = DateTime.now().millisecondsSinceEpoch
        .toString()
        .substring(5);

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.check_circle_outline, color: Colors.green, size: 42),
        title: Text(t('تم تجهيز الطلب', 'Request prepared')),
        content: Text(
          t(
            'رقم الطلب التجريبي: $requestNumber\n'
            'لم يتم إرسال الملف إلى المطبعة أو خصم أي مبلغ. سيتم تفعيل ذلك بعد ربط النظام بالجامعة.',
            'Demo request number: $requestNumber\n'
            'The file was not sent to a printer and no money was charged. This will be enabled after university backend integration.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context);
            },
            child: Text(t('حسنًا', 'Done')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fileName = _selectedFile == null
        ? null
        : _selectedFile!.path.split(Platform.pathSeparator).last;

    return Scaffold(
      appBar: AppBar(
        title: Text(t('طباعة ملف PDF', 'Print PDF')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t('ارفع ملفك وخصص إعدادات الطباعة',
                'Upload your file and customize print settings'),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // اختيار الملف
            InkWell(
              onTap: _isLoading ? null : _pickPdf,
              borderRadius: BorderRadius.circular(18),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.picture_as_pdf_outlined,
                      size: 46,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      fileName ?? t('اضغط لاختيار ملف PDF', 'Tap to choose a PDF file'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      t('الملفات بصيغة PDF فقط', 'PDF files only'),
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _pickPdf,
                      icon: const Icon(Icons.upload_file),
                      label: Text(t('اختيار ملف', 'Choose file')),
                    ),
                  ],
                ),
              ),
            ),

            if (_selectedFile != null) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _showPreview,
                  icon: const Icon(Icons.visibility_outlined),
                  label: Text(t('معاينة ملف PDF', 'Preview PDF')),
                ),
              ),
            ],

            const SizedBox(height: 26),
            Text(
              t('إعدادات الطباعة', 'Print settings'),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            _buildDropdown(
              title: t('نوع الطباعة', 'Print color'),
              value: _colorMode,
              items: const ['Color', 'Black & White'],
              labels: [
                t('ملون', 'Color'),
                t('أبيض وأسود', 'Black & White'),
              ],
              onChanged: (value) => setState(() => _colorMode = value),
            ),
            const SizedBox(height: 12),

            _buildDropdown(
              title: t('وجهي الطباعة', 'Print sides'),
              value: _sideMode,
              items: const ['Single-sided', 'Double-sided'],
              labels: [
                t('وجه واحد', 'Single-sided'),
                t('وجهان', 'Double-sided'),
              ],
              onChanged: (value) => setState(() => _sideMode = value),
            ),
            const SizedBox(height: 12),

            _buildDropdown(
              title: t('نطاق الصفحات', 'Page range'),
              value: _pageRange,
              items: const ['All pages', 'Custom pages'],
              labels: [
                t('كل الصفحات', 'All pages'),
                t('صفحات محددة', 'Custom pages'),
              ],
              onChanged: (value) => setState(() => _pageRange = value),
            ),

            if (_pageRange == 'Custom pages') ...[
              const SizedBox(height: 12),
              TextField(
                controller: _customPagesController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: t('أرقام الصفحات', 'Page numbers'),
                  hintText: 'مثال: 1-3, 5, 8',
                  border: const OutlineInputBorder(),
                ),
              ),
            ],

            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      t(
                        'حجم الورق A4 وعدد النسخ نسخة واحدة. السعر النهائي تحدده الجامعة.',
                        'Paper size is A4 and copies are fixed to one. Final pricing is set by the university.',
                      ),
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                onPressed: _submitRequest,
                icon: const Icon(Icons.print_outlined),
                label: Text(t('تأكيد طلب الطباعة', 'Confirm print request')),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String title,
    required String value,
    required List<String> items,
    required List<String> labels,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 7),
        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
          items: List.generate(
            items.length,
            (index) => DropdownMenuItem(
              value: items[index],
              child: Text(labels[index]),
            ),
          ),
          onChanged: (newValue) {
            if (newValue != null) onChanged(newValue);
          },
        ),
      ],
    );
  }
}

class _PdfPreviewScreen extends StatelessWidget {
  final String fileName;
  final PdfControllerPinch controller;

  const _PdfPreviewScreen({
    required this.fileName,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(fileName)),
      body: PdfViewPinch(controller: controller),
    );
  }
}