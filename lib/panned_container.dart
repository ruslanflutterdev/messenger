import 'package:flutter/material.dart';

class PannedContainer extends StatelessWidget {

  final Widget child; // Определение переменной child, которая будет содержать вложенный виджет.

  const PannedContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container( // Используется Container для стилизации и размещения child.
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16), // Внешние отступы: 8 пикселей сверху и снизу, 16 пикселей слева и справа.
      padding: const EdgeInsets.all(12), // Внутренние отступы: 12 пикселей со всех сторон.
      decoration: BoxDecoration( // Задаем стиль контейнера.
        color: Colors.blueAccent.shade100, // Устанавливаем светло-голубой цвет фона.
        borderRadius: BorderRadius.circular(12), // Закругляем углы контейнера на 12 пикселей.
        border: Border.all(color: Colors.blue, width: 2), // Добавляем синюю границу толщиной 2 пикселя.
      ),
      child: child, // Вставляем переданный дочерний виджет внутрь контейнера.
    );
  }
}