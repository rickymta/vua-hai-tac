package strengthen.mvc.view.mc
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroDevilFruit;
   import game.drag.DragSourceTypeLib;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FruitItem extends UISprite
   {
      
      public var slot:Slot;
      
      public var slotName:Label;
      
      public var reinNum:Label;
      
      public var data:Object;
      
      public var lock:UISkin;
      
      public var unOpen:UISkin;
      
      private var spLock:UISprite;
      
      private var spUnOpen:UISprite;
      
      private var position:int;
      
      private var heroID:int;
      
      public function FruitItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("descBorder");
         _loc1_.setSize(76,95);
         _loc1_.y = -5;
         addChild(_loc1_);
         this.slot = new Slot();
         this.slot.x = 13;
         this.slot.y = 5;
         addChild(this.slot);
         this.spLock = new UISprite();
         addChild(this.spLock);
         this.lock = UIManager.getUISkin("lock");
         this.lock.x = 26;
         this.lock.y = 16;
         this.lock.visible = false;
         this.spLock.addChild(this.lock);
         this.spUnOpen = new UISprite();
         addChild(this.spUnOpen);
         this.unOpen = UIManager.getUISkin("FruitUnlock");
         this.unOpen.x = 14;
         this.unOpen.y = 6;
         this.unOpen.visible = false;
         this.spUnOpen.addChild(this.unOpen);
         this.slotName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.slotName.autoSize = "center";
         this.slotName.x = 3;
         this.slotName.y = 55;
         this.slotName.width = 72;
         addChild(this.slotName);
         this.reinNum = new Label("",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.reinNum.x = 25;
         this.reinNum.y = 70;
         addChild(this.reinNum);
      }
      
      private function setArr(param1:String, param2:int, param3:Array) : void
      {
         param3[param2] = param1.split("|");
      }
      
      public function setData(param1:DevilFruit, param2:int, param3:int) : void
      {
         var state:int;
         var xml:XML;
         var playHero:HeroDetailData = null;
         var str:String = null;
         var arr:Array = null;
         var needNum:int = 0;
         var tip:String = null;
         var openDevilInfo:Array = null;
         var itemName:String = null;
         var data:DevilFruit = param1;
         var heroId:int = param2;
         var id:int = param3;
         this.spLock.unSetToolTip();
         this.position = id;
         this.heroID = heroId;
         playHero = MainData.getInstance().groupData.indexHeroByid(heroId);
         if(playHero)
         {
            needNum = int(HeroDataUtil.indexHeroDevilAppleOpenNeedNum(playHero.htid,this.position));
         }
         state = int(playHero.getPositionFruitInfo(id));
         xml = XmlManager.heroTemplete.elements().(@htid == playHero.htid)[0];
         str = xml.@devilFruitSkill;
         arr = str.split(",");
         arr.forEach(this.setArr);
         if(id == 0)
         {
            if(playHero.htid >= 11001 && playHero.htid <= 11006)
            {
               if(int(arr[id][0]) == 999)
               {
                  this.unOpen.visible = true;
                  this.lock.visible = false;
                  this.spUnOpen.setToolTip(StringUtil.substitute(Globalization.getString("Strengthen.132")));
               }
               else if(playHero.level >= int(arr[id][0]))
               {
                  this.unOpen.visible = false;
                  this.lock.visible = false;
                  if(!data)
                  {
                     this.slot.setToolTip(Globalization.getString("Strengthen.133"));
                  }
               }
               else
               {
                  this.unOpen.visible = false;
                  this.lock.visible = true;
                  tip = "";
                  tip = StringUtil.substitute(Globalization.getString("hero.151"),needNum);
                  tip += StringUtil.substitute(Globalization.getString("fruitInfo.21"),itemName);
                  this.spLock.setToolTip(tip);
               }
            }
            else if(int(arr[id][0]) == 999)
            {
               this.unOpen.visible = true;
               this.lock.visible = false;
               this.spUnOpen.setToolTip(StringUtil.substitute(Globalization.getString("Strengthen.132")));
            }
            else if(playHero.rebirthNum >= int(arr[id][0]))
            {
               this.unOpen.visible = false;
               this.lock.visible = false;
               if(!data)
               {
                  this.slot.setToolTip(Globalization.getString("Strengthen.133"));
               }
            }
            else
            {
               this.unOpen.visible = false;
               this.lock.visible = true;
               this.spLock.setToolTip(StringUtil.substitute(Globalization.getString("Strengthen.134"),int(arr[id][0])));
            }
         }
         else
         {
            switch(state)
            {
               case HeroDevilFruit.STATE_CAN_SHOW_NOT_OPEN:
                  this.unOpen.visible = false;
                  this.lock.visible = true;
                  openDevilInfo = HeroDataUtil.indexHeroDevilOpenNeedItem(playHero.htid,id);
                  itemName = MessageReceive.getItemColorName(openDevilInfo[0]) + openDevilInfo[1];
                  if(playHero.isRole)
                  {
                     tip = StringUtil.substitute(Globalization.getString("fruitInfo.22"),needNum) + "\n";
                  }
                  else
                  {
                     tip = StringUtil.substitute(Globalization.getString("fruitInfo.20"),needNum) + "\n";
                  }
                  tip += StringUtil.substitute(Globalization.getString("fruitInfo.21"),itemName);
                  this.spLock.setToolTip(tip);
                  this.spLock.addEventListener(MouseEvent.CLICK,this.openDevilFruitHandler);
                  break;
               case HeroDevilFruit.STATE_CAN_SHOW_AND_OPEN_BUT_EMPTY:
                  this.unOpen.visible = false;
                  this.slot.setToolTip(Globalization.getString("Strengthen.133"));
                  break;
               case HeroDevilFruit.STATE_NONE:
                  this.unOpen.visible = true;
            }
         }
         if(data != null)
         {
            this.slotName.visible = true;
            this.reinNum.visible = true;
            this.slot.setItem(this.getSlotItem(data,data.template),true,true,true);
            this.slotName.text = data.name;
            if(data.level == 0)
            {
               this.reinNum.visible = false;
            }
            else
            {
               this.reinNum.visible = true;
               this.reinNum.text = "+" + String(data.level);
            }
         }
         else
         {
            this.slot.setItem(null,false,false,true);
            this.slotName.text = "";
            this.reinNum.text = "";
         }
      }
      
      private function openDevilFruitHandler(param1:MouseEvent) : void
      {
         var openDevilInfo:Array = null;
         var itemName:String = null;
         var state:int = 0;
         var event:MouseEvent = param1;
         var hero:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(this.heroID);
         var needNum:int = int(HeroDataUtil.indexHeroDevilAppleOpenNeedNum(hero.htid,this.position));
         if(int(this.position) > 0)
         {
            state = int(hero.getPositionFruitInfo(int(this.position) - 1));
            if(state == HeroDevilFruit.STATE_NONE || state == HeroDevilFruit.STATE_CAN_SHOW_NOT_OPEN)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.152"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         openDevilInfo = HeroDataUtil.indexHeroDevilOpenNeedItem(hero.htid,int(this.position));
         itemName = MessageReceive.getItemColorName(openDevilInfo[0]);
         if(Boolean(hero.isRole) && hero.level < needNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fruitInfo.18"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!hero.isRole && hero.rebirthNum < needNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fruitInfo.19"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("hero.154"),itemName + openDevilInfo[1]),function okFunHandler():void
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
               "hid":heroID,
               "position":position
            });
         },null,0,true);
      }
      
      private function getSlotItem(param1:Item, param2:*) : SlotItem
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.dragSourceType = DragSourceTypeLib.HEROES_PANEL_FRUIT_INLAY;
         if(param1 == null)
         {
            return _loc3_;
         }
         _loc3_.num = param1.item_num;
         _loc3_.item = param1;
         return _loc3_;
      }
   }
}

