package mmo.ui.control.itemList.item
{
   public interface IItemSelectable extends IItemOfItemsList
   {
      
      function get selected() : Boolean;
      
      function set selected(param1:Boolean) : void;
      
      function set selectedChangeCallbackFunction(param1:Function) : void;
   }
}

