package taskActivity.view
{
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import game.data.taskactivity.TaskActivity;
   import game.data.taskactivity.TaskActivityInfo;
   import game.manager.UIManager;
   import game.modules.taskactivity.TaskActivityManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import taskActivity.mediators.TaskActivityMediator;
   import taskActivity.view.item.TaskItem;
   import util.Globalization;
   
   public class TaskActivityWindow extends PopUpWindow
   {
      
      private var itemList:Array = [];
      
      private var scrollPanle:ScrollPane;
      
      private var infoTxt:Label;
      
      private var timeTxt:Label;
      
      public function TaskActivityWindow()
      {
         var _loc14_:TaskItem = null;
         var _loc15_:TaskActivityInfo = null;
         var _loc16_:Array = null;
         var _loc17_:int = 0;
         super(650,533);
         this.allowDrag = true;
         this.setTitleImageData(UIManager.getUISkin("taskActivity_title").bitmapData,-16);
         var _loc1_:UISkin = UIManager.getUISkin("taskActivity_bg3");
         _loc1_.x = -21;
         _loc1_.y = -69;
         this.addChildToPane(_loc1_);
         var _loc2_:GlowFilter = new GlowFilter(2565927,1,2,2,10);
         var _loc3_:TaskActivity = TaskActivityManager.getInstance().currentActivity;
         var _loc4_:String = StringUtil.substitute(Globalization.getString("taskactivity.14"),_loc3_.startTime.fullYear,_loc3_.startTime.month + 1,_loc3_.startTime.date,this.ft(_loc3_.startTime.hours),this.ft(_loc3_.startTime.minutes),this.ft(_loc3_.startTime.seconds),_loc3_.endTime.fullYear,_loc3_.endTime.month + 1,_loc3_.endTime.date,this.ft(_loc3_.endTime.hours),this.ft(_loc3_.endTime.minutes),this.ft(_loc3_.endTime.seconds));
         this.timeTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[_loc2_]);
         this.timeTxt.htmlText = _loc4_;
         this.timeTxt.x = 100;
         this.timeTxt.y = 12;
         this.addChildToPane(this.timeTxt);
         var _loc5_:TextFormat = TextFormatLib.format_0xFFFFFF_12px;
         _loc5_.leading = 8;
         this.infoTxt = new Label("",_loc5_,[_loc2_],false);
         this.infoTxt.x = 60;
         this.infoTxt.y = 41;
         this.infoTxt.width = 417;
         this.infoTxt.height = 133;
         this.infoTxt.wordWrap = true;
         var _loc6_:RegExp = /\\n/g;
         var _loc7_:String = _loc3_.instructions.replace(_loc6_,"\n");
         this.infoTxt.htmlText = _loc7_;
         this.addChildToPane(this.infoTxt);
         _loc5_.leading = 0;
         var _loc8_:UISkin = UIManager.getUISkin("group_bg");
         _loc8_.x = 6;
         _loc8_.y = 192;
         _loc8_.width = 626;
         _loc8_.height = 285;
         this.addChildToPane(_loc8_);
         this.scrollPanle = new ScrollPane(601,264);
         this.scrollPanle.x = 18;
         this.scrollPanle.y = 203;
         this.addChildToPane(this.scrollPanle);
         var _loc9_:int = int(TaskActivityManager.getInstance().currentActivity.tasks.length);
         var _loc10_:Array = TaskActivityManager.getInstance().currentActivity.tasks;
         var _loc11_:Array = TaskActivityManager.getInstance().currentActivity.tasksTimes;
         this.itemList = [];
         var _loc12_:Number = -1;
         var _loc13_:int = 0;
         while(_loc13_ < _loc9_)
         {
            _loc14_ = new TaskItem();
            _loc14_.x = 195 * Math.floor(_loc13_ % 3);
            _loc14_.y = 133 * Math.floor(_loc13_ / 3);
            _loc15_ = TaskActivityManager.getInstance().getTaskByTaskID(_loc10_[_loc13_]);
            _loc16_ = TaskActivityManager.getInstance().finished;
            _loc17_ = 0;
            if(_loc16_[_loc13_ + 1] == undefined)
            {
               _loc17_ = -1;
            }
            else
            {
               _loc17_ = int(_loc16_[_loc13_ + 1]);
            }
            if(_loc13_ + 1 > TaskActivityManager.getInstance().curTaskDay)
            {
               _loc14_.enabled = false;
               if(_loc12_ == -1)
               {
                  _loc12_ = (_loc13_ - 1) / 3 >> 0;
               }
            }
            else
            {
               _loc14_.enabled = true;
            }
            _loc14_.setData(_loc15_,_loc13_ + 1,_loc17_,_loc11_[_loc13_]);
            this.scrollPanle.addToPane(_loc14_);
            this.itemList.push(_loc14_);
            _loc13_++;
         }
         AppFacade.instance.registerMediator(new TaskActivityMediator(this));
         this.showHander = this.onShowHandler;
         this.closeHander = this.onCloseHandler;
      }
      
      public function ft(param1:int) : String
      {
         if(param1 < 10)
         {
            return "0" + param1;
         }
         return "" + param1;
      }
      
      public function update(param1:Boolean) : void
      {
         var _loc7_:TaskItem = null;
         var _loc8_:TaskActivityInfo = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc2_:int = int(TaskActivityManager.getInstance().currentActivity.tasks.length);
         var _loc3_:Array = TaskActivityManager.getInstance().currentActivity.tasks;
         var _loc4_:Array = TaskActivityManager.getInstance().currentActivity.tasksTimes;
         var _loc5_:Number = -1;
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_)
         {
            _loc7_ = this.itemList[_loc6_];
            _loc8_ = TaskActivityManager.getInstance().getTaskByTaskID(_loc3_[_loc6_]);
            _loc9_ = TaskActivityManager.getInstance().finished;
            _loc10_ = 0;
            if(_loc9_[_loc6_ + 1] == undefined)
            {
               _loc10_ = -1;
            }
            else
            {
               _loc10_ = int(_loc9_[_loc6_ + 1]);
            }
            if(_loc6_ + 1 > TaskActivityManager.getInstance().curTaskDay)
            {
               _loc7_.enabled = false;
               if(_loc5_ == -1)
               {
                  _loc5_ = (_loc6_ - 1) / 3 >> 0;
               }
            }
            else
            {
               _loc7_.enabled = true;
            }
            _loc7_.setData(_loc8_,_loc6_ + 1,_loc10_,_loc4_[_loc6_]);
            _loc6_++;
         }
         this.scrollPanle.nowUpdateUI();
         if(param1)
         {
            this.scrollPanle.scrollTo(_loc5_ / (Math.ceil(_loc2_ / 3) - 2));
         }
      }
      
      override public function get posHeight() : Number
      {
         return 533;
      }
      
      override public function get posWidth() : Number
      {
         return 650;
      }
      
      public function onShowHandler(param1:Object = null) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.TASKACTIVITY_GETINFO);
      }
      
      public function onCloseHandler() : void
      {
         AppFacade.instance.removeMediator(TaskActivityMediator.NAME);
      }
   }
}

