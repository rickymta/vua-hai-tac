package gemInlay.view.mc
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroEquipmens;
   import game.drag.DragSourceTypeLib;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Gem;
   import game.items.framework.templates.Template_Gem;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import gemInlay.config.GemInlayManager;
   import gemInlay.view.PourExpWindow;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.AlertWindow;
   import mmo.utils.Guid;
   import mx.binding.utils.BindingUtils;
   import mx.binding.utils.ChangeWatcher;
   import mx.utils.StringUtil;
   import util.DisplayHelper;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class EquipedList extends UISprite
   {
      
      private var hat:EquipmentSlot;
      
      private var mantle:EquipmentSlot;
      
      private var weapon:EquipmentSlot;
      
      private var cloth:EquipmentSlot;
      
      private var book:EquipmentSlot;
      
      private var ring:EquipmentSlot;
      
      private var necklace:EquipmentSlot;
      
      private var _heroData:HeroDetailData;
      
      private var _hasIni:Boolean;
      
      private var _inlayList:Array;
      
      private var _inlayTFList:Array;
      
      public var selectGem:Slot;
      
      private var _fuseBtn:Button;
      
      public var pourBtn:Button;
      
      private var _maxExp:int;
      
      private var _gembagPanel:GemBagPanel;
      
      private var win:ConfirmWin;
      
      private var effectMC:MovieClip;
      
      private var gem:Gem;
      
      private var tarGem:Gem;
      
      private var index:int;
      
      public var selectHero:int;
      
      private var _pourExpWin:PourExpWindow;
      
      private var selectSlot:Slot;
      
      private var currentSlot:EquipmentSlot;
      
      private var changeWatcher:ChangeWatcher;
      
      public function EquipedList()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("maozi");
         _loc1_.x = 10;
         _loc1_.y = 0;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("pifeng");
         _loc2_.x = 80;
         _loc2_.y = 0;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("yifu");
         _loc3_.x = 150;
         _loc3_.y = 0;
         this.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("xianglian");
         _loc4_.x = 220;
         _loc4_.y = 0;
         this.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("wuqi");
         _loc5_.x = 290;
         _loc5_.y = 0;
         this.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("jiezhi");
         _loc6_.x = 360;
         _loc6_.y = 0;
         this.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("moqi");
         _loc7_.x = 430;
         _loc7_.y = 0;
         this.addChild(_loc7_);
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
      
      public function show(param1:GemBagPanel, param2:PourExpWindow) : void
      {
         var thex:int;
         var they:int;
         var i:int;
         var item:Slot = null;
         var textFormat:TextFormat = null;
         var tf:Label = null;
         var bagPanel:GemBagPanel = param1;
         var pourExpWin:PourExpWindow = param2;
         this._pourExpWin = pourExpWin;
         this._gembagPanel = bagPanel;
         this._gembagPanel.addEventListener(Event.SELECT,this.onSelectHandler);
         this._gembagPanel.addEventListener(MouseEvent.DOUBLE_CLICK,this.onDoubleClickHandler);
         this.addUI();
         thex = 0;
         they = 82;
         this._inlayList = [];
         this._inlayTFList = [];
         i = 0;
         while(i < 7)
         {
            item = new Slot(UIManager.getUISkin("baoshiSlot"));
            item.x = thex + i * 70;
            item.y = they;
            this.addChild(item);
            item.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
            {
               if(Boolean(param1.currentTarget is Slot) && Boolean(SlotItem(param1.currentTarget.slotItem)) && SlotItem(param1.currentTarget.slotItem).item != null)
               {
                  if(selectGem != null)
                  {
                     (selectGem as Slot).select = false;
                     selectGem.filters = [];
                  }
                  selectGem = param1.currentTarget as Slot;
                  selectGem.select = true;
                  _fuseBtn.filters = [];
                  BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,_fuseBtn);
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
               var _loc3_:EquipmentSlot = getSlotByIndex(_loc2_);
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
         this._fuseBtn = new Button(Globalization.yijianronghe,null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this._fuseBtn.x = 380;
         this._fuseBtn.y = 150;
         this._fuseBtn.setToolTip(Globalization.xianxuanzetishi);
         this._fuseBtn.setTextOffset(0,-2);
         this.addChild(this._fuseBtn);
         this._fuseBtn.filters = [FilterLib.enbaleFilter];
         this.pourBtn = new Button(Globalization.getString("gem.17"),null,90,UIManager.getMultiUISkin("btn_topMenu"));
         this.pourBtn.x = 274;
         this.pourBtn.y = 150;
         this.pourBtn.setToolTip(Globalization.getString("gem.24"));
         this.pourBtn.setTextOffset(0,-2);
         this.addChild(this.pourBtn);
         this.pourBtn.filters = [FilterLib.enbaleFilter];
         BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._fuseBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
         BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.pourBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
         this.addEventListener(MouseEvent.CLICK,this.onClickHandler);
         this.effectMC = AssetManager.getMc("gemInlayEffect");
         this.effectMC.stop();
         this.effectMC.visible = false;
         this.effectMC.mouseEnabled = false;
         this.effectMC.mouseChildren = false;
         this.effectMC.addEventListener(Event.COMPLETE,this.onCompleteHandler);
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:EquipmentSlot = null;
         var _loc4_:AlertWindow = null;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            this.index = this._inlayList.indexOf(param1.target);
            this.setInlayTarget(0);
            _loc2_ = param1.data.split(",");
            _loc3_ = this.getSlotByClass(this.index);
            if(_loc2_[2] == DragSourceTypeLib.HEROES_PANEL_GEM_INLAY)
            {
               return;
            }
            if((_loc3_.slotItem as SlotItem).item == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.meizhuangbeiwuxiangqian});
            }
            else if(_loc2_[1] == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.GEM_ENCHASE,[(_loc3_.slotItem as SlotItem).item.item_id,_loc2_[0],1]);
            }
            else if(_loc2_[1] != null || _loc2_[1] != undefined)
            {
               this.tarGem = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as Gem;
               this.gem = ItemManager.getInstance().getItemInstanceByID(_loc2_[1]) as Gem;
               _loc4_ = new AlertWindow("");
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
      
      private function onCompleteHandler(param1:Event) : void
      {
         this.effectMC.visible = false;
         this.effectMC.parent.removeChild(this.effectMC);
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
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Gem = null;
         var _loc4_:Gem = null;
         if(param1.target == this._fuseBtn)
         {
            if(this.selectGem == null && this._gembagPanel.selectGem == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.xuanzeronghe});
            }
            else if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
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
      
      private function getSlot(param1:String, param2:int) : EquipmentSlot
      {
         return new EquipmentSlot(param2);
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
            this._fuseBtn.filters = [];
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this._fuseBtn);
            this.setPourBtn(true);
         }
         else
         {
            this._fuseBtn.filters = [FilterLib.enbaleFilter];
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._fuseBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
            this.setPourBtn(false);
         }
      }
      
      private function onDoubleClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Slot = null;
         var _loc3_:EquipmentSlot = null;
         if(!this.visible)
         {
            return;
         }
         if(this._gembagPanel.selectGem != null)
         {
            if(this.selectGem != null)
            {
               this.selectGem.select = false;
               this.selectGem.filters = [];
               this.selectGem = null;
            }
            this._fuseBtn.filters = [];
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this._fuseBtn);
            _loc2_ = this._gembagPanel.selectGem as Slot;
            _loc3_ = this.getEquipmentSlotByIndex(int(Template_Gem((_loc2_.slotItem as SlotItem).item.template).targetType[0]));
            if(Boolean(_loc3_) && Boolean((_loc3_.slotItem as SlotItem).item) && Boolean((_loc3_.slotItem as SlotItem).item.item_id))
            {
               AppFacade.instance.sendNotification(NoticeConst.GEM_REPLACE,[(_loc3_.slotItem as SlotItem).item,SlotItem(this._gembagPanel.selectGem.slotItem as SlotItem).item]);
            }
         }
      }
      
      public function getSlotByIndex(param1:int) : EquipmentSlot
      {
         return this.getSlotByClass(param1);
      }
      
      private function getSlotByClass(param1:int) : EquipmentSlot
      {
         switch(param1)
         {
            case 0:
               return this.hat;
            case 1:
               return this.mantle;
            case 2:
               return this.cloth;
            case 3:
               return this.necklace;
            case 4:
               return this.weapon;
            case 5:
               return this.ring;
            case 6:
               return this.book;
            default:
               return null;
         }
      }
      
      private function addUI() : void
      {
         if(!this._hasIni)
         {
            this._hasIni = true;
            if(!this.hat)
            {
               this.hat = this.getSlot("heroPannalSlot",5);
               this.hat.x = 0;
               this.hat.y = 22;
               this.addChild(this.hat);
               this.hat.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
            }
            if(!this.mantle)
            {
               this.mantle = this.getSlot("heroPannalSlot",6);
               this.mantle.x = 70;
               this.mantle.y = 22;
               this.addChild(this.mantle);
               this.mantle.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
            }
            if(!this.weapon)
            {
               this.weapon = this.getSlot("heroPannalSlot",1);
               this.weapon.x = 280;
               this.weapon.y = 22;
               this.addChild(this.weapon);
               this.weapon.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
            }
            if(!this.cloth)
            {
               this.cloth = this.getSlot("heroPannalSlot",4);
               this.cloth.x = 140;
               this.cloth.y = 22;
               this.addChild(this.cloth);
               this.cloth.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
            }
            if(!this.book)
            {
               this.book = this.getSlot("heroPannalSlot",3);
               this.book.x = 420;
               this.book.y = 22;
               this.addChild(this.book);
               this.book.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
            }
            if(!this.ring)
            {
               this.ring = this.getSlot("heroPannalSlot",2);
               this.ring.x = 350;
               this.ring.y = 22;
               this.addChild(this.ring);
               this.ring.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
            }
            if(!this.necklace)
            {
               this.necklace = this.getSlot("heroPannalSlot",7);
               this.necklace.x = 210;
               this.necklace.y = 22;
               this.addChild(this.necklace);
               this.necklace.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
            }
         }
      }
      
      private function onItemOver(param1:MouseEvent) : void
      {
         var _loc3_:Equipment = null;
         var _loc4_:Point = null;
         var _loc2_:Slot = param1.target as Slot;
         if(_loc2_)
         {
            if(_loc2_.slotItem)
            {
               _loc3_ = (_loc2_.slotItem as SlotItem).item as Equipment;
               _loc4_ = new Point(param1.currentTarget.x,param1.currentTarget.y);
               HeroEquipmens.showEquipSuit(_loc3_,this.selectHero,_loc4_,_loc2_);
            }
            param1.stopImmediatePropagation();
         }
      }
      
      private function removeUI() : void
      {
         DisplayHelper.removeFromStage(this.mantle);
         DisplayHelper.removeFromStage(this.weapon);
         DisplayHelper.removeFromStage(this.cloth);
         DisplayHelper.removeFromStage(this.book);
         DisplayHelper.removeFromStage(this.ring);
         DisplayHelper.removeFromStage(this.necklace);
         DisplayHelper.removeFromStage(this.hat);
         if(this.currentSlot)
         {
            this.currentSlot.filters = [];
            this.currentSlot = null;
         }
         this.mantle && this.mantle.dispose();
         this.weapon && this.weapon.dispose();
         this.cloth && this.cloth.dispose();
         this.book && this.book.dispose();
         this.ring && this.ring.dispose();
         this.necklace && this.necklace.dispose();
         this.hat && this.hat.dispose();
         this.mantle = null;
         this.weapon = null;
         this.cloth = null;
         this.book = null;
         this.ring = null;
         this.necklace = null;
         this.hat = null;
         this._hasIni = false;
      }
      
      private function setEquip(param1:EquipmentSlot, param2:int) : void
      {
         var _loc3_:Equipment = null;
         var _loc4_:SlotItem = null;
         var _loc5_:SlotItem = null;
         param1.clearInfo();
         (this._inlayList[param2] as Slot).clearInfo();
         if(Boolean(this.heroData) && Boolean(param1))
         {
            _loc3_ = this.heroData.getEquipmentAt(param1.equipClass) as Equipment;
            _loc4_ = new SlotItem();
            _loc4_.item = _loc3_;
            param1.setItem(_loc4_,true,false,false,false);
            param1.heroid = this.heroData.hid;
            if(this.selectGem != null)
            {
               this.selectGem.select = false;
               this.selectGem = null;
               this._fuseBtn.filters = [FilterLib.enbaleFilter];
               BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._fuseBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
               this.setPourBtn(true);
            }
            (this._inlayList[param2] as Slot).mouseEnabled = true;
            (this._inlayList[param2] as Slot).mouseChildren = true;
            (this._inlayList[param2] as Slot).setSlotbg(UIManager.getUISkin("baoshiSlot"));
            (this._inlayTFList[param2] as Label).setText("");
            if(_loc3_ != null)
            {
               if(_loc3_.arm_enchanse.length > 0)
               {
                  _loc5_ = new SlotItem();
                  _loc5_.item = _loc3_.arm_enchanse[0];
                  _loc5_.gid = param2;
                  _loc5_.dragSourceType = DragSourceTypeLib.HEROES_PANEL_GEM_INLAY;
                  (this._inlayList[param2] as Slot).setItem(_loc5_,true,true,true,false);
                  (this._inlayTFList[param2] as Label).setText("Lv." + (_loc5_.item as Gem).level);
               }
               else if(_loc3_.getCurrentMaxSlotNum() == 0)
               {
                  (this._inlayList[param2] as Slot).clearInfo();
                  (this._inlayList[param2] as Slot).setSlotbg(UIManager.getUISkin("weikaiqiSlot"));
               }
               else
               {
                  (this._inlayList[param2] as Slot).setSlotbg(UIManager.getUISkin("baoshiSlot"));
                  (this._inlayList[param2] as Slot).clearInfo();
               }
            }
         }
      }
      
      private function refreshEquip() : void
      {
         if(this.selectGem != null)
         {
            this.selectGem.select = false;
            this.selectGem.filters = [];
            this.selectGem = null;
         }
         if(this._fuseBtn != null)
         {
            this._fuseBtn.filters = [FilterLib.enbaleFilter];
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._fuseBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
         }
         if(this.pourBtn != null)
         {
            this.setPourBtn(false);
         }
         if(this.heroData)
         {
            this.setEquip(this.hat,0);
            this.setEquip(this.mantle,1);
            this.setEquip(this.weapon,4);
            this.setEquip(this.cloth,2);
            this.setEquip(this.book,6);
            this.setEquip(this.ring,5);
            this.setEquip(this.necklace,3);
         }
      }
      
      override public function dispose() : void
      {
         this.removeUI();
         this.releaseBind();
         this._heroData = null;
         this.effectMC.removeEventListener(Event.COMPLETE,this.onCompleteHandler);
         super.dispose();
      }
      
      private function bind() : void
      {
         this.releaseBind();
         if(this._heroData)
         {
            this.changeWatcher = BindingUtils.bindSetter(this.onDataChane,this._heroData,"equipmentChange");
         }
      }
      
      private function releaseBind() : void
      {
         if(this.changeWatcher)
         {
            this.changeWatcher.unwatch();
            this.changeWatcher = null;
         }
      }
      
      private function onDataChane(param1:Boolean) : void
      {
         this.refreshEquip();
      }
      
      public function set heroData(param1:HeroDetailData) : void
      {
         this._heroData = param1;
         this.refreshEquip();
         this.bind();
      }
      
      public function get heroData() : HeroDetailData
      {
         return this._heroData;
      }
      
      public function reset() : void
      {
         this.releaseBind();
         this.heroData = null;
         this.setEquip(this.hat,0);
         this.setEquip(this.mantle,1);
         this.setEquip(this.weapon,4);
         this.setEquip(this.cloth,2);
         this.setEquip(this.book,6);
         this.setEquip(this.ring,5);
         this.setEquip(this.necklace,3);
      }
      
      private function getEquipmentSlotByIndex(param1:int) : EquipmentSlot
      {
         var _loc2_:EquipmentSlot = null;
         switch(param1)
         {
            case 1:
               _loc2_ = this.weapon;
               break;
            case 2:
               _loc2_ = this.ring;
               break;
            case 3:
               _loc2_ = this.book;
               break;
            case 4:
               _loc2_ = this.cloth;
               break;
            case 5:
               _loc2_ = this.hat;
               break;
            case 6:
               _loc2_ = this.mantle;
               break;
            case 7:
               _loc2_ = this.necklace;
               break;
            default:
               _loc2_ = null;
         }
         return _loc2_;
      }
      
      public function setInlayTarget(param1:int) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._inlayList.length)
         {
            (this._inlayList[_loc2_] as Slot).filters = [];
            _loc2_ += 1;
         }
         switch(param1)
         {
            case 1:
               (this._inlayList[4] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 2:
               (this._inlayList[5] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 3:
               (this._inlayList[6] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 4:
               (this._inlayList[2] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 5:
               (this._inlayList[0] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 6:
               (this._inlayList[1] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
               break;
            case 7:
               (this._inlayList[3] as Slot).filters = [FilterLib.glow_inner_0xFF9900];
         }
      }
   }
}

