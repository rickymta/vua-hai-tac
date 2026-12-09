package game.xmlParsers.vassal
{
   public interface ITrainVassalProject
   {
      
      function get projectID() : int;
      
      function get icon() : String;
      
      function get projectName() : String;
      
      function get reward_baseBelly() : int;
      
      function get projectInfo() : String;
      
      function get openLv() : int;
      
      function printInfo(param1:String, param2:String) : String;
   }
}

