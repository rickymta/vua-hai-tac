package game.items.framework.interfaces
{
   public interface IDemonInterface
   {
      
      function get id() : int;
      
      function get name() : String;
      
      function get info() : String;
      
      function get itemSmall() : String;
      
      function get itemBig() : String;
      
      function get quality() : int;
      
      function get sellable() : int;
      
      function get sellType() : int;
      
      function get sellNum() : int;
      
      function get maxStacking() : int;
      
      function get canDestroy() : int;
      
      function get use_getItem() : int;
      
      function get lvLimit() : int;
      
      function get daimonappleDonation() : int;
   }
}

