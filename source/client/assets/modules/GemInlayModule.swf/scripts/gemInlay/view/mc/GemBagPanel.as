package gemInlay.view.mc
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.drag.DragSourceTypeLib;
   import game.events.SlotEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IGemInterface;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Gem;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.AlertWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class GemBagPanel extends UISprite
   {
      
      private var scrollPane:ScrollPane;
      
      private var pane:UISprite;
      
      private var theX:int;
      
      private var theY:int;
      
      private var slotList:Array;
      
      private var _equ:EquipedList;
      
      private var _bagEquip:BagEquipList;
      
      private var maxExp:int;
      
      private var win:ConfirmWin;
      
      private var effectMC:MovieClip;
      
      private var gem:Gem;
      
      private var tarGem:Gem;
      
      private var index:int;
      
      private var movieID:int;
      
      public var selectGem:Slot;
      
      public var fuseGemBtn:Button;
      
      public var fuseGemArr:Array = [];
      
      public function GemBagPanel(param1:EquipedList, param2:BagEquipList)
      {
         super();
         this.slotList = [];
         this._equ = param1;
         this._bagEquip = param2;
         this.scrollPane = new ScrollPane(507,180);
         this.addChild(this.scrollPane);
         this.pane = new UISprite();
         this.scrollPane.x = 7;
         this.scrollPane.addToPane(this.pane);
         this.scrollPane.updateUI();
         this.effectMC = AssetManager.getMc("gemInlayEffect");
         this.effectMC.stop();
         this.effectMC.visible = false;
         this.effectMC.mouseEnabled = false;
         this.effectMC.mouseChildren = false;
         this.effectMC.addEventListener(Event.COMPLETE,this.onCompleteHandler);
         this.fuseGemBtn = new Button(Globalization.getString("gem.33"),TextFormatLib.format_0xFFED89_12px,120,UIManager.getMultiUISkin("button3"));
         this.fuseGemBtn.setTextOffset(0,-2);
         this.fuseGemBtn.x = 98;
         this.fuseGemBtn.y = 178;
         addChild(this.fuseGemBtn);
         this.fuseGemBtn.addEventListener(MouseEvent.CLICK,this.fuseGemHandler);
      }
      
      private function fuseGemHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            this.fuseGemArr = [];
            _loc2_ = this.getGemFromUserBag();
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(Gem(_loc2_[_loc3_]).exp == 0 && Gem(_loc2_[_loc3_]).quality == 6)
               {
                  this.fuseGemArr.push(Gem(_loc2_[_loc3_]));
               }
               _loc3_++;
            }
            if(this.fuseGemArr.length > 0)
            {
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("gem.30"),this.fuseGemArr.length),this.okFunction,null,0,true);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("gem.31"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
      }
      
      private function okFunction() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GEM_ALLEXCHANGE,{
            "srcItemIds":Gem(this.fuseGemArr[0]).item_id,
            "targetTempId":int("42005"),
            "num":this.fuseGemArr.length,
            "flag":true
         });
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         this.effectMC.visible = false;
         this.pane.removeChild(this.effectMC);
      }
      
      private function getGemFromUserBag() : Array
      {
         var condition:Function = null;
         condition = function(param1:Item):Boolean
         {
            return param1.template is IGemInterface;
         };
         return MainData.getInstance().bagData.userBag.getItemsByCondition(condition).sortOn("item_id",Array.NUMERIC);
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:EquipmentSlot = null;
         var _loc4_:Slot = null;
         var _loc5_:AlertWindow = null;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            this._equ.setInlayTarget(0);
            _loc2_ = param1.data.split(",");
            if(_loc2_[2] == DragSourceTypeLib.HEROES_PANEL_GEM_INLAY)
            {
               _loc3_ = this._equ.getSlotByIndex(int(_loc2_[0]));
               AppFacade.instance.sendNotification(NoticeConst.GEM_SPLIT,[(_loc3_.slotItem as SlotItem).item.item_id,1]);
            }
            else if(_loc2_[2] == DragSourceTypeLib.HEROES_PANEL_BAG_EQUIP)
            {
               _loc4_ = this._bagEquip.getSlotByIndex(int(_loc2_[0]));
               AppFacade.instance.sendNotification(NoticeConst.GEM_SPLIT,[(_loc4_.slotItem as SlotItem).item.item_id,1]);
            }
            else
            {
               if(_loc2_[1] == _loc2_[0] || _loc2_[1] == 0)
               {
                  return;
               }
               this.index = this.slotList.indexOf(param1.target);
               this.tarGem = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as Gem;
               this.gem = ItemManager.getInstance().getItemInstanceByID(_loc2_[1]) as Gem;
               _loc5_ = new AlertWindow("");
               if(this.gem.level == Template_Gem(this.gem.template).maxLevel)
               {
                  PopUpCenter.alertWin(HTMLForTextField.getFontTag("[" + this.gem.name + "]",ItemQualityInfo.getQualityColor(this.gem.quality),12) + Globalization.getString("gem.2"),null,null,true,true);
                  return;
               }
               if(this.tarGem.quality > this.gem.quality)
               {
                  PopUpCenter.alertWin(HTMLForTextField.getFontTag("[" + this.tarGem.name + "]",ItemQualityInfo.getQualityColor(this.tarGem.quality),12) + StringUtil.substitute(Globalization.getString("gem.3"),HTMLForTextField.getFontTag("[" + this.gem.name + "]",ItemQualityInfo.getQualityColor(this.gem.quality),12)),null,null,true,true);
                  return;
               }
               this.win = new ConfirmWin(StringUtil.substitute(Globalization.ronghetishi,HTMLForTextField.getFontTag("[" + this.tarGem.name + "]",ItemQualityInfo.getQualityColor(this.tarGem.quality),12),HTMLForTextField.getFontTag("Lv." + this.tarGem.level,ItemQualityInfo.getQualityColor(this.tarGem.quality),12),HTMLForTextField.getFontTag("[" + this.gem.name + "]",ItemQualityInfo.getQualityColor(this.gem.quality),12),HTMLForTextField.getFontTag("Lv." + this.gem.level,ItemQualityInfo.getQualityColor(this.gem.quality),12),HTMLForTextField.getFontTag("" + (this.tarGem.baseValue + this.tarGem.exp),ColorLib.green,12)),this.okFun);
               PopUpCenter.addPopUp(Guid.getUID(),this.win,true,true);
            }
         }
      }
      
      private function okFun() : void
      {
         this.win.close();
         this.movieID = this.gem.item_id;
         AppFacade.instance.sendNotification(NoticeConst.GEM_FUSE,[this.gem.item_id,this.tarGem.item_id]);
      }
      
      public function playGemMovie(param1:Array = null) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(param1 != null && param1.length > 0)
         {
            _loc2_ = int(param1.length);
            _loc3_ = int(this.slotList.length);
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_)
               {
                  if(Boolean(((this.slotList[_loc5_] as Slot).slotItem as SlotItem).item) && ((this.slotList[_loc5_] as Slot).slotItem as SlotItem).item.item_id == param1[_loc4_])
                  {
                     this.playShow(this.slotList[_loc5_] as Slot);
                  }
                  _loc5_ += 1;
               }
               _loc4_ += 1;
            }
         }
      }
      
      public function playShow(param1:Slot) : void
      {
         var mc:MovieClip = null;
         var playEnd:Function = null;
         var btn:Slot = param1;
         playEnd = function():void
         {
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
         };
         mc = AssetManager.getMc("ButtonPlay_MC");
         this.pane.addChild(mc);
         Core.frameAdv.delayedCall(mc.totalFrames,playEnd);
         mc.x = btn.x + btn.width / 2;
         mc.y = btn.y + btn.height / 2;
         mc.play();
      }
      
      public function getMaxExp(param1:Slot) : int
      {
         var _loc5_:IBasicInterface = null;
         this.maxExp = 0;
         var _loc2_:Array = this.getGemFromUserBag();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = ItemManager.getInstance().getItemTemplate(String((param1.slotItem as SlotItem).item.itemTemplateID));
            if((_loc2_[_loc4_] as Gem).level < 2)
            {
               if(param1 != null && (param1.slotItem as SlotItem).item.item_id != _loc2_[_loc4_].item_id)
               {
                  if((_loc2_[_loc4_] as Gem).quality <= _loc5_.quality && (_loc2_[_loc4_] as Gem).quality < 6)
                  {
                     this.maxExp += (_loc2_[_loc4_] as Gem).exp + (_loc2_[_loc4_] as Gem).baseValue;
                  }
               }
            }
            _loc4_ += 1;
         }
         return this.maxExp;
      }
      
      public function updataSlot() : void
      {
         var gemList:Array;
         var len:int;
         var i:int;
         var slot:GemSlot = null;
         var slotItem:SlotItem = null;
         if(this.selectGem != null)
         {
            this.selectGem.select = false;
            this.selectGem.filters = [];
            this.selectGem = null;
         }
         gemList = this.getGemFromUserBag();
         len = int(MainData.getInstance().bagData.userBag.currentGrids);
         this.theX = 25;
         this.theY = -62;
         i = 0;
         while(i < len)
         {
            if(i % 7 == 0)
            {
               this.theX = 25;
               this.theY += 62;
            }
            if(this.slotList[i] == undefined)
            {
               slot = new GemSlot();
            }
            else
            {
               slot = this.slotList[i];
            }
            slot.x = this.theX;
            slot.y = this.theY;
            this.theX += 68;
            slotItem = new SlotItem();
            if(gemList[i])
            {
               if(gemList[i].item_id == this.movieID)
               {
                  this.pane.addChild(this.effectMC);
                  this.effectMC.visible = true;
                  this.effectMC.gotoAndPlay(1);
                  this.effectMC.x = this.slotList[i].x + 25;
                  this.effectMC.y = this.slotList[i].y + 25;
                  this.movieID = 0;
               }
               slotItem.dragSourceType = DragSourceTypeLib.HEROES_PANEL_GEM_BAG;
               slotItem.item = gemList[i];
            }
            else
            {
               slot.clearInfo();
            }
            if(!slot.hasEventListener(SlotEvent.START_DRAG))
            {
               slot.addEventListener(SlotEvent.START_DRAG,function(param1:Event):void
               {
                  var _loc2_:Slot = param1.currentTarget as Slot;
                  _equ.setInlayTarget(int(Template_Gem((_loc2_.slotItem as SlotItem).item.template).targetType[0]));
               });
            }
            if(!slot.hasEventListener(MouseEvent.MOUSE_DOWN))
            {
               slot.addEventListener(MouseEvent.MOUSE_DOWN,function(param1:MouseEvent):void
               {
                  if(param1.currentTarget is Slot && SlotItem(param1.currentTarget.slotItem).item != null)
                  {
                     if(selectGem != null)
                     {
                        (selectGem as Slot).select = false;
                        selectGem.filters = [];
                     }
                     selectGem = param1.currentTarget as Slot;
                     selectGem.select = true;
                     dispatchEvent(new Event(Event.SELECT));
                  }
               });
            }
            if(!slot.hasEventListener(SlotEvent.DESTROYITEM))
            {
               slot.addEventListener(SlotEvent.DESTROYITEM,function(param1:DataEvent):void
               {
                  _equ.setInlayTarget(0);
               });
            }
            if(!slot.hasEventListener(MouseEvent.DOUBLE_CLICK))
            {
               slot.addEventListener(MouseEvent.DOUBLE_CLICK,function(param1:MouseEvent):void
               {
                  if(param1.currentTarget is Slot && SlotItem(param1.currentTarget.slotItem).item != null)
                  {
                     if(selectGem != null)
                     {
                        (selectGem as Slot).select = false;
                        selectGem.filters = [];
                     }
                     selectGem = param1.currentTarget as Slot;
                     selectGem.select = true;
                     dispatchEvent(new MouseEvent(MouseEvent.DOUBLE_CLICK));
                     param1.stopPropagation();
                  }
               });
            }
            slot.setItem(slotItem,true,true,true);
            this.slotList[i] = slot;
            if(this.slotList[i].parent == null)
            {
               if(!slot.hasEventListener(DataEvent.DATA))
               {
                  slot.addEventListener(DataEvent.DATA,this.moveItem_Handler);
               }
               this.pane.addChild(slot);
            }
            i++;
         }
         this._equ.setInlayTarget(0);
      }
   }
}

