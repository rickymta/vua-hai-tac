package game.modules.user.view.HeroInfoBoard.heroInfoPanel.friut
{
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroDevilFruit;
   import game.events.BaseEvent;
   import game.items.framework.items.DevilFruit;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FriutInHeroPanel extends UISprite
   {
      
      private var container:UIBox;
      
      private var first:FriutInfo;
      
      private var second:FriutInfo;
      
      private var thrid:FriutInfo;
      
      private var _heroid:uint;
      
      private var POSITION_FIRST:uint = 0;
      
      private var POSITION_SECOND:uint = 1;
      
      private var POSITION_THRID:uint = 2;
      
      private var _heroInfo:HeroDetailData;
      
      public function FriutInHeroPanel()
      {
         super();
         if(!this.container)
         {
            this.container = new UIBox();
         }
         if(!this.container.parent)
         {
            this.addChild(this.container);
         }
         this.container.styleToLine();
         this.container.rowSpace = 20;
         this.container.x = 24;
         this.container.y = 7;
         this.addUI();
      }
      
      protected function addUI() : void
      {
         if(!this.first)
         {
            this.first = new FriutInfo();
            this.first.addEventListener("openDevilSlot",this.openDevilSlotHandler);
         }
         if(!this.first.parent)
         {
            this.container.addChild(this.first);
         }
         this.first.refresh(null,false,this._heroid,0);
         if(!this.second)
         {
            this.second = new FriutInfo();
            this.second.addEventListener("openDevilSlot",this.openDevilSlotHandler);
         }
         if(!this.second.parent)
         {
            this.container.addChild(this.second);
         }
         this.second.refresh(null,false,this._heroid,1);
         if(!this.thrid)
         {
            this.thrid = new FriutInfo();
            this.thrid.addEventListener("openDevilSlot",this.openDevilSlotHandler);
         }
         if(!this.thrid.parent)
         {
            this.container.addChild(this.thrid);
         }
         this.thrid.refresh(null,false,this._heroid,2);
      }
      
      private function openDevilSlotHandler(param1:BaseEvent) : void
      {
         var hero:HeroDetailData;
         var openDevilInfo:Array = null;
         var itemName:String = null;
         var state:int = 0;
         var event:BaseEvent = param1;
         var position:int = int(event.data);
         var needNum:int = HeroDataUtil.indexHeroDevilAppleOpenNeedNum(this._heroInfo.htid,position);
         if(this._heroInfo.isRole && this._heroInfo.level < needNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fruitInfo.18"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!this._heroInfo.isRole && this._heroInfo.rebirthNum < needNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fruitInfo.19"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(position == 0)
         {
            return;
         }
         hero = MainData.getInstance().groupData.getHeroDataByHeroID(this._heroid);
         if(position > 0)
         {
            state = hero.getPositionFruitInfo(position - 1);
            if(state == HeroDevilFruit.STATE_NONE || state == HeroDevilFruit.STATE_CAN_SHOW_NOT_OPEN)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.152"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         openDevilInfo = HeroDataUtil.indexHeroDevilOpenNeedItem(hero.htid,position);
         itemName = MessageReceive.getItemColorName(openDevilInfo[0]);
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("hero.154"),itemName + openDevilInfo[1]),function():void
         {
            if(MainData.getInstance().bagData.userBag.numItems(openDevilInfo[0]) < openDevilInfo[1])
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("hero.155"),itemName),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_OPENDAIMONAPPLEBYITEM,{
               "hid":_heroid,
               "position":event.data
            });
         },null,0,true);
      }
      
      private function refresh(param1:FriutInfo, param2:int) : void
      {
         var _loc4_:DevilFruit = null;
         var _loc3_:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(this._heroid);
         if(_loc3_)
         {
            _loc4_ = _loc3_.getFruitAt(param2);
         }
         if(param1)
         {
            param1.refresh(_loc4_,true,this._heroid,param2);
         }
      }
      
      protected function removeUI() : void
      {
      }
      
      public function set heroid(param1:uint) : void
      {
         this._heroid = param1;
         this.refresh(this.first,0);
         this.refresh(this.second,1);
         this.refresh(this.thrid,2);
         this._heroInfo = MainData.getInstance().groupData.getHeroDataByHeroID(this._heroid);
      }
   }
}

