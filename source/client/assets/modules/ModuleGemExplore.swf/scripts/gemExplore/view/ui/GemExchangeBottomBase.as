package gemExplore.view.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Gem;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import gemExplore.event.GemExchangeEvent;
   import gemExplore.event.GemExploreEvent;
   import gemExplore.view.ui.component.BeExchangeSlot;
   import gemExplore.view.ui.component.ExchangeSlot;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GemExchangeBottomBase extends UISprite
   {
      
      public static const EXCHANGE_NEED_NUM:uint = 3;
      
      protected var exchangeSlotArr:Array = [];
      
      protected var equal:UISkin;
      
      private var _descLayer:Sprite;
      
      protected var desc1:Label;
      
      protected var desc2:Label;
      
      protected var exchangeBtn:Button;
      
      public var targetGem:ExchangeSlot;
      
      public function GemExchangeBottomBase()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc7_:BeExchangeSlot = null;
         var _loc1_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc1_.setSize(256,145);
         this.addChild(_loc1_);
         var _loc2_:int = 0;
         while(_loc2_ < EXCHANGE_NEED_NUM)
         {
            _loc7_ = new BeExchangeSlot();
            this.exchangeSlotArr.push(_loc7_);
            this.addChild(_loc7_);
            _loc7_.addEventListener(GemExchangeEvent.SET_GEM_BEEXCHANGE,this.dragBagItemToExchange);
            _loc2_++;
         }
         this.equal = UIManager.getUISkin("arrow");
         this.equal.x = 128;
         this.equal.y = 42;
         this.addChild(this.equal);
         this.targetGem = new ExchangeSlot();
         this.targetGem.x = 180;
         this.targetGem.y = 45;
         this.addChild(this.targetGem);
         var _loc3_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc3_.setSize(200,145);
         _loc3_.x = 268;
         this.addChild(_loc3_);
         this._descLayer = new Sprite();
         this._descLayer.x = 285;
         this.addChild(this._descLayer);
         var _loc4_:Label = new Label(Globalization.getString("explore.31"),TextFormatLib.format_0xFFB932_12px_center,null,true);
         _loc4_.x = 1;
         _loc4_.y = 4;
         _loc4_.width = 178;
         _loc4_.autoSize = TextFormatAlign.CENTER;
         this._descLayer.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("line2");
         _loc5_.width = 178;
         _loc5_.y = _loc4_.height + 6;
         this._descLayer.addChild(_loc5_);
         var _loc6_:TextFormat = new TextFormat("Verdana",12,16759090);
         _loc6_.leading = 2;
         this.desc1 = new Label("",_loc6_);
         this.desc1.y = 30;
         this.desc1.wordWrap = true;
         this.desc1.width = 178;
         this._descLayer.addChild(this.desc1);
         this.desc2 = new Label("",_loc6_);
         this.desc2.wordWrap = true;
         this.desc2.width = 178;
         this._descLayer.addChild(this.desc2);
         this.exchangeBtn = new Button(Globalization.getString("equipmentExchange.5"),null,75,UIManager.getMultiUISkin("button_big"));
         this.exchangeBtn.x = 480 - this.exchangeBtn.width >> 1;
         this.exchangeBtn.y = 156;
         this.addChild(this.exchangeBtn);
         this.exchangeBtn.addEventListener(MouseEvent.CLICK,this.onClickExchangeBtn);
      }
      
      private function dragBagItemToExchange(param1:GemExchangeEvent) : void
      {
         var _loc2_:SlotItem = param1.slotItem;
         var _loc3_:Slot = param1.dragSlot;
         var _loc4_:BeExchangeSlot = param1.target as BeExchangeSlot;
         var _loc5_:Item = _loc2_.item;
         if(!(_loc3_ is BeExchangeSlot))
         {
            if(!this.isCanSetGem(_loc5_))
            {
               return;
            }
         }
         _loc4_.setItem(_loc2_,false,true,true,false);
         _loc4_.item = _loc5_;
         _loc4_.hasItem = true;
      }
      
      private function onClickExchangeBtn(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:BeExchangeSlot = null;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            _loc2_ = [];
            for each(_loc3_ in this.exchangeSlotArr)
            {
               if(_loc3_.item)
               {
                  _loc2_.push(_loc3_.item.item_id);
               }
            }
            this.dispatchEvent(new GemExploreEvent(GemExploreEvent.GEM_EXCHANGE,[this.targetGem],_loc2_));
         }
      }
      
      private function isCanSetGem(param1:Item) : Boolean
      {
         var _loc2_:BeExchangeSlot = null;
         var _loc3_:int = 0;
         if(this.targetGem.needGemIdArr)
         {
            _loc3_ = int(param1.template.id);
            if(this.targetGem.needGemIdArr.indexOf(String(_loc3_)) == -1)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("explore.98"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return false;
            }
         }
         if(!(param1.template is Template_Gem) || this.targetGem.level > 0 && param1.quality != this.targetGem.level)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.35"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return false;
         }
         if(Gem(param1).level < this.targetGem.needGemLevel)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("explore.112"),this.targetGem.needGemLevel),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return false;
         }
         for each(_loc2_ in this.exchangeSlotArr)
         {
            if(Boolean(_loc2_.item) && _loc2_.item == param1)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("explore.36"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return false;
            }
         }
         return true;
      }
      
      public function exchangeSlotView(param1:int) : void
      {
         switch(param1)
         {
            case 1:
               this.exchangeSlotArr[0].visible = true;
               this.exchangeSlotArr[0].x = 45;
               this.exchangeSlotArr[0].y = 45;
               this.exchangeSlotArr[1].visible = false;
               this.exchangeSlotArr[2].visible = false;
               break;
            case 2:
               this.exchangeSlotArr[0].visible = true;
               this.exchangeSlotArr[0].x = 16;
               this.exchangeSlotArr[0].y = 45;
               this.exchangeSlotArr[1].visible = true;
               this.exchangeSlotArr[1].x = 80;
               this.exchangeSlotArr[1].y = 45;
               this.exchangeSlotArr[2].visible = false;
               break;
            case 3:
               this.exchangeSlotArr[0].visible = true;
               this.exchangeSlotArr[0].x = 52;
               this.exchangeSlotArr[0].y = 12;
               this.exchangeSlotArr[1].visible = true;
               this.exchangeSlotArr[1].x = 15;
               this.exchangeSlotArr[1].y = 67;
               this.exchangeSlotArr[2].visible = true;
               this.exchangeSlotArr[2].x = 80;
               this.exchangeSlotArr[2].y = 67;
         }
         this.resetBeExchangeSlot();
      }
      
      public function setGemByDBClick(param1:Item) : void
      {
         var _loc3_:BeExchangeSlot = null;
         var _loc4_:SlotItem = null;
         if(!this.isCanSetGem(param1))
         {
            return;
         }
         var _loc2_:int = 0;
         for each(_loc3_ in this.exchangeSlotArr)
         {
            if(_loc3_.visible)
            {
               if(!_loc3_.hasItem)
               {
                  _loc3_.hasItem = true;
                  _loc4_ = new SlotItem();
                  _loc4_.item = param1;
                  _loc3_.setItem(_loc4_,false,true,true,false);
                  _loc3_.item = param1;
                  return;
               }
               _loc2_++;
            }
         }
         if(_loc2_ >= this.targetGem.num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.34"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function setDefaultUI() : void
      {
      }
      
      public function updateData() : void
      {
      }
      
      public function resetBeExchangeSlot() : void
      {
         var _loc1_:BeExchangeSlot = null;
         for each(_loc1_ in this.exchangeSlotArr)
         {
            _loc1_.resetSlot();
         }
      }
   }
}

