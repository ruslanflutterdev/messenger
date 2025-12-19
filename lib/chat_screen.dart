import 'package:flutter/material.dart';
import 'message_widget.dart';


class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  ChatScreenState createState() => ChatScreenState(); // Создание состояния для ChatScreen.
}


class ChatScreenState extends State<ChatScreen> {
  // Список сообщений в чате, каждое сообщение представлено в виде Map:
  // 'text' — текст сообщения, 'isUser' — флаг, определяющий, чье это сообщение (пользователя или собеседника).
  final List<Map<String, dynamic>> messages = [
    {'text': 'Привет!', 'isUser': false},
    {'text': 'Как дела?', 'isUser': false},
    {'text': 'Привет!', 'isUser': true},
    {'text': 'Все отлично!', 'isUser': true},
    {'text': 'Сам как?', 'isUser': true},
    {'text': 'Лучше всех!', 'isUser': false},
    {'text': 'Что нового?', 'isUser': true},
    {'text': 'Все без изменений!', 'isUser': false},
    {'text': 'Семья, работа, учеба!', 'isUser': false},
    {'text': 'У тебя, что нового?', 'isUser': false},
    {'text': 'Да вот, руку сломал', 'isUser': true},
    {'text': 'Как так получилось?', 'isUser': false},
    {'text': 'На выходных на коньках решил покататься, не удачно получилось(', 'isUser': true},
    {'text': 'В больнице вроде все нормально сделали, иду на поправку', 'isUser': true},
    {'text': 'Ок', 'isUser': false},
    {'text': 'Если что нужно будет, пиши', 'isUser': false},
  ];

  // Метод для отправки сообщения.
  void _sendMessage(String text) {
    if (text.trim().isNotEmpty) { // Проверяем, чтобы сообщение не было пустым.
      setState(() { // Обновляем состояние экрана.
        messages.add({'text': text, 'isUser': true}); // Добавляем сообщение от пользователя в список.
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Основная структура экрана.
      appBar: AppBar(title: const Text('Чат')), // Верхняя панель с заголовком "Чат".
      body: Column( // Размещаем элементы в столбец.
        children: [
          Expanded( // Расширяем список сообщений, чтобы он занимал все доступное пространство.
            child: ListView.builder( // Виджет для создания списка сообщений с прокруткой.
              itemCount: messages.length, // Количество элементов в списке равно количеству сообщений.
              itemBuilder: (context, index) { // Функция для построения каждого сообщения.
                final message = messages[index]; // Получаем текущее сообщение.

                return message['isUser'] // Проверяем, чье сообщение.
                    ? UserMessage(text: message['text']) // Если пользователя — отображаем справа.
                    : ContactMessage(text: message['text']); // Если собеседника — отображаем слева.
              },
            ),
          ),
          MessageInputField(onSend: _sendMessage), // Поле ввода сообщения и кнопка отправки.
        ],
      ),
    );
  }
}

// Виджет поля ввода сообщения.
class MessageInputField extends StatefulWidget {
  final Function(String) onSend; // Функция, вызываемая при отправке сообщения.

  const MessageInputField({super.key, required this.onSend}); // Конструктор с параметром onSend.

  @override
  MessageInputFieldState createState() => MessageInputFieldState(); // Создание состояния для поля ввода.
}

// Состояние для MessageInputField.
class MessageInputFieldState extends State<MessageInputField> {
  final TextEditingController _controller = TextEditingController(); // Контроллер для работы с текстовым полем.

  // Метод обработки отправки сообщения.
  void _handleSend() {
    if (_controller.text.trim().isNotEmpty) { // Проверяем, что поле не пустое.
      widget.onSend(_controller.text); // Вызываем функцию отправки.
      _controller.clear(); // Очищаем поле ввода после отправки.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container( // Контейнер для стилизации ввода.
      padding: const EdgeInsets.all(8), // Отступы внутри контейнера.
      child: Row( // Располагаем элементы в строку.
        children: [
          Expanded( // Поле ввода занимает все доступное пространство.
            child: TextField( // Текстовое поле для ввода сообщения.
              controller: _controller, // Подключаем контроллер.
              decoration: const InputDecoration( // Стилизация поля ввода.
                hintText: 'Введите сообщение...', // Подсказка внутри поля.
                border: OutlineInputBorder(), // Граница вокруг поля ввода.
              ),
            ),
          ),
          IconButton( // Кнопка отправки сообщения.
            icon: const Icon(Icons.send), // Иконка "отправить".
            onPressed: _handleSend, // Вызываем метод _handleSend при нажатии.
          ),
        ],
      ),
    );
  }
}