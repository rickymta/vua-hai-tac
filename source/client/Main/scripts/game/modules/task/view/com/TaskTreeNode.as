package game.modules.task.view.com
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskTools;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tree.TreeNodeModel;
   
   public class TaskTreeNode extends TreeNodeModel
   {
      
      private var label:Label;
      
      public var rLevel:int;
      
      public var order:int;
      
      private var bitmap:Bitmap;
      
      private var bg:UISkin;
      
      public function TaskTreeNode()
      {
         super();
         var _loc1_:Bitmap = new Bitmap(new BitmapData(1,1,true,0));
         addChild(_loc1_);
         _loc1_.width = 171;
         _loc1_.height = 22;
         this.label = new Label("",TextFormatLib.format_0xFFF5CE_12px);
         addChild(this.label);
         this.buttonMode = true;
         this.mouseChildren = false;
         this.bitmap = new Bitmap();
         addChild(this.bitmap);
      }
      
      override public function set data(param1:Object) : void
      {
         this._data = param1;
         var _loc2_:TaskInfo = _data as TaskInfo;
         var _loc3_:XML = XmlManager.taskConf[_loc2_.taskId];
         this.label.htmlText = "<font color=\'#" + TaskTools.getTaskNameColor(_loc2_.taskId) + "\'>[Lv." + _loc3_.@rLevel + "]  " + _loc3_.@taskName + "</font>";
         this.rLevel = int(_loc3_.@rLevel);
         this.order = int(_loc3_.@order);
         this.bitmap.x = 155;
         this.bitmap.y = 2;
         switch(_loc2_.taskState)
         {
            case TaskState.t_canAccept:
               this.bitmap.bitmapData = AssetManager.getImgData("taskHeader_accept");
               this.bitmap.x = 157;
               break;
            case TaskState.t_Complete:
               this.bitmap.bitmapData = AssetManager.getImgData("taskHeader_complete");
               break;
            case TaskState.t_Execute:
               this.bitmap.bitmapData = AssetManager.getImgData("taskHeader_execute");
               break;
            case TaskState.t_Finish:
               this.bitmap.bitmapData = AssetManager.getImgData("taskHeader_finish");
         }
      }
      
      override public function get data() : Object
      {
         return this._data;
      }
   }
}

