package mmo.ui.control.slot
{
   public interface IBaseSlotItem
   {
      
      function get num() : int;
      
      function get dragSourceType() : String;
      
      function get gid() : int;
      
      function set num(param1:int) : void;
      
      function set dragSourceType(param1:String) : void;
      
      function set gid(param1:int) : void;
   }
}

