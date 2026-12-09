package game.items.framework.interfaces
{
   public interface IRandomPacksInterface
   {
      
      function get delayOpenTime() : int;
      
      function get use_minRoleLv() : int;
      
      function get use_maxRoleLv() : int;
      
      function get use_needItem() : int;
      
      function get use_needNum() : int;
      
      function get use_costBely() : int;
      
      function get use_costGold() : int;
      
      function get dropID() : int;
      
      function get specialefficiency() : String;
   }
}

