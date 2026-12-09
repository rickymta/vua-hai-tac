package game.rooms
{
   public interface IQuestionInterface
   {
      
      function get id() : int;
      
      function get name() : String;
      
      function get info() : String;
      
      function get answer1() : String;
      
      function get answer2() : String;
      
      function get answer3() : String;
      
      function get answer4() : String;
      
      function getPrizeType(param1:int) : int;
      
      function getPrizeBaseValue(param1:int) : int;
      
      function aboutLv(param1:int) : Boolean;
      
      function get questionNum() : int;
   }
}

