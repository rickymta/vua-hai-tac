package mmo.ui.control.itemList.item
{
   import flash.events.IEventDispatcher;
   
   public interface IItemOfItemsList extends IEventDispatcher
   {
      
      function get itemData() : Object;
      
      function set itemData(param1:Object) : void;
      
      function reset() : void;
   }
}

