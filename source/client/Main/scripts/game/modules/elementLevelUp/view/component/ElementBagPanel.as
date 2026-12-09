package game.modules.elementLevelUp.view.component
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
   import game.items.framework.interfaces.IElementInterface;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Element;
   import game.manager.AssetManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.user.model.RequestUnEquipADT;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.AlertWindow;
   import mmo.ui.control.window.ConfirmWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class ElementBagPanel extends UISprite
   {
      
      private var _scrollPane:ScrollPane;
      
      private var _pane:UISprite;
      
      private var _theX:int;
      
      private var _theY:int;
      
      private var _slotList:Array;
      
      private var _equipPanel:ElementEquipPanel;
      
      private var _maxExp:int;
      
      private var _confirmWin:ConfirmWindow;
      
      private var _effectMC:MovieClip;
      
      private var _element:ElementItem;
      
      private var _targetElement:ElementItem;
      
      private var _index:int;
      
      private var _moveID:int;
      
      public var selectElement:Slot;
      
      public function ElementBagPanel(param1:ElementEquipPanel)
      {
         super();
         this._slotList = [];
         this._equipPanel = param1;
         this._scrollPane = new ScrollPane(547,180);
         this.addChild(this._scrollPane);
         this._pane = new UISprite();
         this._scrollPane.x = 7;
         this._scrollPane.addToPane(this._pane);
         this._scrollPane.updateUI();
         this._effectMC = AssetManager.getMc("gemInlayEffect");
         this._effectMC.stop();
         this._effectMC.visible = false;
         this._effectMC.mouseEnabled = false;
         this._effectMC.mouseChildren = false;
         this._effectMC.addEventListener(Event.COMPLETE,this.onCompleteHandler);
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         this._effectMC.visible = false;
         this._pane.removeChild(this._effectMC);
      }
      
      private function getElementFromUserBag() : Array
      {
         var condition:Function = null;
         condition = function(param1:game.items.framework.items.Item):Boolean
         {
            return param1.template is IElementInterface;
         };
         return MainData.getInstance().bagData.userBag.getItemsByCondition(condition).sortOn("item_id",Array.NUMERIC);
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Slot = null;
         var _loc4_:RequestUnEquipADT = null;
         var _loc5_:SlotItem = null;
         var _loc6_:AlertWindow = null;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            this._equipPanel.setPointTargetFilter(0);
            _loc2_ = param1.data.split(",");
            if(_loc2_[2] == DragSourceTypeLib.ELEMENT_LEVELUP_EQUIP_PANEL)
            {
               _loc3_ = this._equipPanel.getSlotByClass(int(_loc2_[0]));
               _loc4_ = new RequestUnEquipADT();
               _loc4_.hid = this._equipPanel.heroData.hid;
               _loc5_ = _loc3_.slotItem as SlotItem;
               _loc4_.equipClass = _loc5_.item.template["type"];
               AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_UNEQUIP_ELEMENT,_loc4_);
            }
            else
            {
               if(_loc2_[1] == _loc2_[0] || _loc2_[1] == 0)
               {
                  return;
               }
               this._index = this._slotList.indexOf(param1.target);
               this._targetElement = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as ElementItem;
               this._element = ItemManager.getInstance().getItemInstanceByID(_loc2_[1]) as ElementItem;
               _loc6_ = new AlertWindow("");
               if(this._element.level == Template_Element(this._element.template).max_lv)
               {
                  PopUpCenter.alertWin(HTMLForTextField.getFontTag("[" + this._element.name + "]",ItemQualityInfo.getQualityColor(this._element.quality),12) + Globalization.getString("gem.2"),null,null,true,true);
                  return;
               }
               if(this._targetElement.quality > this._element.quality)
               {
                  PopUpCenter.alertWin(HTMLForTextField.getFontTag("[" + this._targetElement.name + "]",ItemQualityInfo.getQualityColor(this._targetElement.quality),12) + StringUtil.substitute(Globalization.getString("gem.3"),HTMLForTextField.getFontTag("[" + this._element.name + "]",ItemQualityInfo.getQualityColor(this._element.quality),12)),null,null,true,true);
                  return;
               }
               this._confirmWin = new ConfirmWindow(StringUtil.substitute(Globalization.ronghetishi,HTMLForTextField.getFontTag("[" + this._targetElement.name + "]",ItemQualityInfo.getQualityColor(this._targetElement.quality),12),HTMLForTextField.getFontTag("Lv." + this._targetElement.level,ItemQualityInfo.getQualityColor(this._targetElement.quality),12),HTMLForTextField.getFontTag("[" + this._element.name + "]",ItemQualityInfo.getQualityColor(this._element.quality),12),HTMLForTextField.getFontTag("Lv." + this._element.level,ItemQualityInfo.getQualityColor(this._element.quality),12),HTMLForTextField.getFontTag("" + (this._targetElement.baseExp + this._targetElement.exp),ColorLib.green,12)),this.okFun);
               PopUpCenter.addPopUp(Guid.getUID(),this._confirmWin,true,true);
            }
         }
      }
      
      private function okFun() : void
      {
         this._confirmWin.close();
         this._moveID = this._element.item_id;
         AppFacade.instance.sendNotification(NoticeConst.CS_ELEMENT_FUSE,{
            "targetId":this._element.item_id,
            "fusedId":this._targetElement.item_id,
            "hid":0
         });
      }
      
      public function playElementEffect(param1:Array = null) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(param1 != null && param1.length > 0)
         {
            _loc2_ = int(param1.length);
            _loc3_ = int(this._slotList.length);
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_)
               {
                  if(Boolean(((this._slotList[_loc5_] as Slot).slotItem as SlotItem).item) && ((this._slotList[_loc5_] as Slot).slotItem as SlotItem).item.item_id == param1[_loc4_])
                  {
                     this.playShow(this._slotList[_loc5_] as Slot);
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
         this._pane.addChild(mc);
         Core.frameAdv.delayedCall(mc.totalFrames,playEnd);
         mc.x = btn.x + btn.width / 2;
         mc.y = btn.y + btn.height / 2;
         mc.play();
      }
      
      public function getMaxExp(param1:Slot) : int
      {
         var _loc5_:IBasicInterface = null;
         this._maxExp = 0;
         var _loc2_:Array = this.getElementFromUserBag();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = ItemManager.getInstance().getItemTemplate(String((param1.slotItem as SlotItem).item.itemTemplateID));
            if((_loc2_[_loc4_] as ElementItem).level < 2)
            {
               if(param1 != null && (param1.slotItem as SlotItem).item.item_id != _loc2_[_loc4_].item_id)
               {
                  if((_loc2_[_loc4_] as ElementItem).quality <= _loc5_.quality && (_loc2_[_loc4_] as ElementItem).quality < 6)
                  {
                     this._maxExp += (_loc2_[_loc4_] as ElementItem).exp + (_loc2_[_loc4_] as ElementItem).baseExp;
                  }
               }
            }
            _loc4_ += 1;
         }
         return this._maxExp;
      }
      
      public function updataSlot(param1:Boolean) : void
      {
         var elementList:Array;
         var len:int;
         var i:int;
         var slot:ElementLevelUpSlot = null;
         var slotItem:SlotItem = null;
         var isClearSelect:Boolean = param1;
         if(this.selectElement != null && isClearSelect)
         {
            this.selectElement.select = false;
            this.selectElement.filters = [];
            this.selectElement = null;
         }
         elementList = this.getElementFromUserBag();
         len = MainData.getInstance().bagData.userBag.currentGrids;
         this._theX = 25;
         this._theY = -62;
         i = 0;
         while(i < len)
         {
            if(i % 8 == 0)
            {
               this._theX = 25;
               this._theY += 62;
            }
            if(this._slotList[i] == undefined)
            {
               slot = new ElementLevelUpSlot();
            }
            else
            {
               slot = this._slotList[i];
            }
            slot.x = this._theX;
            slot.y = this._theY;
            this._theX += 65;
            slotItem = new SlotItem();
            if(elementList[i])
            {
               if(elementList[i].item_id == this._moveID)
               {
                  this._pane.addChild(this._effectMC);
                  this._effectMC.visible = true;
                  this._effectMC.gotoAndPlay(1);
                  this._effectMC.x = this._slotList[i].x + 25;
                  this._effectMC.y = this._slotList[i].y + 25;
                  this._moveID = 0;
               }
               slotItem.dragSourceType = DragSourceTypeLib.ELEMENT_LEVELUP_BAG_PANEL;
               slotItem.item = elementList[i];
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
                  _equipPanel.setPointTargetFilter(int(Template_Element((_loc2_.slotItem as SlotItem).item.template).type));
               });
            }
            if(!slot.hasEventListener(MouseEvent.MOUSE_DOWN))
            {
               slot.addEventListener(MouseEvent.MOUSE_DOWN,function(param1:MouseEvent):void
               {
                  if(param1.currentTarget is Slot && SlotItem(param1.currentTarget.slotItem).item != null)
                  {
                     if(selectElement != null)
                     {
                        (selectElement as Slot).select = false;
                        selectElement.filters = [];
                     }
                     selectElement = param1.currentTarget as Slot;
                     selectElement.select = true;
                     dispatchEvent(new Event(Event.SELECT));
                  }
               });
            }
            if(!slot.hasEventListener(SlotEvent.DESTROYITEM))
            {
               slot.addEventListener(SlotEvent.DESTROYITEM,function(param1:DataEvent):void
               {
                  _equipPanel.setPointTargetFilter(0);
               });
            }
            if(!slot.hasEventListener(MouseEvent.DOUBLE_CLICK))
            {
               slot.addEventListener(MouseEvent.DOUBLE_CLICK,function(param1:MouseEvent):void
               {
                  if(param1.currentTarget is Slot && SlotItem(param1.currentTarget.slotItem).item != null)
                  {
                     if(selectElement != null)
                     {
                        (selectElement as Slot).select = false;
                        selectElement.filters = [];
                     }
                     selectElement = param1.currentTarget as Slot;
                     selectElement.select = true;
                     dispatchEvent(new MouseEvent(MouseEvent.DOUBLE_CLICK));
                     param1.stopPropagation();
                  }
               });
            }
            slot.setItem(slotItem,true,true,true);
            this._slotList[i] = slot;
            if(this._slotList[i].parent == null)
            {
               if(!slot.hasEventListener(DataEvent.DATA))
               {
                  slot.addEventListener(DataEvent.DATA,this.moveItem_Handler);
               }
               this._pane.addChild(slot);
            }
            i++;
         }
         this._equipPanel.setPointTargetFilter(0);
      }
   }
}

