class Taskmodel {
  String id;
  String title;
  String description;
  Taskmodel({required this.id, required this.title, required this.description});
  //convert firestore object to dart object(dartmodel)
  factory Taskmodel.fromMap(Map<String,dynamic>document,String documentid){
    return Taskmodel(id: documentid, title:document["title"], description:document["description"] );
  }
  // convert dart object to firestore map
 Map<String,dynamic> tomap(){
    return {
     "title":title,
     "description":description,
    };

    }
  }

