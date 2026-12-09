package modelOfTW
{
   public class TeamWinScoreModel
   {
      
      public var teamid:uint;
      
      public var winTimes:uint;
      
      public var teamSide:int;
      
      public var teamName:String;
      
      public function TeamWinScoreModel()
      {
         super();
      }
      
      public function reset() : void
      {
         this.teamid = 0;
         this.winTimes = 0;
      }
   }
}

