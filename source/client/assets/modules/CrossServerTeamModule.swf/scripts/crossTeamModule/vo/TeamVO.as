package crossTeamModule.vo
{
   public class TeamVO
   {
      
      public var id:int;
      
      public var name:String;
      
      public var memberNum:String;
      
      public var type:String;
      
      public var typeID:int;
      
      public var iJoined:Boolean;
      
      public var members:Vector.<MemberVO>;
      
      public var guildName:String;
      
      public var guildID:int;
      
      public var groupID:int;
      
      public var groupName:String;
      
      public var lastHids:Array;
      
      public var crossTeamName:String;
      
      public function TeamVO()
      {
         super();
      }
   }
}

