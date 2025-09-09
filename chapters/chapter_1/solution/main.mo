import List "mo:core/List";
persistent actor {
    
    
     var manifesto :Text ="Student dApp will become the best dApp of world";
    var name :Text ="Loray";
     var list = List.empty<Text>(); // Persistent data structure

        public shared query func getName() : async Text {
        return name;
    };


    public shared query func getManifesto() : async Text {
        return manifesto;
    };

    public func setManifesto(newManifesto : Text) : async () {
    manifesto:=newManifesto;
        return;
    };

    public func addGoal(newGoal : Text) : async () {
  List.add(list, newGoal);
        
        return ;
    };

    public shared query func getGoals() : async [Text] {
        return List.toArray(list);
    };
};