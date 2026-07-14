import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/services/resource_service.dart';
import '../../../core/services/storage_service.dart';

class ResourcesScreen extends StatefulWidget {
  final String lessonId;
  final String lessonTitle;

  const ResourcesScreen({
    super.key,
    required this.lessonId,
    required this.lessonTitle,
  });

  @override
  State<ResourcesScreen> createState() =>
      _ResourcesScreenState();
}

class _ResourcesScreenState
    extends State<ResourcesScreen> {
  List<Map<String, dynamic>> resources = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadResources();
  }

  Future<void> loadResources() async {
    try {
      final result =
          await ResourceService.instance
              .getResources(
        widget.lessonId,
      );

      if (!mounted) return;

      setState(() {
        resources = result;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Failed to load resources: $e',
          ),
        ),
      );
    }
  }

  Future<void> uploadFile() async {
    final result =
        await FilePicker.platform.pickFiles();

    if (result == null) return;

    final file =
        File(result.files.single.path!);

    final fileName =
        result.files.single.name;

    try {
      final url =
          await StorageService.instance
              .uploadLessonFile(
        file: file,
        fileName: fileName,
      );

      await ResourceService.instance
          .createResource(
        lessonId: widget.lessonId,
        title: fileName,
        fileUrl: url,
        fileType:
            fileName.split('.').last,
      );

      await loadResources();

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'File uploaded successfully',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Upload failed: $e',
          ),
        ),
      );
    }
  }

  Future<void> addResource() async {
    final titleController =
        TextEditingController();

    final urlController =
        TextEditingController();

    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            'Add Resource Link',
          ),
          content: Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              TextField(
                controller:
                    titleController,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Resource Title',
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              TextField(
                controller:
                    urlController,
                decoration:
                    const InputDecoration(
                  labelText: 'URL',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(
                context,
              ),
              child:
                  const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                try {
                  await ResourceService
                      .instance
                      .createResource(
                    lessonId:
                        widget.lessonId,
                    title:
                        titleController
                            .text
                            .trim(),
                    fileUrl:
                        urlController
                            .text
                            .trim(),
                    fileType:
                        'link',
                  );

                  if (!mounted) {
                    return;
                  }

                  Navigator.pop(
                    context,
                  );

                  await loadResources();

                  if (!mounted) {
                    return;
                  }

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Resource added',
                      ),
                    ),
                  );
                } catch (e) {
                  if (!mounted) {
                    return;
                  }

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Failed: $e',
                      ),
                    ),
                  );
                }
              },
              child:
                  const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> openResource(
    String url,
  ) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode:
            LaunchMode.externalApplication,
      );
    }
  }

  IconData getFileIcon(
    String? fileType,
  ) {
    switch (
        fileType?.toLowerCase()) {
      case 'pdf':
        return Icons.picture_as_pdf;

      case 'png':
      case 'jpg':
      case 'jpeg':
        return Icons.image;

      case 'doc':
      case 'docx':
        return Icons.description;

      case 'ppt':
      case 'pptx':
        return Icons.slideshow;

      case 'link':
        return Icons.link;

      default:
        return Icons.attach_file;
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.lessonTitle} Resources',
        ),
      ),
      floatingActionButton:
          Column(
        mainAxisSize:
            MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'upload',
            onPressed: uploadFile,
            child: const Icon(
              Icons.upload_file,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          FloatingActionButton(
            heroTag: 'link',
            onPressed: addResource,
            child:
                const Icon(Icons.add),
          ),
        ],
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : resources.isEmpty
              ? const Center(
                  child: Text(
                    'No resources uploaded yet.\nUse the buttons below to add resources.',
                    textAlign:
                        TextAlign.center,
                  ),
                )
              : RefreshIndicator(
                  onRefresh:
                      loadResources,
                  child:
                      ListView.builder(
                    itemCount:
                        resources.length,
                    itemBuilder:
                        (
                          context,
                          index,
                        ) {
                      final item =
                          resources[
                              index];

                      return Card(
                        margin:
                            const EdgeInsets.symmetric(
                          horizontal:
                              12,
                          vertical: 6,
                        ),
                        child:
                            ListTile(
                          leading:
                              Icon(
                            getFileIcon(
                              item[
                                  'file_type'],
                            ),
                          ),
                          title: Text(
                            item['title'] ??
                                '',
                          ),
                          subtitle:
                              Text(
                            item['file_type'] ??
                                'resource',
                          ),
                          trailing:
                              const Icon(
                            Icons
                                .open_in_new,
                          ),
                          onTap: () {
                            openResource(
                              item[
                                  'file_url'],
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}