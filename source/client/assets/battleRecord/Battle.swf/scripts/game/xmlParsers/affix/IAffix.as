package game.xmlParsers.affix
{
   public interface IAffix
   {
      
      function get id() : int;
      
      function get affixName() : String;
      
      function get affixType() : String;
      
      function print() : String;
      
      function updateValue(param1:Number) : void;
   }
}

