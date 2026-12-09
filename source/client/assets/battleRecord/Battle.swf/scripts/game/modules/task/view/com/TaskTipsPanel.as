package game.modules.task.view.com
{
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.data.task.enum.TaskTargetType;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskTools;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   
   public class TaskTipsPanel extends UISprite
   {
      
      private var lblArr:Array;
      
      public function TaskTipsPanel()
      {
         super();
         this.mouseEnabled = false;
         this.lblArr = [];
      }
      
      private function clear() : void
      {
         while(this.numChildren > 0)
         {
            removeChildAt(0);
         }
         this.lblArr.length = 0;
      }
      
      public function initData(param1:String, param2:TaskInfo, param3:int) : void
      {
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc12_:TaskRichText = null;
         var _loc13_:String = null;
         this.clear();
         var _loc4_:Array = param1.split(TaskTools.tipsS);
         var _loc5_:XML = XmlManager.taskConf[param2.taskId] as XML;
         var _loc6_:* = "";
         var _loc9_:Array = [];
         switch(int(_loc5_.@taskType))
         {
            case TaskTargetType.m_goods:
            case TaskTargetType.m_kill:
               _loc9_ = String(_loc5_.@count).toString().split("|");
               _loc7_ = this.getcurCountArr(String(_loc5_.@key),"value",param2.moreData);
               break;
            case TaskTargetType.m_killForGoods:
               _loc9_ = String(_loc5_.@count).toString().split("|");
               _loc7_ = this.getcurCountArr(String(_loc5_.@value1),"value",param2.moreData);
               break;
            case TaskTargetType.m_findHuman:
               break;
            case TaskTargetType.m_killForce:
               _loc9_ = String(_loc5_.@count).toString().split("|");
               _loc7_ = this.getcurCountArr(String(_loc5_.@key),"value",param2.moreData);
               break;
            case TaskTargetType.m_opearte:
               _loc9_ = String(_loc5_.@count).toString().split("|");
               _loc7_ = this.getcurCountArr(String(_loc5_.@key),"value",param2.moreData);
               break;
            case TaskTargetType.m_building:
               _loc9_ = String(_loc5_.@value1).toString().split("|");
               _loc7_ = this.getcurCountArr(String(_loc5_.@key),"value",param2.moreData);
               break;
            case TaskTargetType.m_attr:
               _loc9_ = String(_loc5_.@value1).toString().split("|");
               _loc7_ = this.getcurCountArr(String(_loc5_.@key),"value",param2.moreData);
               break;
            case TaskTargetType.m_land:
         }
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         while(_loc11_ < _loc4_.length)
         {
            _loc12_ = new TaskRichText(param3 ? param3 : 0,true,TextFormatLib.format_0xFFF5CE_12px_leading2);
            this.lblArr.push(_loc12_);
            _loc13_ = param2.taskState == TaskState.t_Complete ? _loc9_[_loc11_] : _loc7_[_loc11_];
            if(param2.taskState == TaskState.t_Complete || param2.taskState == TaskState.t_Finish)
            {
               _loc13_ = _loc9_[_loc11_];
            }
            _loc12_.text = "- " + _loc4_[_loc11_] + "[" + _loc13_ + "/" + _loc9_[_loc11_] + "]";
            addChild(_loc12_);
            _loc12_.y = _loc10_;
            _loc10_ += _loc12_.height;
            _loc11_++;
         }
      }
      
      private function getcurCountArr(param1:String, param2:String, param3:Object) : Array
      {
         var _loc7_:String = null;
         var _loc4_:Array = [];
         var _loc5_:Array = param1.split("|");
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc7_ = TaskTools.convertNumber(_loc5_[_loc6_]);
            if(param3[_loc7_])
            {
               _loc4_.push(param3[_loc7_][param2]);
            }
            _loc6_++;
         }
         return _loc4_;
      }
   }
}

