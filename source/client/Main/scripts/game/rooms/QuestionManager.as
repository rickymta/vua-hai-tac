package game.rooms
{
   import game.manager.XmlManager;
   
   public class QuestionManager
   {
      
      private static var _instance:QuestionManager;
      
      private var xml:XML;
      
      public function QuestionManager()
      {
         super();
         this.xml = XmlManager.questionData;
      }
      
      public static function get instance() : QuestionManager
      {
         _instance = _instance || new QuestionManager();
         return _instance;
      }
      
      public function getQuestionByQuestionID(param1:int) : IQuestionInterface
      {
         var list:XMLList = null;
         var id:int = param1;
         list = this.xml.children().(@id == id);
         if(list.toXMLString() == "")
         {
            return new Question(new XML());
         }
         return new Question(XML(list));
      }
   }
}

import game.rooms.IQuestionInterface;

class Question implements IQuestionInterface
{
   
   private var questionXML:XML;
   
   public function Question(param1:XML)
   {
      super();
      this.questionXML = param1;
   }
   
   public function get id() : int
   {
      return this.questionXML.@id;
   }
   
   public function get name() : String
   {
      return this.questionXML.@name;
   }
   
   public function get info() : String
   {
      return this.questionXML.@info;
   }
   
   public function get answer1() : String
   {
      return this.questionXML.@answer1;
   }
   
   public function get answer2() : String
   {
      return this.questionXML.@answer2;
   }
   
   public function get answer3() : String
   {
      return this.questionXML.@answer3;
   }
   
   public function get answer4() : String
   {
      return this.questionXML.@answer4;
   }
   
   public function getPrizeType(param1:int) : int
   {
      return this.questionXML.attribute("prize" + param1).toString().split(",")[0];
   }
   
   public function getPrizeBaseValue(param1:int) : int
   {
      return this.questionXML.attribute("prize" + param1).toString().split(",")[1];
   }
   
   public function aboutLv(param1:int) : Boolean
   {
      return Boolean(this.questionXML.attribute("prize" + param1).toString().split(",")[2] == 1);
   }
   
   public function get questionNum() : int
   {
      var _loc1_:int = 1;
      while(hasOwnProperty("answer" + _loc1_))
      {
         _loc1_++;
      }
      return _loc1_ - 1;
   }
}
