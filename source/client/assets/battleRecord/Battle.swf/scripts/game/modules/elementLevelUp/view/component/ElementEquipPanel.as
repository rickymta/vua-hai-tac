package game.modules.elementLevelUp.view.component
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.group.HeroDetailData;
   import game.drag.DragSourceTypeLib;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.ElementItem;
   import game.items.framework.templates.Template_Element;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.elementLevelUp.proxy.ElementLevelUpProxy;
   import game.modules.elementLevelUp.view.ElementPourExpWindow;
   import game.modules.user.model.RequestEquipItemADT;
   import game.modules.user.model.RequestUnEquipADT;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.AlertWindow;
   import mmo.ui.control.window.ConfirmWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.ButtonBehavior;
   import util.DisplayHelper;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class ElementEquipPanel extends UISprite
   {
      
      private var _attackSlot:Slot;
      
      private var _windDefendSlot:Slot;
      
      private var _thunderDefendSlot:Slot;
      
      private var _waterDefendSlot:Slot;
      
      private var _fireDefendSlot:Slot;
      
      private var _lifeSlot:Slot;
      
      private var _stateSlot1:Slot;
      
      private var _stateSlot2:Slot;
      
      private var _equipSlotArr:Array = [];
      
      private var _heroData:HeroDetailData;
      
      private var _inlayTFList:Array;
      
      private var _fuseBtn:Button;
      
      public var pourBtn:Button;
      
      private var _elementbagPanel:ElementBagPanel;
      
      private var _confirmWin:ConfirmWindow;
      
      private var _effectMC:MovieClip;
      
      private var _elementItem:ElementItem;
      
      private var _targetElement:ElementItem;
      
      private var _index:int;
      
      private var _currentSlot:Slot;
      
      private var _selectSlot:Slot;
      
      private var _pourExpWin:ElementPourExpWindow;
      
      public var selectElement:Slot;
      
      public function ElementEquipPanel()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc4_:UISkin = null;
         var _loc1_:UISkin = UIManager.getUISkin("elementNameIcon1");
         _loc1_.x = -12;
         _loc1_.y = -8;
         this.addChild(_loc1_);
         this._attackSlot = new Slot(UIManager.getUISkin("elementAttack"));
         this._attackSlot.x = 0;
         this._attackSlot.y = 22;
         this.addChild(this._attackSlot);
         this._equipSlotArr.push(this._attackSlot);
         var _loc2_:UISkin = UIManager.getUISkin("elementNameIcon2");
         _loc2_.x = 53;
         _loc2_.y = -8;
         this.addChild(_loc2_);
         this._windDefendSlot = new Slot(UIManager.getUISkin("elementDefend"));
         this._windDefendSlot.x = 65;
         this._windDefendSlot.y = 22;
         this.addChild(this._windDefendSlot);
         this._equipSlotArr.push(this._windDefendSlot);
         var _loc3_:UISkin = UIManager.getUISkin("elementNameIcon3");
         _loc3_.x = 118;
         _loc3_.y = -8;
         this.addChild(_loc3_);
         this._thunderDefendSlot = new Slot(UIManager.getUISkin("elementDefend"));
         this._thunderDefendSlot.x = 130;
         this._thunderDefendSlot.y = 22;
         this.addChild(this._thunderDefendSlot);
         this._equipSlotArr.push(this._thunderDefendSlot);
         _loc4_ = UIManager.getUISkin("elementNameIcon4");
         _loc4_.x = 183;
         _loc4_.y = -8;
         this.addChild(_loc4_);
         this._waterDefendSlot = new Slot(UIManager.getUISkin("elementDefend"));
         this._waterDefendSlot.x = 195;
         this._waterDefendSlot.y = 22;
         this.addChild(this._waterDefendSlot);
         this._equipSlotArr.push(this._waterDefendSlot);
         var _loc5_:UISkin = UIManager.getUISkin("elementNameIcon5");
         _loc5_.x = 248;
         _loc5_.y = -8;
         this.addChild(_loc5_);
         this._fireDefendSlot = new Slot(UIManager.getUISkin("elementDefend"));
         this._fireDefendSlot.x = 260;
         this._fireDefendSlot.y = 22;
         this.addChild(this._fireDefendSlot);
         this._equipSlotArr.push(this._fireDefendSlot);
         var _loc6_:UISkin = UIManager.getUISkin("elementNameIcon6");
         _loc6_.x = 313;
         _loc6_.y = -8;
         this.addChild(_loc6_);
         this._lifeSlot = new Slot(UIManager.getUISkin("elementLife"));
         this._lifeSlot.x = 325;
         this._lifeSlot.y = 22;
         this.addChild(this._lifeSlot);
         this._equipSlotArr.push(this._lifeSlot);
         var _loc7_:UISkin = UIManager.getUISkin("elementNameIcon7");
         _loc7_.x = 378;
         _loc7_.y = -8;
         this.addChild(_loc7_);
         this._stateSlot1 = new Slot(UIManager.getUISkin("elementSkill"));
         this._stateSlot1.x = 390;
         this._stateSlot1.y = 22;
         this.addChild(this._stateSlot1);
         this._equipSlotArr.push(this._stateSlot1);
         var _loc8_:UISkin = UIManager.getUISkin("elementNameIcon8");
         _loc8_.x = 443;
         _loc8_.y = -8;
         this.addChild(_loc8_);
         this._stateSlot2 = new Slot(UIManager.getUISkin("elementSkill"));
         this._stateSlot2.x = 455;
         this._stateSlot2.y = 22;
         this.addChild(this._stateSlot2);
         this._equipSlotArr.push(this._stateSlot2);
         this._fuseBtn = new Button(Globalization.getString("element.7"),null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this._fuseBtn.x = 425;
         this._fuseBtn.y = 100;
         this._fuseBtn.setToolTip(Globalization.getString("element.8"));
         this._fuseBtn.setTextOffset(0,-2);
         this.addChild(this._fuseBtn);
         ButtonBehavior.setBtnStatus(this._fuseBtn,false);
         this.pourBtn = new Button(Globalization.getString("element.12"),null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this.pourBtn.x = 319;
         this.pourBtn.y = 100;
         this.pourBtn.setToolTip(Globalization.getString("element.11"));
         this.pourBtn.setTextOffset(0,-2);
         this.addChild(this.pourBtn);
         this.pourBtn.filters = [FilterLib.enbaleFilter];
         this.addEventListener(MouseEvent.CLICK,this.onClickHandler);
         this._effectMC = AssetManager.getMc("gemInlayEffect");
         this._effectMC.stop();
         this._effectMC.visible = false;
         this._effectMC.mouseEnabled = false;
         this._effectMC.mouseChildren = false;
         this._effectMC.addEventListener(Event.COMPLETE,this.onCompleteHandler);
      }
      
      private function elementSlotClickHandler(param1:MouseEvent) : void
      {
         if(Boolean(param1.currentTarget is Slot) && Boolean(SlotItem(param1.currentTarget.slotItem)) && SlotItem(param1.currentTarget.slotItem).item != null)
         {
            if(this.selectElement != null)
            {
               (this.selectElement as Slot).select = false;
               this.selectElement.filters = [];
            }
            this.selectElement = param1.currentTarget as Slot;
            this.selectElement.select = true;
            ButtonBehavior.setBtnStatus(this._fuseBtn,true);
            ButtonBehavior.setBtnStatus(this.pourBtn,true);
            if(this._elementbagPanel.selectElement != null)
            {
               this._elementbagPanel.selectElement.filters = [];
               this._elementbagPanel.selectElement.select = false;
               this._elementbagPanel.selectElement = null;
            }
         }
      }
      
      private function elementDoubleClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = this._equipSlotArr.indexOf(param1.currentTarget);
         var _loc3_:Slot = this.getSlotByClass(_loc2_);
         var _loc4_:RequestUnEquipADT = new RequestUnEquipADT();
         _loc4_.hid = this._heroData.hid;
         var _loc5_:SlotItem = _loc3_.slotItem as SlotItem;
         _loc4_.equipClass = _loc5_.item.template["type"];
         AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_UNEQUIP_ELEMENT,_loc4_);
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Slot = null;
         var _loc4_:RequestEquipItemADT = null;
         var _loc5_:ElementItem = null;
         var _loc6_:AlertWindow = null;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            this._index = this._equipSlotArr.indexOf(param1.target);
            this.setPointTargetFilter(0);
            _loc2_ = param1.data.split(",");
            _loc3_ = this.getSlotByClass(this._index);
            if(_loc2_[2] == DragSourceTypeLib.ELEMENT_LEVELUP_EQUIP_PANEL)
            {
               return;
            }
            if(_loc2_[1] == 0)
            {
               _loc4_ = new RequestEquipItemADT();
               _loc4_.hid = this._heroData.hid;
               _loc5_ = ItemManager.getInstance().getItemInstanceByID(int(_loc2_[0])) as ElementItem;
               _loc4_.equipClass = _loc5_.template["type"];
               _loc4_.itemid = _loc5_.item_id;
               _loc4_.item = _loc5_;
               AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_ELEMENT,_loc4_);
            }
            else if(_loc2_[1] != null || _loc2_[1] != undefined)
            {
               this._targetElement = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as ElementItem;
               this._elementItem = ItemManager.getInstance().getItemInstanceByID(_loc2_[1]) as ElementItem;
               _loc6_ = new AlertWindow("");
               if(this._elementItem.level == Template_Element(this._elementItem.template).max_lv)
               {
                  PopUpCenter.alertWin(HTMLForTextField.getFontTag("[" + this._elementItem.name + "]",ItemQualityInfo.getQualityColor(this._elementItem.quality),12) + Globalization.getString("gem.2"),null,null,true,true);
                  return;
               }
               if(this._targetElement.quality > this._elementItem.quality)
               {
                  PopUpCenter.alertWin(HTMLForTextField.getFontTag("[" + this._targetElement.name + "]",ItemQualityInfo.getQualityColor(this._targetElement.quality),12) + StringUtil.substitute(Globalization.getString("gem.3"),HTMLForTextField.getFontTag("[" + this._elementItem.name + "]",ItemQualityInfo.getQualityColor(this._elementItem.quality),12)),null,null,true,true);
                  return;
               }
               this._confirmWin = new ConfirmWindow(StringUtil.substitute(Globalization.ronghetishi,HTMLForTextField.getFontTag("[" + this._targetElement.name + "]",ItemQualityInfo.getQualityColor(this._targetElement.quality),12),HTMLForTextField.getFontTag("Lv." + this._targetElement.level,ItemQualityInfo.getQualityColor(this._targetElement.quality),12),HTMLForTextField.getFontTag("[" + this._elementItem.name + "]",ItemQualityInfo.getQualityColor(this._elementItem.quality),12),HTMLForTextField.getFontTag("Lv." + this._elementItem.level,ItemQualityInfo.getQualityColor(this._elementItem.quality),12),HTMLForTextField.getFontTag("" + (this._targetElement.baseExp + this._targetElement.exp),ColorLib.green,12)),this.okFun);
               PopUpCenter.addPopUp(Guid.getUID(),this._confirmWin,true,true);
            }
         }
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ElementItem = null;
         var _loc4_:ElementItem = null;
         var _loc5_:ElementLevelUpProxy = null;
         if(param1.target == this._fuseBtn)
         {
            if(this.selectElement == null && this._elementbagPanel.selectElement == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("element.4")});
            }
            else if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
            {
               if(this.selectElement != null)
               {
                  _loc3_ = (this.selectElement.slotItem as SlotItem).item as ElementItem;
                  this._selectSlot = this.selectElement;
                  _loc2_ = this._elementbagPanel.getMaxExp(this.selectElement);
               }
               else if(this._elementbagPanel.selectElement != null)
               {
                  _loc3_ = (this._elementbagPanel.selectElement.slotItem as SlotItem).item as ElementItem;
                  this._selectSlot = this._elementbagPanel.selectElement;
                  _loc2_ = this._elementbagPanel.getMaxExp(this._elementbagPanel.selectElement);
               }
               if(_loc3_.level == Template_Element(_loc3_.template).max_lv)
               {
                  PopUpCenter.alertWin(HTMLForTextField.getFontTag("[" + _loc3_.name + "]",ItemQualityInfo.getQualityColor(_loc3_.quality),12) + Globalization.getString("gem.2"),null,null,true,true);
                  return;
               }
               if(_loc2_ == 0)
               {
                  PopUpCenter.alertWin(Globalization.getString("element.5"),null,null,true);
                  return;
               }
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("element.6"),_loc3_.name,_loc2_),this.okFunFuseAll,null,0,true);
            }
         }
         else if(param1.target == this.pourBtn)
         {
            if(this.selectElement == null && this._elementbagPanel.selectElement == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("gem.18")});
            }
            else
            {
               if(this.selectElement != null)
               {
                  _loc4_ = (this.selectElement.slotItem as SlotItem).item as ElementItem;
                  this._selectSlot = this.selectElement;
               }
               else if(this._elementbagPanel.selectElement != null)
               {
                  _loc4_ = (this._elementbagPanel.selectElement.slotItem as SlotItem).item as ElementItem;
                  this._selectSlot = this._elementbagPanel.selectElement;
               }
               if(_loc4_.level == Template_Element(_loc4_.template).max_lv)
               {
                  PopUpCenter.alertWin(HTMLForTextField.getFontTag("[" + _loc4_.name + "]",ItemQualityInfo.getQualityColor(_loc4_.quality),12) + Globalization.getString("element.10"),null,null,true,true);
                  return;
               }
               if(PopUpCenter.containsWin(ElementPourExpWindow.WIN_NAME))
               {
                  PopUpCenter.removePopUp(ElementPourExpWindow.WIN_NAME);
               }
               else
               {
                  PopUpCenter.addPopUp(ElementPourExpWindow.WIN_NAME,this._pourExpWin,true,true);
               }
               _loc5_ = AppFacade.instance.retrieveProxy(ElementLevelUpProxy.NAME) as ElementLevelUpProxy;
               if(this.selectElement != null)
               {
                  this._pourExpWin.setPourElementInfo((this.selectElement.slotItem as SlotItem).item.item_id,this._heroData.hid,_loc5_.elementExp);
               }
               else if(this._elementbagPanel.selectElement != null)
               {
                  this._pourExpWin.setPourElementInfo((this._elementbagPanel.selectElement.slotItem as SlotItem).item.item_id,0,_loc5_.elementExp);
               }
            }
         }
      }
      
      private function onBagSelectHandler(param1:Event) : void
      {
         if(this._elementbagPanel.selectElement != null)
         {
            if(this.selectElement != null)
            {
               this.selectElement.select = false;
               this.selectElement.filters = [];
               this.selectElement = null;
            }
            ButtonBehavior.setBtnStatus(this._fuseBtn,true);
            ButtonBehavior.setBtnStatus(this.pourBtn,true);
         }
         else
         {
            ButtonBehavior.setBtnStatus(this._fuseBtn,false);
            ButtonBehavior.setBtnStatus(this.pourBtn,false);
         }
      }
      
      private function onBagDoubleClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Slot = null;
         var _loc3_:int = 0;
         var _loc4_:ElementItem = null;
         var _loc5_:RequestEquipItemADT = null;
         if(!this.visible)
         {
            return;
         }
         if(this._elementbagPanel.selectElement != null)
         {
            if(this.selectElement != null)
            {
               this.selectElement.select = false;
               this.selectElement.filters = [];
               this.selectElement = null;
            }
            ButtonBehavior.setBtnStatus(this._fuseBtn,true);
            _loc2_ = this._elementbagPanel.selectElement as Slot;
            _loc3_ = int(ElementItem((_loc2_.slotItem as SlotItem).item).type);
            if(_loc3_ == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("element.18"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            _loc4_ = (_loc2_.slotItem as SlotItem).item as ElementItem;
            _loc5_ = new RequestEquipItemADT();
            _loc5_.hid = this._heroData.hid;
            _loc5_.equipClass = _loc3_;
            _loc5_.itemid = _loc4_.item_id;
            _loc5_.item = _loc4_;
            AppFacade.instance.sendNotification(NoticeConst.CS_REQUEST_EQUIP_ELEMENT,_loc5_);
         }
      }
      
      private function refreshEquip() : void
      {
         if(this.selectElement != null)
         {
            this.selectElement.select = false;
            this.selectElement.filters = [];
            this.selectElement = null;
         }
         if(this._fuseBtn != null)
         {
            ButtonBehavior.setBtnStatus(this._fuseBtn,false);
         }
         if(this._fuseBtn != null)
         {
            ButtonBehavior.setBtnStatus(this.pourBtn,false);
         }
         if(this.heroData)
         {
            this.setEquip(this._attackSlot,0);
            this.setEquip(this._windDefendSlot,1);
            this.setEquip(this._thunderDefendSlot,2);
            this.setEquip(this._waterDefendSlot,3);
            this.setEquip(this._fireDefendSlot,4);
            this.setEquip(this._lifeSlot,5);
            this.setEquip(this._stateSlot1,6);
            this.setEquip(this._stateSlot2,7);
         }
      }
      
      private function setEquip(param1:Slot, param2:int) : void
      {
         var _loc3_:ElementItem = null;
         var _loc4_:SlotItem = null;
         var _loc5_:SlotItem = null;
         param1.clearInfo();
         (this._equipSlotArr[param2] as Slot).clearInfo();
         if(Boolean(this.heroData) && Boolean(param1))
         {
            (this._inlayTFList[param2] as Label).setText("");
            _loc3_ = this.heroData.getElementAt(param2 + 1) as ElementItem;
            _loc4_ = new SlotItem();
            _loc4_.item = _loc3_;
            _loc4_.gid = param2;
            _loc4_.dragSourceType = DragSourceTypeLib.ELEMENT_LEVELUP_EQUIP_PANEL;
            param1.setItem(_loc4_,true,true,true,false);
            if(this.selectElement != null)
            {
               this.selectElement.select = false;
               this.selectElement = null;
               ButtonBehavior.setBtnStatus(this._fuseBtn,false);
               ButtonBehavior.setBtnStatus(this.pourBtn,true);
            }
            if(_loc3_ != null)
            {
               (this._inlayTFList[param2] as Label).setText("Lv." + (_loc4_.item as ElementItem).level);
            }
            else
            {
               (this._equipSlotArr[param2] as Slot).clearInfo();
            }
         }
      }
      
      private function okFunFuseAll() : void
      {
         var _loc1_:ElementItem = null;
         if(this.selectElement != null)
         {
            _loc1_ = (this.selectElement.slotItem as SlotItem).item as ElementItem;
            AppFacade.instance.sendNotification(NoticeConst.CS_ELEMENT_FUSE_ALL,{
               "elementId":_loc1_.item_id,
               "hid":this._heroData.hid
            });
         }
         else if(this._elementbagPanel.selectElement != null)
         {
            _loc1_ = (this._elementbagPanel.selectElement.slotItem as SlotItem).item as ElementItem;
            AppFacade.instance.sendNotification(NoticeConst.CS_ELEMENT_FUSE_ALL,{
               "elementId":_loc1_.item_id,
               "hid":0
            });
         }
         this._selectSlot.parent.addChild(this._effectMC);
         this._effectMC.visible = true;
         this._effectMC.gotoAndPlay(1);
         this._effectMC.x = this._selectSlot.x + 25;
         this._effectMC.y = this._selectSlot.y + 25;
      }
      
      private function okFun() : void
      {
         this._confirmWin.close();
         this.addChild(this._effectMC);
         this._effectMC.visible = true;
         this._effectMC.gotoAndPlay(1);
         this._effectMC.x = this._equipSlotArr[this._index].x + 25;
         this._effectMC.y = this._equipSlotArr[this._index].y + 25;
         AppFacade.instance.sendNotification(NoticeConst.CS_ELEMENT_FUSE,{
            "targetId":this._elementItem.item_id,
            "fusedId":this._targetElement.item_id,
            "hid":this._heroData.hid
         });
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         this._effectMC.visible = false;
         this._effectMC.parent.removeChild(this._effectMC);
      }
      
      public function show(param1:ElementBagPanel, param2:ElementPourExpWindow) : void
      {
         var _loc7_:Slot = null;
         var _loc8_:TextFormat = null;
         var _loc9_:Label = null;
         this._pourExpWin = param2;
         this._elementbagPanel = param1;
         this._elementbagPanel.addEventListener(Event.SELECT,this.onBagSelectHandler);
         this._elementbagPanel.addEventListener(MouseEvent.DOUBLE_CLICK,this.onBagDoubleClickHandler);
         var _loc3_:int = 0;
         var _loc4_:int = 70;
         this._inlayTFList = [];
         var _loc5_:int = int(this._equipSlotArr.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = this._equipSlotArr[_loc6_];
            _loc7_.addEventListener(MouseEvent.CLICK,this.elementSlotClickHandler);
            _loc7_.addEventListener(MouseEvent.DOUBLE_CLICK,this.elementDoubleClickHandler);
            _loc7_.addEventListener(DataEvent.DATA,this.moveItem_Handler);
            _loc7_.setItem(new SlotItem(),true,true,true,false);
            _loc8_ = TextFormatLib.format_Verdana_0xFFB932_12px;
            _loc8_.align = "center";
            _loc9_ = new Label("Lv.1",_loc8_,[FilterLib.glow_0x272727],false);
            _loc9_.x = _loc3_ + _loc6_ * 65 - 28;
            _loc9_.y = _loc4_;
            _loc9_.mouseEnabled = false;
            this.addChild(_loc9_);
            this._inlayTFList.push(_loc9_);
            _loc6_++;
         }
      }
      
      public function getSlotByClass(param1:int) : Slot
      {
         switch(param1)
         {
            case 0:
               return this._attackSlot;
            case 1:
               return this._windDefendSlot;
            case 2:
               return this._thunderDefendSlot;
            case 3:
               return this._waterDefendSlot;
            case 4:
               return this._fireDefendSlot;
            case 5:
               return this._lifeSlot;
            case 6:
               return this._stateSlot1;
            case 7:
               return this._stateSlot2;
            default:
               return null;
         }
      }
      
      private function removeUI() : void
      {
         DisplayHelper.removeFromStage(this._attackSlot);
         DisplayHelper.removeFromStage(this._windDefendSlot);
         DisplayHelper.removeFromStage(this._thunderDefendSlot);
         DisplayHelper.removeFromStage(this._waterDefendSlot);
         DisplayHelper.removeFromStage(this._fireDefendSlot);
         DisplayHelper.removeFromStage(this._lifeSlot);
         DisplayHelper.removeFromStage(this._stateSlot1);
         DisplayHelper.removeFromStage(this._stateSlot2);
         if(this._currentSlot)
         {
            this._currentSlot.filters = [];
            this._currentSlot = null;
         }
         this._attackSlot && this._attackSlot.dispose();
         this._windDefendSlot && this._windDefendSlot.dispose();
         this._thunderDefendSlot && this._thunderDefendSlot.dispose();
         this._waterDefendSlot && this._waterDefendSlot.dispose();
         this._fireDefendSlot && this._fireDefendSlot.dispose();
         this._lifeSlot && this._lifeSlot.dispose();
         this._stateSlot1 && this._stateSlot1.dispose();
         this._stateSlot2 && this._stateSlot2.dispose();
         this._attackSlot = null;
         this._windDefendSlot = null;
         this._thunderDefendSlot = null;
         this._waterDefendSlot = null;
         this._fireDefendSlot = null;
         this._lifeSlot = null;
         this._stateSlot1 = null;
         this._stateSlot2 = null;
      }
      
      override public function dispose() : void
      {
         this.removeUI();
         this._heroData = null;
         this._effectMC.removeEventListener(Event.COMPLETE,this.onCompleteHandler);
         super.dispose();
      }
      
      private function onDataChane(param1:Boolean) : void
      {
         this.refreshEquip();
      }
      
      public function set heroData(param1:HeroDetailData) : void
      {
         this._heroData = param1;
         this.refreshEquip();
      }
      
      public function get heroData() : HeroDetailData
      {
         return this._heroData;
      }
      
      public function setPointTargetFilter(param1:int) : void
      {
         var _loc2_:int = int(this._equipSlotArr.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            (this._equipSlotArr[_loc3_] as Slot).filters = [];
            _loc3_++;
         }
         switch(param1)
         {
            case 1:
               (this._equipSlotArr[0] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 2:
               (this._equipSlotArr[1] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 3:
               (this._equipSlotArr[2] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 4:
               (this._equipSlotArr[3] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 5:
               (this._equipSlotArr[4] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 6:
               (this._equipSlotArr[5] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 7:
               (this._equipSlotArr[6] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 8:
               (this._equipSlotArr[7] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
         }
      }
   }
}

