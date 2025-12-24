import 'package:flutter/material.dart';

class ConverterPage extends StatefulWidget {
  final String type;

  const ConverterPage({super.key, required this.type});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  List<String> units = [];
  String from = "";
  String to = "";

  String input = "";
  String resultText = "0";

  @override
  void initState() {
    super.initState();

    if (widget.type == "Длина") {
      units = ["Метр", "Километр", "Сантиметр", "Акр", "Аршин", "Дюйм"];
    } else if (widget.type == "Температура") {
      units = ["Цельсий", "Фаренгейт", "Кельвин"];
    } else if (widget.type == "Масса") {
      units = ["Килограмм", "Грамм", "Тонна", "Центнер"];
    } else if (widget.type == "Площадь") {
      units = ["Кв. метр", "Гектар", "Кв. километр"];
    } else if (widget.type == "Валюта") {
      units = ["RUB", "USD", "EUR", "KZT", "JPY"];
    } else if (widget.type == "Система счисления") {
      units = ["Десятичная", "Двоичная", "Шестнадцатеричная"];
    }

    if (units.isNotEmpty) {
      from = units[0];
      if (units.length > 1) {
        to = units[1];
      } else {
        to = units[0];
      }
    }
  }

  // я подозреваю конвертацию можно было сделать как-то поинтереснее...
  double _convertNumber(double value, String from, String to) {
    if (widget.type == "Длина") {
      double inMeters = value;

      if (from == "Километр") {
        inMeters = value * 1000.0;
      } else if (from == "Сантиметр") {
        inMeters = value / 100.0;
      } else if (from == "Аршин") {
        inMeters = value * 0.71;
      } else if (from == "Дюйм") {
        inMeters = value * 0.0254;
      }

      if (to == "Метр") {
        return inMeters;
      } else if (to == "Километр") {
        return inMeters / 1000.0;
      } else if (to == "Сантиметр") {
        return inMeters * 100.0;
      } else if (to == "Аршин") {
        return inMeters / 0.71;
      } else if (to == "Дюйм") {
        return inMeters / 0.0254;
      }
    }

    if (widget.type == "Температура") {
      double c = value;
      if (from == "Фаренгейт") {
        c = (value - 32) * 5 / 9;
      } else if (from == "Кельвин") {
        c = value - 273.15;
      }

      if (to == "Цельсий") {
        return c;
      } else if (to == "Фаренгейт") {
        return c * 9 / 5 + 32;
      } else if (to == "Кельвин") {
        return c + 273.15;
      }
    }

    if (widget.type == "Масса") {
      double kg = value;
      if (from == "Грамм") {
        kg = value / 1000.0;
      } else if (from == "Тонна") {
        kg = value * 1000.0;
      } else if (from == "Центнер") {
        kg = value * 100.0;
      }

      if (to == "Килограмм") {
        return kg;
      } else if (to == "Грамм") {
        return kg * 1000.0;
      } else if (to == "Тонна") {
        return kg / 1000.0;
      } else if (to == "Центнер") {
        return kg / 100.0;
      }
    }

    if (widget.type == "Площадь") {
      double m2 = value;
      if (from == "Гектар") {
        m2 = value * 10000.0;
      } else if (from == "Кв. километр") {
        m2 = value * 1000000.0;
      }

      if (to == "Кв. метр") {
        return m2;
      } else if (to == "Гектар") {
        return m2 / 10000.0;
      } else if (to == "Кв. километр") {
        return m2 / 1000000.0;
      }
    }

    if (widget.type == "Валюта") {
      double rub = value;

      if (from == "USD") {
        rub = value * 78.44;
      } else if (from == "EUR") {
        rub = value * 92.47;
      } else if (from == "KZT") {
        rub = value * 0.154;
      } else if (from == "JPY") {
        rub = value * 0.502;
      } else if (from == "RUB") {
        rub = value;
      }

      if (to == "RUB") {
        return rub;
      } else if (to == "USD") {
        return rub / 78.44;
      } else if (to == "EUR") {
        return rub / 92.47;
      } else if (to == "KZT") {
        return rub / 0.154;
      } else if (to == "JPY") {
        return rub / 0.502;
      }
    }

    return value;
  }

  String _convertRadix(String text, String from, String to) {
    if (text.isEmpty) return "0";

    int baseFrom = 10;
    int baseTo = 10;

    if (from == "Двоичная") baseFrom = 2;
    if (from == "Шестнадцатеричная") baseFrom = 16;

    if (to == "Двоичная") baseTo = 2;
    if (to == "Шестнадцатеричная") baseTo = 16;

    try {
      int value = int.parse(text, radix: baseFrom);
      String res = value.toRadixString(baseTo);
      if (baseTo == 16) {
        res = res.toUpperCase();
      }
      return res;
    } catch (e) {
      return "Ошибка";
    }
  }

  void _convert() {
    if (widget.type == "Система счисления") {
      setState(() {
        resultText = _convertRadix(input, from, to);
      });
    } else {
      double? value = double.tryParse(input.replaceAll(",", "."));
      if (value == null) {
        setState(() {
          resultText = "0";
        });
        return;
      }
      double res = _convertNumber(value, from, to);
      setState(() {
        resultText = res.toStringAsFixed(4);
      });
    }
  }

  void _swapUnits() {
    setState(() {
      String temp = from;
      from = to;
      to = temp;
      _convert();
    });
  }

  void _onKey(String key) {
    setState(() {
      if (key == "C") {
        input = "";
        resultText = "0";
        return;
      }

      if (key == "DEL") {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
        _convert();
        return;
      }

      if (widget.type == "Система счисления") {
        if ("0123456789ABCDEF".contains(key)) {
          input += key;
          _convert();
        }
        return;
      }

      if (key == ".") {
        if (!input.contains(".")) {
          if (input.isEmpty) {
            input = "0.";
          } else {
            input += ".";
          }
        }
        _convert();
        return;
      }

      if (!"0123456789".contains(key)) {
        return;
      }

      if (key == "0" && input == "0") {
        return;
      }

      if (input == "0" && key != ".") {
        input = key;
      } else {
        input += key;
      }
      _convert();
    });
  }

  Widget _calcButton(
    String text, {
    Color color = const Color.fromARGB(255, 172, 216, 255),
  }) {
    return SizedBox(
      width: 60,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.black,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        onPressed: () => _onKey(text),
        child: Text(
          text,
          style: const TextStyle(fontSize: 20, color: Colors.black),
        ),
      ),
    );
  }

  Widget _buildCalculatorPad() {
    if (widget.type == "Система счисления") {
      return Column(
        children: [
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _calcButton("1"),
              _calcButton("2"),
              _calcButton("3"),
              _calcButton("A"),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _calcButton("4"),
              _calcButton("5"),
              _calcButton("6"),
              _calcButton("B"),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _calcButton("7"),
              _calcButton("8"),
              _calcButton("9"),
              _calcButton("C"),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _calcButton("0"),
              _calcButton("D"),
              _calcButton("E"),
              _calcButton("F"),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _calcButton("C", color: const Color.fromARGB(255, 132, 147, 255)),
              _calcButton(
                "DEL",
                color: const Color.fromARGB(255, 132, 147, 255),
              ),
            ],
          ),
        ],
      );
    }

    return Column(
      children: [
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [_calcButton("1"), _calcButton("2"), _calcButton("3")],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [_calcButton("4"), _calcButton("5"), _calcButton("6")],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [_calcButton("7"), _calcButton("8"), _calcButton("9")],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _calcButton("0"),
            _calcButton("."),
            _calcButton("C", color: const Color.fromARGB(255, 132, 147, 255)),
            _calcButton("DEL", color: const Color.fromARGB(255, 132, 147, 255)),
          ],
        ),
      ],
    );
  }

  // кнопки мне всё ещё не нравятся
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Конвертер: ${widget.type}")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              DropdownButton<String>(
                value: from,
                items: units
                    .map(
                      (e) => DropdownMenuItem<String>(value: e, child: Text(e)),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    from = v;
                    _convert();
                  });
                },
              ),
              DropdownButton<String>(
                value: to,
                items: units
                    .map(
                      (e) => DropdownMenuItem<String>(value: e, child: Text(e)),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    to = v;
                    _convert();
                  });
                },
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _swapUnits,
                child: const Text("Поменять местами"),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(12),
                width: double.infinity,
                color: const Color.fromARGB(255, 255, 248, 248),
                child: Text(
                  "Ввод: $input",
                  style: const TextStyle(fontSize: 22),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                width: double.infinity,
                color: const Color.fromARGB(255, 187, 212, 255),
                child: Text(
                  "Результат: $resultText",
                  style: const TextStyle(fontSize: 26),
                ),
              ),
              const SizedBox(height: 20),
              _buildCalculatorPad(),
            ],
          ),
        ),
      ),
    );
  }
}
