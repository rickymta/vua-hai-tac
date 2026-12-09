package game.xmlParsers.strengthen
{
   public interface IStrengthenParams
   {
      
      function get level() : int;
      
      function get needBely() : int;
      
      function get needItem() : int;
      
      function get num() : int;
      
      function reduceLvGetBely(param1:int = 1) : int;
   }
}

