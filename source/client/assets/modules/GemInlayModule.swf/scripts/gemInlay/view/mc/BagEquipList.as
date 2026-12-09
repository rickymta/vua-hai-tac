package gemInlay.view.mc
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.data.MainData;
   import game.drag.DragSourceTypeLib;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Gem;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import gemInlay.config.GemInlayManager;
   import gemInlay.view.PourExpWindow;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class BagEquipList extends UISprite
   {
      
      private var _gembagPanel:GemBagPanel;
      
      private var bagEquipList:Array;
      
      private var _equipList:Array;
      
      private var _inlayList:Array;
      
      private var _inlayTFList:Array;
      
      private var fuseBtn:Button;
      
      private var effectMC:MovieClip;
      
      private var page:PageNavigator;
      
      private var pageRows:int = 7;
      
      private var selectGem:Slot;
      
      public var pourBtn:Button;
      
      private var _pourExpWin:PourExpWindow;
      
      private var index:int;
      
      private var tarGem:Gem;
      
      private var gem:Gem;
      
      private var win:PopUpWindow;
      
      private var selectSlot:Slot;
      
      public function BagEquipList()
      {
         super();
         this.addUI();
      }
      
      private function setPourBtn(param1:Boolean) : void
      {
         var _loc2_:int = int(MainData.getInstance().groupData.roleModle.level);
         if(_loc2_ >= GemInlayManager.OPEN_POUR_LEVEL)
         {
            if(param1)
            {
               this.pourBtn.filters = [];
               BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.pourBtn);
               this.pourBtn.setToolTip(Globalization.getString("gem.15"));
            }
            else
            {
               this.pourBtn.filters = [FilterLib.enbaleFilter];
               BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.pourBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
               this.pourBtn.setToolTip(Globalization.getString("gem.24"));
            }
         }
         else
         {
            this.pourBtn.filters = [FilterLib.enbaleFilter];
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.pourBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
            this.pourBtn.setToolTip(Globalization.getString("gem.16"));
         }
      }
      
      private function addUI() : void
      {
         var thex:int;
         var they:int;
         var z:int;
         var i:int;
         var equSlot:Slot = null;
         var item:Slot = null;
         var textFormat:TextFormat = null;
         var tf:Label = null;
         this._equipList = [];
         thex = 0;
         they = 12;
         z = 0;
         while(z < 7)
         {
            equSlot = new Slot();
            equSlot.x = thex;
            equSlot.y = they;
            this.addChild(equSlot);
            thex += 70;
            this._equipList[this._equipList.length] = equSlot;
            z += 1;
         }
         this._inlayList = [];
         this._inlayTFList = [];
         thex = 0;
         they = 82;
         i = 0;
         while(i < 7)
         {
            item = new Slot(UIManager.getUISkin("baoshiSlot"));
            item.x = thex + i * 70;
            item.y = they;
            this.addChild(item);
            item.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
            {
               if(param1.currentTarget is Slot && SlotItem(param1.currentTarget.slotItem).item !== null)
               {
                  if(selectGem != null)
                  {
                     (selectGem as Slot).select = false;
                     selectGem.filters = [];
                  }
                  selectGem = param1.currentTarget as Slot;
                  selectGem.select = true;
                  fuseBtn.filters = [];
                  BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,fuseBtn);
                  setPourBtn(true);
                  if(_gembagPanel.selectGem != null)
                  {
                     _gembagPanel.selectGem.filters = [];
                     _gembagPanel.selectGem.select = false;
                     _gembagPanel.selectGem = null;
                  }
               }
            });
            item.addEventListener(MouseEvent.DOUBLE_CLICK,function(param1:MouseEvent):void
            {
               var _loc2_:int = _inlayList.indexOf(param1.currentTarget);
               var _loc3_:Slot = getSlotByIndex(_loc2_);
               AppFacade.instance.sendNotification(NoticeConst.GEM_SPLIT,[(_loc3_.slotItem as SlotItem).item.item_id,1]);
            });
            this._inlayList[this._inlayList.length] = item;
            item.addEventListener(DataEvent.DATA,this.moveItem_Handler);
            item.setItem(new SlotItem(),true,true,true,false);
            textFormat = TextFormatLib.format_Verdana_0xFFB932_12px;
            textFormat.align = "center";
            tf = new Label("Lv.1",textFormat,[FilterLib.glow_0x272727],false);
            tf.x = thex + i * 70 - 28;
            tf.y = they + 47;
            this.addChild(tf);
            this._inlayTFList.push(tf);
            i += 1;
         }
         this.fuseBtn = new Button(Globalization.yijianronghe,null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this.fuseBtn.x = 380;
         this.fuseBtn.y = 150;
         this.fuseBtn.setTextOffset(0,-2);
         this.fuseBtn.setToolTip(Globalization.xianxuanzetishi);
         this.addChild(this.fuseBtn);
         this.fuseBtn.filters = [FilterLib.enbaleFilter];
         this.pourBtn = new Button(Globalization.getString("gem.17"),null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this.pourBtn.x = 274;
         this.pourBtn.y = 150;
         this.pourBtn.setToolTip(Globalization.getString("gem.24"));
         this.pourBtn.setTextOffset(0,-2);
         this.addChild(this.pourBtn);
         this.pourBtn.filters = [FilterLib.enbaleFilter];
         BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.fuseBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
         BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.pourBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
         this.addEventListener(MouseEvent.CLICK,this.onClickHandler);
         this.effectMC = AssetManager.getMc("gemInlayEffect");
         this.effectMC.stop();
         this.effectMC.visible = false;
         this.effectMC.mouseEnabled = false;
         this.effectMC.mouseChildren = false;
         this.effectMC.addEventListener(Event.COMPLETE,this.onCompleteHandler);
         this.page = new PageNavigator();
         this.page.x = 120;
         this.page.y = 150;
         this.page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this.addChild(this.page);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         if(this.selectGem != null)
         {
            this.selectGem.select = false;
            this.selectGem.filters = [];
            this.selectGem = null;
         }
         this.fuseBtn.filters = [FilterLib.enbaleFilter];
         BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.fuseBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
         this.updataSlot();
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         this.effectMC.visible = false;
         this.effectMC.parent.removeChild(this.effectMC);
      }
      
      private function onSelectHandler(param1:Event) : void
      {
         if(this._gembagPanel.selectGem != null)
         {
            if(this.selectGem != null)
            {
               this.selectGem.select = false;
               this.selectGem.filters = [];
               this.selectGem = null;
            }
            this.fuseBtn.filters = [];
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.fuseBtn);
            this.setPourBtn(true);
         }
         else
         {
            this.fuseBtn.filters = [FilterLib.enbaleFilter];
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.fuseBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
            this.setPourBtn(false);
         }
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         this.index = this._inlayList.indexOf(param1.target);
         var _loc2_:Array = param1.data.split(",");
         var _loc3_:Slot = this.getSlotByIndex(this.index);
         if((_loc3_.slotItem as SlotItem).item == null)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.meizhuangbeiwuxiangqian});
         }
         else
         {
            if(_loc2_[2] == DragSourceTypeLib.HEROES_PANEL_BAG_EQUIP)
            {
               return;
            }
            if(_loc2_[1] == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.GEM_ENCHASE,[(_loc3_.slotItem as SlotItem).item.item_id,_loc2_[0],1]);
            }
            else if(_loc2_[1] != null || _loc2_[1] != undefined)
            {
               this.tarGem = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as Gem;
               this.gem = ItemManager.getInstance().getItemInstanceByID(_loc2_[1]) as Gem;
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
         this.addChild(this.effectMC);
         this.effectMC.visible = true;
         this.effectMC.gotoAndPlay(1);
         this.effectMC.x = this._inlayList[this.index].x + 25;
         this.effectMC.y = this._inlayList[this.index].y + 25;
         AppFacade.instance.sendNotification(NoticeConst.GEM_FUSE,[this.gem.item_id,this.tarGem.item_id]);
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Gem = null;
         var _loc4_:Gem = null;
         if(param1.target == this.fuseBtn)
         {
            if(this.selectGem == null && this._gembagPanel.selectGem == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.xuanzeronghe});
            }
            else
            {
               if(this.selectGem != null)
               {
                  _loc3_ = (this.selectGem.slotItem as SlotItem).item as Gem;
                  this.selectSlot = this.selectGem;
                  _loc2_ = this._gembagPanel.getMaxExp(this.selectGem);
               }
               else if(this._gembagPanel.selectGem != null)
               {
                  _loc3_ = (this._gembagPanel.selectGem.slotItem as SlotItem).item as Gem;
                  this.selectSlot = this._gembagPanel.selectGem;
                  _loc2_ = this._gembagPanel.getMaxExp(this._gembagPanel.selectGem);
               }
               if(_loc3_.level == Template_Gem(_loc3_.template).maxLevel)
               {
                  PopUpCenter.alertWin(HTMLForTextField.getFontTag("[" + _loc3_.name + "]",ItemQualityInfo.getQualityColor(_loc3_.quality),12) + Globalization.getString("gem.2"),null,null,true,true);
                  return;
               }
               if(_loc2_ == 0)
               {
                  PopUpCenter.alertWin(Globalization.getString("gem.4"),null,null,true);
                  return;
               }
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.yijianronghetishi,_loc3_.name,_loc2_),this.okFunFuseAll,null,0,true);
            }
         }
         else if(param1.target == this.pourBtn)
         {
            if(this.selectGem == null && this._gembagPanel.selectGem == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("gem.18")});
            }
            else
            {
               if(this.selectGem != null)
               {
                  _loc4_ = (this.selectGem.slotItem as SlotItem).item as Gem;
                  this.selectSlot = this.selectGem;
               }
               else if(this._gembagPanel.selectGem != null)
               {
                  _loc4_ = (this._gembagPanel.selectGem.slotItem as SlotItem).item as Gem;
                  this.selectSlot = this._gembagPanel.selectGem;
               }
               if(_loc4_.level == Template_Gem(_loc4_.template).maxLevel)
               {
                  PopUpCenter.alertWin(HTMLForTextField.getFontTag("[" + _loc4_.name + "]",ItemQualityInfo.getQualityColor(_loc4_.quality),12) + Globalization.getString("gem.10"),null,null,true,true);
                  return;
               }
               if(PopUpCenter.containsWin(PourExpWindow.WIN_NAME))
               {
                  PopUpCenter.removePopUp(PourExpWindow.WIN_NAME);
               }
               else
               {
                  PopUpCenter.addPopUp(PourExpWindow.WIN_NAME,this._pourExpWin,true,true);
               }
               if(this.selectGem != null)
               {
                  this._pourExpWin.setPourGemInfo((this.selectGem.slotItem as SlotItem).item.item_id);
               }
               else if(this._gembagPanel.selectGem != null)
               {
                  this._pourExpWin.setPourGemInfo((this._gembagPanel.selectGem.slotItem as SlotItem).item.item_id);
               }
            }
         }
      }
      
      private function okFunFuseAll() : void
      {
         if(this.selectGem != null)
         {
            AppFacade.instance.sendNotification(NoticeConst.GEM_FUSE_ALL,(this.selectGem.slotItem as SlotItem).item.item_id);
         }
         else if(this._gembagPanel.selectGem != null)
         {
            AppFacade.instance.sendNotification(NoticeConst.GEM_FUSE_ALL,(this._gembagPanel.selectGem.slotItem as SlotItem).item.item_id);
         }
         this.selectSlot.parent.addChild(this.effectMC);
         this.effectMC.visible = true;
         this.effectMC.gotoAndPlay(1);
         this.effectMC.x = this.selectSlot.x + 25;
         this.effectMC.y = this.selectSlot.y + 25;
      }
      
      public function show(param1:GemBagPanel, param2:PourExpWindow) : void
      {
         this._pourExpWin = param2;
         this._gembagPanel = param1;
         this._gembagPanel.addEventListener(Event.SELECT,this.onSelectHandler);
      }
      
      public function updateData() : void
      {
         this.updataSlot();
      }
      
      private function updataSlot(param1:Object = null) : void
      {
         var _loc5_:SlotItem = null;
         var _loc6_:SlotItem = null;
         if(this.selectGem != null)
         {
            this.selectGem.select = false;
            this.selectGem.filters = [];
            this.selectGem = null;
         }
         var _loc2_:Array = this.getEquipFromUserBag();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         while(_loc7_ < this._inlayList.length)
         {
            (this._inlayTFList[_loc7_] as Label).setText("");
            _loc6_ = new SlotItem();
            _loc6_.item = null;
            (this._inlayList[_loc7_] as Slot).setItem(_loc6_,true,true,true,false);
            (this._inlayList[_loc7_] as Slot).setSlotbg(UIManager.getUISkin("weikaiqiSlot"));
            _loc7_ += 1;
         }
         this.page.totalPage = Math.ceil(_loc3_ / this.pageRows);
         if(this.page.totalPage == 0)
         {
            this.page.totalPage = 1;
         }
         if(this.page.currentPage > this.page.totalPage)
         {
            this.page.currentPage = this.page.totalPage;
         }
         var _loc8_:int = (this.page.currentPage - 1) * this.pageRows;
         while(_loc8_ < this.page.currentPage * this.pageRows)
         {
            _loc5_ = new SlotItem();
            if(_loc8_ < _loc3_)
            {
               _loc5_.item = _loc2_[_loc8_];
               (this._equipList[_loc4_] as Slot).setItem(_loc5_,true,false,false,false);
               if(_loc2_[_loc8_].arm_enchanse.length > 0)
               {
                  _loc6_ = new SlotItem();
                  _loc6_.item = _loc2_[_loc8_].arm_enchanse[0];
                  _loc6_.gid = _loc4_;
                  _loc6_.dragSourceType = DragSourceTypeLib.HEROES_PANEL_BAG_EQUIP;
                  (this._inlayList[_loc4_] as Slot).setItem(_loc6_,true,true,true,false);
                  (this._inlayTFList[_loc4_] as Label).setText("Lv." + (_loc6_.item as Gem).level);
               }
               else
               {
                  (this._inlayTFList[_loc4_] as Label).setText("");
                  if(_loc2_[_loc8_].getCurrentMaxSlotNum() == 0)
                  {
                     (this._inlayList[_loc4_] as Slot).clearInfo();
                     (this._inlayList[_loc4_] as Slot).setSlotbg(UIManager.getUISkin("weikaiqiSlot"));
                  }
                  else
                  {
                     (this._inlayList[_loc4_] as Slot).clearInfo();
                     (this._inlayList[_loc4_] as Slot).setSlotbg(UIManager.getUISkin("baoshiSlot"));
                  }
               }
            }
            else
            {
               _loc5_.item = null;
               (this._equipList[_loc4_] as Slot).setItem(_loc5_,false,false,false,false);
            }
            _loc4_ += 1;
            _loc8_ += 1;
         }
      }
      
      private function getEquipFromUserBag() : Array
      {
         var condition:Function = null;
         condition = function(param1:Item):Boolean
         {
            return param1.template is IEquipmentInterface;
         };
         return MainData.getInstance().bagData.userBag.getItemsByCondition(condition).sortOn("item_id",Array.NUMERIC);
      }
      
      public function getSlotByIndex(param1:int) : Slot
      {
         return this._equipList[param1];
      }
   }
}

