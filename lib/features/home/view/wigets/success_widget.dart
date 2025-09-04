import 'package:flutter/material.dart';
import 'package:untitled10/features/home/model/lap_model.dart';

class SuccessWidget extends StatelessWidget {
  const SuccessWidget({required this.list, super.key});
  final List<LapModel> list;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) => Card(
        margin: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  list[index].image,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                " ${list[index].name}",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold,color: Colors.blueGrey),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(spacing: 10,
                  children: [
                    ElevatedButton(onPressed: () {  },
                        child: Text("Calories: ${list[index].caloriesPerServing}")),
                    ElevatedButton(onPressed: () {  },
                        child: Text("Cook Time: ${list[index].cookTimeMinutes} min")),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(5),
                child: Row(
                  children: [
                    ElevatedButton(onPressed: () {  },
                        child: Text("Prep Time: ${list[index].prepTimeMinutes} min")),
                  ],
                ),
              ),
              const SizedBox(height: 6),
               Card(
                 color: Colors.white70,
                 child: Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Text(
                      "Ingredients: ${list[index].ingredients.join(", ")}",
                      style: const TextStyle(color: Colors.blueGrey,fontSize: 15),
                    ),
                 ),
               ),
             
              Card(
                color: Colors.white70,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                      "Instructions: ${list[index].instructions.join(". ")}",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.green,fontSize: 15),
                    ),
                ),
              ),
            
              const SizedBox(height: 5),
            ],
          ),
        ),
      ),
    );
  }
}

