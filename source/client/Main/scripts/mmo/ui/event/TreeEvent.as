package mmo.ui.event
{
   import flash.events.Event;
   
   public class TreeEvent extends Event
   {
      
      public static var TreeItemNode_Click:String = "TreeItemNode_Click";
      
      public static var TreeGpBtn_Click:String = "TreeGpBtn_Click";
      
      public static var TreeGpBtn_DoubleClick:String = "TreeGpBtn_DoubleClick";
      
      private var _data:Object;
      
      public function TreeEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         this._data = param2;
         super(param1,param3,param4);
      }
      
      public function get data() : Object
      {
         return this._data;
      }
   }
}

