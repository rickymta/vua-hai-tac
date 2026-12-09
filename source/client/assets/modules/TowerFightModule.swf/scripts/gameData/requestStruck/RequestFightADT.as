package gameData.requestStruck
{
   public class RequestFightADT
   {
      
      public var targetid:uint;
      
      public var heroes:Array;
      
      public var formationid:uint;
      
      public var isNPC:Boolean;
      
      public var bigLevelid:uint;
      
      public var passed:Boolean;
      
      public var skipMovie:Boolean;
      
      public function RequestFightADT()
      {
         super();
      }
   }
}

