import 'package:flutter/material.dart';

class UserMessage extends StatelessWidget {
  final String text;

  const UserMessage({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row( // Размещаем содержимое в строку.
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          padding: EdgeInsets.all(10), // Внутренний отступ 10 пикселей.
          margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10), // Внешние отступы сверху/снизу 5 пикселей, слева/справа 10 пикселей.
          constraints: BoxConstraints(maxWidth: 250), // Ограничиваем ширину сообщения 250 пикселями.
          decoration: BoxDecoration( // Стиль контейнера.
            color: Colors.red, // Красный фон для сообщений пользователя.
            borderRadius: BorderRadius.circular(12), // Скругляем углы на 12 пикселей.
            boxShadow: [
              BoxShadow(color: Colors.black26, blurRadius: 3), // Добавляем тень.
            ],
          ),
          child: Text(text, style: TextStyle(color: Colors.white)), // Выводим текст сообщения белым цветом.
        ),
      ],
    );
  }
}


class ContactMessage extends StatelessWidget {
  final String text; // Переменная для хранения текста сообщения.

  const ContactMessage({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row( // Размещаем содержимое в строку.
      mainAxisAlignment: MainAxisAlignment.start, // Выравниваем элементы влево.
      children: [
        Container( // Контейнер для сообщения.
          padding: EdgeInsets.all(10), // Внутренний отступ 10 пикселей.
          margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10), // Внешние отступы сверху/снизу 5 пикселей, слева/справа 10 пикселей.
          constraints: BoxConstraints(maxWidth: 250), // Ограничиваем ширину сообщения 250 пикселями.
          decoration: BoxDecoration( // Стиль контейнера.
            color: Colors.grey[300], // Светло-серый фон для сообщений контакта.
            borderRadius: BorderRadius.circular(12), // Скругляем углы на 12 пикселей.
            boxShadow: [
              BoxShadow(color: Colors.black26, blurRadius: 3), // Добавляем тень.
            ],
          ),
          child: Text(text, style: TextStyle(color: Colors.black)), // Выводим текст сообщения черным цветом.
        ),
      ],
    );
  }
}