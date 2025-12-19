import 'package:flutter/material.dart';
import 'chat_screen.dart';
import 'panned_container.dart';


class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  // Список контактов, где каждый контакт представлен в виде Map (ключ-значение).
  // 'name' — имя контакта, 'avatar' — путь к изображению аватара.
  final List<Map<String, String>> contacts = const [
    {'name': 'Андрей', 'avatar': 'assets/avatar1.png'},
    {'name': 'Валерий', 'avatar': 'assets/avatar2.png'},
    {'name': 'Виктория', 'avatar': 'assets/avatar3.png'},
    {'name': 'Глеб', 'avatar': 'assets/avatar4.png'},
    {'name': 'Гульмира', 'avatar': 'assets/avatar5.png'},
    {'name': 'Дария', 'avatar': 'assets/avatar6.png'},
    {'name': 'Даниил', 'avatar': 'assets/avatar7.png'},
    {'name': 'Дмитрий', 'avatar': 'assets/avatar8.png'},
    {'name': 'Евгений', 'avatar': 'assets/avatar9.png'},
    {'name': 'Елена', 'avatar': 'assets/avatar10.png'},
    {'name': 'Жанна', 'avatar': 'assets/avatar11.png'},
    {'name': 'Игорь', 'avatar': 'assets/avatar12.png'},
    {'name': 'Инна', 'avatar': 'assets/avatar13.png'},
    {'name': 'Константин', 'avatar': 'assets/avatar14.png'},
    {'name': 'Ксения', 'avatar': 'assets/avatar15.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Основной каркас экрана с AppBar и телом.
      appBar: AppBar(title: const Text('Контакты')), // Верхняя панель с заголовком "Контакты".
      body: ListView.builder( // Виджет для создания списка с прокруткой.
        itemCount: contacts.length, // Количество элементов в списке равно количеству контактов.
        itemBuilder: (context, index) { // Функция для построения каждого элемента списка.
          final contact = contacts[index]; // Получаем текущий контакт из списка.

          return GestureDetector( // Виджет, который делает элемент списка кликабельным.
            onTap: () { // Действие при нажатии на контакт.
              Navigator.push( // Переход на экран чата.
                context,
                MaterialPageRoute(
                  builder: (context) => ChatScreen(), // Открытие экрана чата (пока без передачи имени).
                ),
              );
            },
            child: PannedContainer( // Кастомный контейнер с отступами и стилями.
              child: Row( // Виджет для размещения элементов в ряд.
                children: [
                  CircleAvatar( // Виджет для отображения круглого изображения (аватара).
                    backgroundImage: AssetImage(contact['avatar']!), // Загружаем картинку контакта.
                    radius: 30, // Радиус аватара (размер).
                  ),
                  const SizedBox(width: 20), // Отступ между аватаром и именем.
                  Text( // Отображение имени контакта.
                    contact['name']!, // Берем имя из списка контактов.
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold), // Стиль текста (размер и жирность).
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
