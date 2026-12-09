package game.modules.dayTask.view.com
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class DayTaskRewardPane extends UISprite
   {
      
      public static const selectItemEvent:String = "DayTaskRewardPane_selectItemEvent";
      
      private var items:Array;
      
      private var selectbg:UISkin;
      
      public function DayTaskRewardPane()
      {
         super();
         this.items = [];
         this.selectbg = UIManager.getUISkin("select_mask");
         this.selectbg.width = 90;
      }
      
      public function showForLevel(param1:int) : void
      {
         var xml:XML = null;
         var level:int = param1;
         xml = XmlManager.integraltaskConf.integraltask.(@id == level)[0];
         this.show(xml.@id);
      }
      
      public function show(param1:int) : void
      {
         var dataXml:XML = null;
         var integralArr:Array = null;
         var rewardArr:Array = null;
         var inx:int = 0;
         var tmpArr:Array = null;
         var i:int = 0;
         var data:Object = null;
         var item:DayTaskItemReward = null;
         var id:int = param1;
         this.clear();
         dataXml = XmlManager.integraltaskConf.integraltask.(@id == id)[0];
         integralArr = dataXml.@integral.split(",");
         rewardArr = dataXml.@reward.split(",");
         inx = 0;
         tmpArr = MainData.getInstance().dayTaskData.integral_reward;
         i = integralArr.length - 1;
         while(i >= 0)
         {
            data = {
               "integral":integralArr[i],
               "reward":rewardArr[i]
            };
            item = new DayTaskItemReward();
            this.items.push(item);
            addChild(item);
            item.show(data,tmpArr[i] == 1);
            item.y = inx * 29;
            item.addEventListener(MouseEvent.CLICK,this.mouseclickItem);
            inx++;
            i--;
         }
         this.items = this.items.reverse();
         this.autoSelect();
      }
      
      private function autoSelect() : void
      {
         var _loc2_:Object = null;
         var _loc4_:DayTaskItemReward = null;
         var _loc5_:BaseEvent = null;
         var _loc1_:int = -1;
         var _loc3_:int = 0;
         while(_loc3_ < this.items.length)
         {
            _loc4_ = this.items[_loc3_];
            if(_loc4_.state == 0)
            {
               _loc2_ = _loc4_;
               _loc1_ = _loc3_;
               break;
            }
            _loc3_++;
         }
         if(_loc1_ == -1)
         {
            _loc5_ = new BaseEvent(DayTaskRewardPane.selectItemEvent,null);
            this.dispatchEvent(_loc5_);
         }
         else
         {
            _loc5_ = new BaseEvent(DayTaskRewardPane.selectItemEvent,{
               "inx":_loc1_,
               "obj":_loc2_
            });
            this.dispatchEvent(_loc5_);
         }
      }
      
      private function mouseclickItem(param1:MouseEvent) : void
      {
      }
      
      public function clear() : void
      {
         var _loc1_:UISprite = null;
         this.selectbg.parent && this.selectbg.parent.removeChild(this.selectbg);
         for each(_loc1_ in this.items)
         {
            _loc1_.dispose();
         }
         this.items.length = 0;
         this.selectbg.visible = false;
      }
   }
}

