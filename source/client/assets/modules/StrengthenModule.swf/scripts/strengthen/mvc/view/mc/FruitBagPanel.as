package strengthen.mvc.view.mc
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.bag.BagData;
   import game.drag.DragSourceTypeLib;
   import game.events.BaseEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_DevilFruit;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.bag.ui.BagStateLib;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class FruitBagPanel extends UISprite
   {
      
      public var title:Label;
      
      public var arr:Array = [];
      
      public var bagArr:Array = [];
      
      public var _container:UISprite;
      
      public var flagbol:Boolean = false;
      
      private var _slots:Vector.<Slot>;
      
      private var scrollPane:ScrollPane;
      
      private var win:String;
      
      private var fruit:DevilFruit;
      
      private var tarFruit:DevilFruit;
      
      private var selectSlot:Slot;
      
      private var movieID:int;
      
      private var effectMC:MovieClip;
      
      private var setArr:Array = [];
      
      private var _canPlay:int;
      
      private var fruitNum:Label;
      
      public var expApple:int;
      
      public function FruitBagPanel()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(511,218);
         addChild(_loc1_);
         this._slots = new Vector.<Slot>();
         this.title = new Label(Globalization.getString("Strengthen.114"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = TextFieldAutoSize.CENTER;
         this.title.x = -50;
         this.title.y = 2;
         this.title.width = 510;
         addChild(this.title);
         var _loc2_:UISkin = UIManager.getUISkin("expappleUI");
         _loc2_.setSize(25,25);
         _loc2_.x = 350;
         _loc2_.y = -1;
         addChild(_loc2_);
         this.fruitNum = new Label("0",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.fruitNum.x = 375;
         this.fruitNum.y = 2;
         addChild(this.fruitNum);
         this.scrollPane = new ScrollPane(507,180);
         this.addChild(this.scrollPane);
         this._container = new UISprite();
         this.addChild(this._container);
         this.scrollPane.y = 25;
         this.scrollPane.addToPane(this._container);
         this.scrollPane.updateUI();
         this._container.x = 6;
         this.initSlots(this._container,this._slots);
         this.effectMC = AssetManager.getMc("gemInlayEffect");
         this.effectMC.stop();
         this.effectMC.visible = false;
         this.effectMC.mouseEnabled = false;
         this.effectMC.mouseChildren = false;
         this._container.addChild(this.effectMC);
         this.effectMC.addEventListener(Event.COMPLETE,this.onCompleteHandler);
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         this.effectMC.visible = false;
         this.effectMC.parent && this.effectMC.parent.removeChild(this.effectMC);
      }
      
      public function setFruitNum(param1:int) : void
      {
         this.expApple = param1;
         this.fruitNum.text = this.expApple.toString();
      }
      
      public function uodateFruitNum(param1:int) : void
      {
         this.expApple -= param1;
         this.fruitNum.text = this.expApple.toString();
      }
      
      private function initSlots(param1:UISprite, param2:Vector.<Slot>) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:Slot = null;
         var _loc3_:uint = 0;
         while(_loc3_ < 22)
         {
            _loc4_ = 0;
            while(_loc4_ < 7)
            {
               if(_loc3_ == 21 && _loc4_ > 2)
               {
                  break;
               }
               _loc5_ = new Slot();
               param1.addChild(_loc5_);
               _loc5_.width = BagStateLib.SlotW;
               _loc5_.height = BagStateLib.SlotH;
               _loc5_.x = _loc4_ * (BagStateLib.SlotW + 23) + 7;
               _loc5_.y = _loc3_ * (BagStateLib.SlotH + 15) + 6;
               param2[_loc3_ * 7 + _loc4_] = _loc5_;
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      public function setBagData(param1:BagData, param2:int = 0, param3:int = 0, param4:int = 0) : void
      {
         var _loc7_:Item = null;
         var _loc8_:* = undefined;
         var _loc9_:SlotItem = null;
         var _loc10_:int = 0;
         var _loc11_:uint = 0;
         this._canPlay = param4;
         this.flagbol = param2 == 1 ? true : false;
         if(param3 == 0 && Boolean(param1))
         {
            this.bagArr = [];
            for each(_loc7_ in param1.listGridItems())
            {
               if(_loc7_.template is Template_DevilFruit)
               {
                  _loc8_ = _loc7_.template;
                  _loc9_ = this.getSlotItem(_loc7_,_loc8_);
                  this.bagArr.push(_loc9_);
               }
            }
            this.bagArr.sort(this.userBagSort);
         }
         else
         {
            _loc10_ = 0;
            while(_loc10_ < this.bagArr.length)
            {
               if(SlotItem(this.bagArr[_loc10_]).item.item_id == param3)
               {
                  this.bagArr.splice(_loc10_,1);
                  break;
               }
               _loc10_++;
            }
         }
         var _loc5_:int = 0;
         while(_loc5_ < this.setArr.length - this.bagArr.length)
         {
            if(this.bagArr[_loc5_])
            {
               if(this.setArr.indexOf(SlotItem(this.bagArr[_loc5_]).item.item_id) == -1 && param2 == 1)
               {
                  this.playShow(this.arr[_loc5_]);
               }
            }
            else
            {
               this.playShow(this.arr[_loc5_]);
            }
            _loc5_++;
         }
         this.arr = [];
         this.setArr = [];
         var _loc6_:uint = 0;
         while(_loc6_ < 150)
         {
            _loc11_ = _loc6_ % 150;
            Slot(this._slots[_loc11_]).select = false;
            if(_loc6_ < this.bagArr.length)
            {
               Slot(this._slots[_loc11_]).clearInfo();
               Slot(this._slots[_loc11_]).setItem(this.bagArr[_loc6_],true,true,true);
               Slot(this._slots[_loc11_]).addEventListener(DataEvent.DATA,this.moveItem_Handler);
               Slot(this._slots[_loc11_]).addEventListener(MouseEvent.CLICK,this.onClick);
               Slot(this._slots[_loc11_]).hasEventListener(MouseEvent.DOUBLE_CLICK) && Slot(this._slots[_loc11_]).removeEventListener(MouseEvent.DOUBLE_CLICK,this.clickItem_Handler);
               Slot(this._slots[_loc11_]).addEventListener(MouseEvent.DOUBLE_CLICK,this.clickItem_Handler);
               this.setArr.push(SlotItem(Slot(this._slots[_loc11_]).slotItem).item.item_id);
               if(this.bagArr[_loc6_].item.item_id == this.movieID)
               {
                  if(this.flagbol)
                  {
                     this.scrollPane.nowUpdateUI();
                     this.scrollPane.scrollTo(0);
                     this._container.addChild(this.effectMC);
                     this.effectMC.visible = true;
                     this.effectMC.gotoAndPlay(1);
                     this.effectMC.x = Slot(this._slots[_loc11_]).x + 25;
                     this.effectMC.y = Slot(this._slots[_loc11_]).y + 25;
                     this.movieID = 0;
                  }
               }
               this.arr.push(Slot(this._slots[_loc11_]));
            }
            else
            {
               Slot(this._slots[_loc11_]).clearInfo();
               Slot(this._slots[_loc11_]).setItem(this.getSlotItem(null,null),false,false,true);
               Slot(this._slots[_loc11_]).addEventListener(DataEvent.DATA,this.moveItem_Handler);
               Slot(this._slots[_loc11_]).hasEventListener(MouseEvent.CLICK) && Slot(this._slots[_loc11_]).removeEventListener(MouseEvent.CLICK,this.onClick);
            }
            _loc6_++;
         }
      }
      
      public function playShow(param1:Slot) : void
      {
         var playEnd:Function;
         var mc:MovieClip = null;
         var btn:Slot = param1;
         if(this._canPlay)
         {
            playEnd = function():void
            {
               mc.stop();
               mc.parent && mc.parent.removeChild(mc);
            };
            mc = AssetManager.getMc("ButtonPlay_MC");
            this._container.addChild(mc);
            Core.frameAdv.delayedCall(mc.totalFrames,playEnd);
            mc.x = btn.x + btn.width / 2;
            mc.y = btn.y + btn.height / 2;
            mc.play();
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.arr.length)
         {
            if(this.arr[_loc2_] is Slot)
            {
               this.arr[_loc2_].select = false;
            }
            _loc2_++;
         }
         this.selectSlot = param1.currentTarget as Slot;
         this.selectSlot.select = true;
         dispatchEvent(new BaseEvent("SLTECTFRUIT",this.selectSlot));
         if(SlotItem(this.selectSlot.slotItem).item)
         {
            this.movieID = SlotItem(this.selectSlot.slotItem).item.item_id;
         }
      }
      
      public function userBagSort(param1:Object, param2:Object) : Number
      {
         if(param1.item.template.id < param2.item.template.id)
         {
            return 1;
         }
         if(param1.item.template.id == param2.item.template.id)
         {
            return 0;
         }
         return -1;
      }
      
      private function clickItem_Handler(param1:MouseEvent) : void
      {
         var _loc2_:SlotItem = param1.currentTarget.slotItem;
         dispatchEvent(new BaseEvent("FRUITINSTALL",_loc2_));
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         var _loc2_:Array = null;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            _loc2_ = param1.data.split(",");
            if(_loc2_[2] == DragSourceTypeLib.HEROES_PANEL_FRUIT_INLAY)
            {
               this.tarFruit = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as DevilFruit;
               if(Template_DevilFruit(this.tarFruit.template).canDeleted == 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Strengthen.115"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
               }
               else
               {
                  dispatchEvent(new BaseEvent("FRUITUNINSTALL",this.tarFruit));
               }
               return;
            }
            if(_loc2_[0] == _loc2_[1] || _loc2_[1] == 0)
            {
               return;
            }
            this.tarFruit = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as DevilFruit;
            this.fruit = ItemManager.getInstance().getItemInstanceByID(_loc2_[1]) as DevilFruit;
            if(this.fruit.level == Template_DevilFruit(this.fruit.template).max_lv)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":HTMLForTextField.getFontTag("[" + this.fruit.name + "]",ItemQualityInfo.getQualityColor(this.fruit.quality),12) + Globalization.getString("gem.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(!this.fruit.canUp())
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":HTMLForTextField.getFontTag("[" + this.fruit.name + "]",ItemQualityInfo.getQualityColor(this.fruit.quality),12) + Globalization.getString("Strengthen.128"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(this.tarFruit.quality > this.fruit.quality)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":HTMLForTextField.getFontTag("[" + this.tarFruit.name + "]",ItemQualityInfo.getQualityColor(this.tarFruit.quality),12) + StringUtil.substitute(Globalization.getString("gem.3"),HTMLForTextField.getFontTag("[" + this.fruit.name + "]",ItemQualityInfo.getQualityColor(this.fruit.quality),12)),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(this.tarFruit.mergeAddExp() == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.116"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            this.win = StringUtil.substitute(Globalization.ronghetishi,HTMLForTextField.getFontTag("[" + this.tarFruit.name + "]",ItemQualityInfo.getQualityColor(this.tarFruit.quality),12),HTMLForTextField.getFontTag("Lv." + this.tarFruit.level,ItemQualityInfo.getQualityColor(this.tarFruit.quality),12),HTMLForTextField.getFontTag("[" + this.fruit.name + "]",ItemQualityInfo.getQualityColor(this.fruit.quality),12),HTMLForTextField.getFontTag("Lv." + this.fruit.level,ItemQualityInfo.getQualityColor(this.fruit.quality),12),HTMLForTextField.getFontTag("" + (this.tarFruit.mergeAddExp() + this.tarFruit.exp),ColorLib.green,12));
            PopUpCenter.confirmWin(this.win,this.okFun,null);
         }
      }
      
      private function okFun() : void
      {
         this.movieID = this.fruit.item_id;
         AppFacade.instance.sendNotification(NoticeConst.CS_FRUIT_MERGE,[this.fruit.item_id,this.tarFruit.item_id]);
      }
      
      private function getSlotItem(param1:Item, param2:*) : SlotItem
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.dragSourceType = DragSourceTypeLib.HEROES_PANEL_FRUIT_BAG;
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

