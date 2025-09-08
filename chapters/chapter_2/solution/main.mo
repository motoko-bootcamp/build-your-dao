import Result "mo:base/Result";
import HashMap "mo:base/HashMap";
import Principal "mo:base/Principal";
import Iter "mo:base/Iter";
import Map "mo:core/Map";
import Types "types";
 persistent actor {
    type Member = Types.Member;
    type Result<Ok, Err> = Types.Result<Ok, Err>;
    // type HashMap<K, V> = Types.HashMap<K, V>;

    let members = Map.empty<Principal, Member>();

    public shared ({ caller }) func addMember(member : Member) : async Result<(), Text> {
            if (Map.containsKey(members, Principal.compare, caller)) {
      return #err("Member already exists");
    } else {
      Map.add(members, Principal.compare, caller, member);
      return #ok();
    }

            };

    public shared ({ caller }) func updateMember(newMember : Member) : async Result<(), Text> {
         if (Map.containsKey(members, Principal.compare, caller)) {
      Map.add(members, Principal.compare, caller, newMember);
      return #ok();
    } else {
      return #err("Member does not exist");
    }
    };

    public shared ({ caller }) func removeMember() : async Result<(), Text> {
           if (Map.containsKey(members, Principal.compare, caller)) {
      ignore Map.take(members, Principal.compare, caller);
      return #ok();
    } else {
      return #err("Member does not exist");
    }
    };

    public query func getMember(p : Principal) : async Result<Member, Text> {
      switch (Map.get(members, Principal.compare, p)) {
      case (null) { return #err("Member does not exist"); };
      case (?member) { return #ok(member); };
    }
         };


    public query func getAllMembers() : async [Member] {
        return Iter.toArray(Map.values(members));
    };

    public query func numberOfMembers() : async Nat {
        return Map.size(members);
    };

};