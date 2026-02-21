import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title:
          'Proyecto Financiero ', //  CAMBIO: Se modificó el título de la aplicación
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(
          255,
          184,
          206,
          245,
        ), //  CAMBIO: Se cambió el color de fondo
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(
              30.0,
            ), // CAMBIO: Se aumentó el padding general
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                CustomAppBar(),
                SizedBox(height: 30), //  CAMBIO: Se aumentó el espacio vertical
                BalanceCard(),
                SizedBox(height: 30),
                QuickActions(),
                SizedBox(height: 30),
                TransactionsList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//-----------------------
// 1.ROW
//-------------------------

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          "Bienvenido, Usuario  ", // CAMBIO: Se personalizó el nombre
          style: TextStyle(fontSize: 18), //  CAMBIO: Se agregó tamaño de fuente
        ),
        CircleAvatar(
          radius: 28, //  CAMBIO: Se aumentó el tamaño del avatar
          backgroundColor:
              Colors.indigo, //  CAMBIO: Se cambió el color del avatar
          child: Icon(Icons.person, color: Colors.white),
        ),
      ],
    );
  }
}

//----------------------------------------------------------
// 2. STACK
//----------------------------------------------------------

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 180, // CAMBIO: Se aumentó la altura de la tarjeta
      color: const Color.fromARGB(
        255,
        186,
        118,
        200,
      ), // CAMBIO: Se cambió el color de la tarjeta
      child: const Stack(
        children: [
          Center(
            child: Text(
              "Balance Disponible: S/ 800.00", // CAMBIO: Se modificó el texto y monto
              style: TextStyle(
                fontSize: 20, // CAMBIO: Se aumentó el tamaño del texto
                fontWeight: FontWeight.bold, // CAMBIO: Se agregó negrita
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//----------------------------------------------------------
// 3. WRAP
//----------------------------------------------------------

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 25, // CAMBIO: Se aumentó el espacio horizontal
      runSpacing: 25, // CAMBIO: Se aumentó el espacio vertical
      children: [
        ActionButton(
          icon: Icons.send,
          label: "Transferir",
        ), //  CAMBIO: Se cambió el texto
        ActionButton(
          icon: Icons.payment,
          label: "Servicios",
        ), // CAMBIO: Nuevo ícono y texto
        ActionButton(
          icon: Icons.savings,
          label: "Ahorro",
        ), // CAMBIO: Nuevo ícono y texto
        ActionButton(
          icon: Icons.analytics,
          label: "Estadísticas",
        ), //  CAMBIO: Nuevo ícono y texto
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const ActionButton({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 35, // CAMBIO: Se aumentó tamaño del ícono
          color: Colors.indigo, // CAMBIO: Se cambió color del ícono
        ),
        const SizedBox(height: 8), //  CAMBIO: Se aumentó espacio
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ), //  CAMBIO: Se agregó estilo
        ),
      ],
    );
  }
}

//----------------------------------------------------------
/// 4. COLUMN
//-----------------------------------------------------------

class TransactionsList extends StatelessWidget {
  const TransactionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        TransactionItem(
          icon: Icons.shopping_bag, //  CAMBIO: Se cambió el ícono
          title: "Compra Online", // CAMBIO: Se cambió el título
          date: "20 Feb",
          amount: "- S/ 200",
          isExpense: true,
        ),
        SizedBox(height: 15), // CAMBIO: Se aumentó separación
        TransactionItem(
          icon: Icons.work, // CAMBIO: Se cambió el ícono
          title: "Pago Freelance", // CAMBIO: Se cambió el título
          date: "19 Feb",
          amount: "+ S/ 1800",
          isExpense: false,
        ),
      ],
    );
  }
}

class TransactionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String date;
  final String amount;
  final bool isExpense;

  const TransactionItem({
    super.key,
    required this.icon,
    required this.title,
    required this.date,
    required this.amount,
    required this.isExpense,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color:
                  Colors.indigo, // Modificacion: Se cambió el color del ícono
            ),
            const SizedBox(width: 12), // Modificacion: Se aumentó separación
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ), // Cambio: Se agregó negrita
                ),
                Text(date),
              ],
            ),
          ],
        ),
        Text(
          amount,
          style: TextStyle(
            fontWeight: FontWeight.bold, // Cambio: Se agregó negrita
            fontSize: 15, // Cambio: Se ajustó tamaño
            color: isExpense ? Colors.redAccent : Colors.green,
          ),
        ),
      ],
    );
  }
}
