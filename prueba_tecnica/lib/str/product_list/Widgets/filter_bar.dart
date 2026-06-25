import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:prueba_tecnica/str/product_list/Controller/product_list_controller.dart';

class FilterBar extends StatelessWidget {
  final ProductListController controller;
  const FilterBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      color: Colors.grey[100],
      child: Column(
        children: [
          // Buscador
          TextField(
            decoration: const InputDecoration(
              hintText: 'Buscar descripción o EAN...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
            ),
            onChanged: controller.setSearch,
          ),
          const SizedBox(height: 8),

          // Fila de Categoría y Subcategoría
          Row(
            children: [
              Expanded(
                child: Obx(
                  () => _buildDropdown(
                    hint: 'Categoría',
                    items:
                        controller.categories
                            .map((c) => c.description)
                            .toList(),
                    values: controller.categories.map((c) => c.code).toList(),
                    selectedValue: controller.selectedCategoryCode.value,
                    onChanged: (val) => controller.setCategory(val ?? ''),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Obx(
                  () => _buildDropdown(
                    hint: 'Subcategoría',
                    // Filtramos las subcategorías basándonos en la categoría seleccionada
                    items:
                        controller
                            .getFilteredSubcategories()
                            .map((s) => s.description)
                            .toList(),
                    values:
                        controller
                            .getFilteredSubcategories()
                            .map((s) => s.code)
                            .toList(),
                    selectedValue: controller.selectedSubcategoryCode.value,
                    onChanged: (val) => controller.setSubcategory(val ?? ''),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Filtro de Marca
          Obx(
            () => _buildDropdown(
              hint: 'Marca',
              items: controller.availableBrands,
              values: controller.availableBrands,
              selectedValue: controller.selectedBrand.value,
              onChanged: (val) => controller.setBrand(val ?? ''),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required String hint,
    required List<String> items,
    required List<String> values,
    required String selectedValue,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value:
          selectedValue.isEmpty
              ? null
              : selectedValue, // Clave para que se vea el seleccionado
      isExpanded: true,
      decoration: InputDecoration(
        labelText: hint,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      ),
      items:
          items.asMap().entries.map((entry) {
            return DropdownMenuItem<String>(
              value: values[entry.key],
              child: Text(entry.value, overflow: TextOverflow.ellipsis),
            );
          }).toList(),
      onChanged: onChanged,
    );
  }
}
