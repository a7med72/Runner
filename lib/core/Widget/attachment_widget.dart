import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:runnerapp/core/Localization/extension_locale.dart';
import 'package:runnerapp/core/Thems/Spacing/spacing_extension.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';
import 'package:runnerapp/core/Thems/Typography/styles.dart';

class AttachmentWidget extends StatefulWidget {
  final String label;
  final List<File> attachments;
  final Function(List<File>) onAttachmentsChanged;
  final int? maxFiles;

  const AttachmentWidget({
    super.key,
    required this.label,
    required this.attachments,
    required this.onAttachmentsChanged,
    this.maxFiles,
  });

  @override
  State<AttachmentWidget> createState() => _AttachmentWidgetState();
}

class _AttachmentWidgetState extends State<AttachmentWidget> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _showImageSourceDialog() async {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: Text(context.tr('take_photo')),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text(context.tr('select_image')),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(context.tr('select_multiple_images')),
                onTap: () {
                  Navigator.pop(context);
                  _pickMultipleImages();
                },
              ),
              ListTile(
                leading: const Icon(Icons.cancel),
                title: Text(context.tr('cancel')),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        // Check if adding this file would exceed maxFiles limit
        if (widget.maxFiles != null &&
            widget.attachments.length >= widget.maxFiles!) {
          _showMaxFilesReachedSnackbar();
          return;
        }

        final List<File> updatedAttachments = [
          ...widget.attachments,
          File(image.path),
        ];
        widget.onAttachmentsChanged(updatedAttachments);
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
      _showErrorSnackbar('Error picking image: $e');
    }
  }

  Future<void> _pickMultipleImages() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage(
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (images.isNotEmpty) {
        final List<File> newFiles = images
            .map((xFile) => File(xFile.path))
            .toList();

        // Check maxFiles limit
        if (widget.maxFiles != null) {
          final int availableSlots =
              widget.maxFiles! - widget.attachments.length;

          if (availableSlots <= 0) {
            _showMaxFilesReachedSnackbar();
            return;
          }

          if (newFiles.length > availableSlots) {
            // Only take the allowed number of files
            final List<File> allowedFiles = newFiles
                .take(availableSlots)
                .toList();
            final List<File> updatedAttachments = [
              ...widget.attachments,
              ...allowedFiles,
            ];
            widget.onAttachmentsChanged(updatedAttachments);

            _showPartialImportSnackbar(allowedFiles.length, newFiles.length);
            return;
          }
        }

        // All files can be added
        final List<File> updatedAttachments = [
          ...widget.attachments,
          ...newFiles,
        ];
        widget.onAttachmentsChanged(updatedAttachments);

        debugPrint('✅ Added ${newFiles.length} images');
        _showSuccessSnackbar('Added ${newFiles.length} images');
      }
    } catch (e) {
      debugPrint('Error picking multiple images: $e');
      _showErrorSnackbar('Error picking images: $e');
    }
  }

  void _showMaxFilesReachedSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Maximum ${widget.maxFiles} files allowed'),
        backgroundColor: Colors.orange,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showPartialImportSnackbar(int imported, int total) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Added $imported of $total images (max ${widget.maxFiles} files allowed)',
        ),
        backgroundColor: Colors.orange,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _removeAttachment(int index) {
    final List<File> updatedAttachments = [...widget.attachments];
    updatedAttachments.removeAt(index);
    widget.onAttachmentsChanged(updatedAttachments);
  }

  @override
  Widget build(BuildContext context) {
    final canAddMore =
        widget.maxFiles == null || widget.attachments.length < widget.maxFiles!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            widget.label,
            style: TextStyles.bodyRegularSmall.copyWith(
              color: context.extraColors.text,
            ),
          ),
        ),
        const SizedBox(height: 6),
        if (widget.attachments.isEmpty && canAddMore)
          InkWell(
            onTap: _showImageSourceDialog,
            borderRadius: 10.radius,
            child: Container(
              width: double.infinity,
              padding: 20.verticalPadding + 12.horizontalPadding,
              decoration: BoxDecoration(
                border: Border.all(
                  color: context.extraColors.borderColor,
                  width: 1,
                ),
                borderRadius: 10.radius,
                color: context.colors.surface,
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 40,
                    color: context.extraColors.borderColor,
                  ),
                  8.vh,
                  Text(
                    context.tr('add_attachment'),
                    style: TextStyles.bodyRegularMedium.copyWith(
                      color: context.extraColors.borderColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (widget.attachments.isNotEmpty)
          Container(
            padding: 12.allPadding,
            decoration: BoxDecoration(
              border: Border.all(
                color: context.extraColors.borderColor,
                width: 1,
              ),
              borderRadius: 10.radius,
              color: context.colors.surface,
            ),
            child: Column(
              children: [
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: widget.attachments.length + (canAddMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == widget.attachments.length && canAddMore) {
                      return InkWell(
                        onTap: _showImageSourceDialog,
                        borderRadius: 8.radius,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: context.extraColors.borderColor,
                              width: 1,
                            ),
                            borderRadius: 8.radius,
                          ),
                          child: Icon(
                            Icons.add,
                            color: context.extraColors.borderColor,
                          ),
                        ),
                      );
                    }

                    final file = widget.attachments[index];
                    return Stack(
                      children: [
                        ClipRRect(
                          borderRadius: 8.radius,
                          child: Image.file(
                            file,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                        Positioned(
                          top: 4,
                          right: 4,
                          child: InkWell(
                            onTap: () => _removeAttachment(index),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
      ],
    );
  }
}
