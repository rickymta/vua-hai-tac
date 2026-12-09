package strengthen.mvc.view.mc
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.data.group.HeroDevilFruit;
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
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class FruitPanel extends UISprite
   {
      
      public var title:Label;
      
      public var fuseBtn:Button;
      
      public var perfusionBtn:Button;
      
      public var arr:Array;
      
      private var sp:UISprite;
      
      private var win:String;
      
      private var fruit:DevilFruit;
      
      private var tarFruit:DevilFruit;
      
      public var selectHero:int;
      
      public var newSlot:Slot;
      
      public var afterSlot:Slot;
      
      public var nowLabel:Label;
      
      public var nowName:Label;
      
      public var afetrLabel:Label;
      
      public var afterName:Label;
      
      public var shuoming:Label;
      
      private var effectMC:MovieClip;
      
      private var sureOne:int;
      
      private var select:Object;
      
      public function FruitPanel()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(511,193);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("Strengthen.118"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = TextFieldAutoSize.CENTER;
         this.title.x = 12;
         this.title.y = 2;
         this.title.width = 510;
         addChild(this.title);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc2_.setSize(285,135);
         _loc2_.x = 10;
         _loc2_.y = 30;
         addChild(_loc2_);
         this.sp = new UISprite();
         this.addChild(this.sp);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc3_.setSize(200,135);
         _loc3_.x = 300;
         _loc3_.y = 30;
         addChild(_loc3_);
         this.newSlot = new Slot();
         this.newSlot.x = 315;
         this.newSlot.y = 52;
         addChild(this.newSlot);
         this.nowLabel = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.nowLabel.autoSize = "center";
         this.nowLabel.width = 48;
         this.nowLabel.x = 341;
         this.nowLabel.y = 103;
         addChild(this.nowLabel);
         this.nowName = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.nowName.autoSize = "center";
         this.nowName.width = 48;
         this.nowName.x = 341;
         this.nowName.y = 125;
         addChild(this.nowName);
         this.shuoming = new Label(Globalization.getString("Astrolabe.button.nextLevel"),TextFormatLib.goldbig_12px,[FilterLib.glow_0x272727]);
         this.shuoming.x = 375;
         this.shuoming.y = 57;
         addChild(this.shuoming);
         var _loc4_:UISkin = UIManager.getUISkin("arrow_left");
         _loc4_.x = 370;
         _loc4_.y = 70;
         addChild(_loc4_);
         this.afterSlot = new Slot();
         this.afterSlot.x = 435;
         this.afterSlot.y = 52;
         addChild(this.afterSlot);
         this.afetrLabel = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.afetrLabel.autoSize = "center";
         this.afetrLabel.width = 48;
         this.afetrLabel.x = 458;
         this.afetrLabel.y = 103;
         addChild(this.afetrLabel);
         this.afterName = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.afterName.autoSize = "center";
         this.afterName.width = 48;
         this.afterName.x = 458;
         this.afterName.y = 125;
         addChild(this.afterName);
         this.perfusionBtn = new Button(Globalization.getString("Strengthen.167"),null,95,UIManager.getMultiUISkin("btn_topMenu"));
         this.perfusionBtn.x = 50;
         this.perfusionBtn.y = 135;
         this.perfusionBtn.setTextOffset(0,-1);
         addChild(this.perfusionBtn);
         this.fuseBtn = new Button(Globalization.getString("Strengthen.117"),null,95,UIManager.getMultiUISkin("btn_topMenu"));
         this.fuseBtn.x = 165;
         this.fuseBtn.y = 135;
         this.fuseBtn.setTextOffset(0,-1);
         this.fuseBtn.setToolTip(Globalization.getString("Strengthen.119"));
         this.fuseBtn.filters = [FilterLib.enbaleFilter];
         this.fuseBtn.enabled = false;
         addChild(this.fuseBtn);
         var _loc5_:Label = new Label(Globalization.getString("Strengthen.120"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 103;
         _loc5_.y = 166;
         addChild(_loc5_);
         this.effectMC = AssetManager.getMc("gemInlayEffect");
         this.effectMC.stop();
         this.effectMC.visible = false;
         this.effectMC.mouseEnabled = false;
         this.effectMC.mouseChildren = false;
         this.effectMC.addEventListener(Event.COMPLETE,this.onCompleteHandler);
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         this.effectMC.visible = false;
         if(this.effectMC.parent)
         {
            this.effectMC.parent.removeChild(this.effectMC);
         }
      }
      
      public function setData(param1:Array, param2:int, param3:int, param4:int) : void
      {
         var _loc6_:FruitItem = null;
         var _loc7_:int = 0;
         var _loc8_:DevilFruit = null;
         var _loc9_:Item = null;
         this.arr = [];
         if(param4 != 0)
         {
            this.sureOne = param4;
         }
         this.selectHero = param2;
         this.fuseBtn.enabled = false;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         var _loc5_:int = 0;
         while(_loc5_ < 3)
         {
            _loc6_ = new FruitItem();
            _loc6_.y = 40;
            _loc6_.x = 90 * _loc5_ + 23;
            _loc6_.setData(param1[_loc5_],param2,_loc5_);
            if(this.sureOne != 0)
            {
               if(Boolean(param1[_loc5_]) && param1[_loc5_].item_id == this.sureOne)
               {
                  _loc6_.slot.select = true;
                  this.fuseBtn.enabled = true;
                  this.select = param1[_loc5_];
                  dispatchEvent(new BaseEvent("SLTECTFRUIT",_loc6_.slot));
               }
            }
            else if(_loc5_ == 0 && Boolean(param1[0]))
            {
               _loc6_.slot.select = true;
               this.fuseBtn.enabled = true;
               this.select = param1[0];
               dispatchEvent(new BaseEvent("SLTECTFRUIT",_loc6_.slot));
            }
            _loc6_.data = param1[_loc5_];
            this.sp.addChild(_loc6_);
            _loc6_.addEventListener(MouseEvent.CLICK,this.onClick);
            _loc6_.slot.heroSite = _loc5_;
            _loc6_.slot.addEventListener(DataEvent.DATA,this.moveItem_Handler);
            _loc6_.slot.hasEventListener(MouseEvent.DOUBLE_CLICK) && _loc6_.slot.removeEventListener(MouseEvent.DOUBLE_CLICK,this.clickItem_Handler);
            _loc6_.slot.addEventListener(MouseEvent.DOUBLE_CLICK,this.clickItem_Handler);
            this.arr.push(_loc6_);
            _loc5_++;
         }
         if(param3 == 1)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.length)
            {
               if(Boolean(param1[_loc7_]) && param1[_loc7_].item_id == this.sureOne)
               {
                  this.addChild(this.effectMC);
                  this.effectMC.visible = true;
                  this.effectMC.gotoAndPlay(1);
                  this.effectMC.x = 90 * _loc7_ + 23 + 40;
                  this.effectMC.y = _loc6_.y + 25;
                  this.sureOne = 0;
               }
               _loc7_++;
            }
         }
         if(this.select)
         {
            _loc8_ = this.select as DevilFruit;
            if(_loc8_.level == Template_DevilFruit(_loc8_.template).max_lv)
            {
               this.newSlot.setItem(this.getSlotItem(_loc8_,_loc8_.template),false,false,false,false);
               this.afterSlot.setItem(this.getSlotItem(_loc8_,_loc8_.template),false,false,false,false);
               this.nowLabel.text = _loc8_.name;
               this.nowName.text = Globalization.getString("infoMc.4");
               this.afetrLabel.text = _loc8_.name;
               this.afterName.text = Globalization.getString("infoMc.4");
            }
            else
            {
               _loc9_ = _loc8_.clone();
               (_loc9_ as DevilFruit).level = _loc8_.level + 1;
               (_loc9_ as DevilFruit).evo_level = _loc8_.evo_level;
               this.newSlot.setItem(this.getSlotItem(_loc8_,_loc8_.template),false,false,false,false);
               this.afterSlot.setItem(this.getSlotItem(_loc9_,_loc9_.template),false,false,false,false);
               this.nowLabel.text = _loc8_.name;
               this.nowName.text = "+" + String(_loc8_.level);
               this.afetrLabel.text = _loc8_.name;
               this.afterName.text = "+" + String((_loc9_ as DevilFruit).level);
            }
         }
         else
         {
            this.newSlot.setItem(null,false,false);
            this.afterSlot.setItem(null,false,false);
            this.nowLabel.text = "";
            this.nowName.text = "";
            this.afetrLabel.text = "";
            this.afterName.text = "";
         }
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
      
      private function clickItem_Handler(param1:MouseEvent) : void
      {
         var _loc2_:SlotItem = param1.currentTarget.slotItem;
         dispatchEvent(new BaseEvent("FRUITUNINSTALL",_loc2_));
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Array = null;
         var _loc4_:Boolean = false;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:HeroData = null;
         var _loc10_:int = 0;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            _loc3_ = param1.data.split(",");
            this.tarFruit = ItemManager.getInstance().getItemInstanceByID(_loc3_[0]) as DevilFruit;
            this.fruit = ItemManager.getInstance().getItemInstanceByID(_loc3_[1]) as DevilFruit;
            if(_loc3_[2] == DragSourceTypeLib.HEROES_PANEL_FRUIT_INLAY)
            {
               return;
            }
            if(_loc3_[0] == _loc3_[1] || _loc3_[1] == 0)
            {
               _loc5_ = Template_DevilFruit(this.tarFruit.template).can_equipSlot.split(",");
               _loc6_ = int(MainData.getInstance().bagData.userBag.getItemGid(this.tarFruit));
               if(_loc5_[0] == "")
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("fruitInfo.8"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               _loc7_ = 0;
               while(_loc7_ < _loc5_.length)
               {
                  _loc8_ = int(_loc5_[_loc7_]);
                  if(_loc8_ == (param1.currentTarget as Slot).heroSite)
                  {
                     _loc4_ = true;
                     break;
                  }
                  _loc7_++;
               }
               if(_loc4_)
               {
                  _loc9_ = MainData.getInstance().groupData.indexHeroByid(this.selectHero);
                  if(_loc9_)
                  {
                     _loc10_ = int(_loc9_.getPositionFruitInfo(_loc8_));
                  }
                  switch(_loc10_)
                  {
                     case HeroDevilFruit.STATE_CAN_SHOW_AND_OPEN_BUT_EMPTY:
                        AppFacade.instance.sendNotification(NoticeConst.HERO_ADD_DEVILFRUIT,[this.selectHero,this.tarFruit.item_id,_loc6_,_loc8_]);
                        break;
                     default:
                        AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("Strengthen.130"),
                           "textFormat":TextFormatLib.format_0xFF0000_12px
                        });
                  }
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Strengthen.130"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
               }
               return;
            }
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
         this.sureOne = this.fruit.item_id;
         AppFacade.instance.sendNotification(NoticeConst.CS_FRUIT_MERGE,[this.fruit.item_id,this.tarFruit.item_id,this.selectHero]);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc5_:DevilFruit = null;
         var _loc6_:Item = null;
         var _loc2_:DevilFruit = param1.currentTarget.data;
         if(_loc2_)
         {
            _loc5_ = _loc2_;
            if(_loc5_.level == Template_DevilFruit(_loc5_.template).max_lv)
            {
               this.newSlot.setItem(this.getSlotItem(_loc5_,_loc5_.template),false,false,false,false);
               this.afterSlot.setItem(this.getSlotItem(_loc5_,_loc5_.template),false,false,false,false);
               this.nowLabel.text = _loc5_.name;
               this.nowName.text = Globalization.getString("infoMc.4");
               this.afetrLabel.text = _loc5_.name;
               this.afterName.text = Globalization.getString("infoMc.4");
            }
            else
            {
               _loc6_ = _loc5_.clone();
               (_loc6_ as DevilFruit).level = _loc5_.level + 1;
               (_loc6_ as DevilFruit).evo_level = _loc5_.evo_level;
               this.newSlot.setItem(this.getSlotItem(_loc5_,_loc5_.template),false,false,false,false);
               this.afterSlot.setItem(this.getSlotItem(_loc6_,_loc6_.template),false,false,false,false);
               this.nowLabel.text = _loc5_.name;
               this.nowName.text = "+" + String(_loc5_.level);
               this.afetrLabel.text = _loc5_.name;
               this.afterName.text = "+" + String((_loc6_ as DevilFruit).level);
            }
         }
         else
         {
            this.newSlot.setItem(null,false,false);
            this.afterSlot.setItem(null,false,false);
            this.nowLabel.text = "";
            this.nowName.text = "";
            this.afetrLabel.text = "";
            this.afterName.text = "";
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.arr.length)
         {
            if(this.arr[_loc3_].slot as Slot)
            {
               this.arr[_loc3_].slot.select = false;
            }
            _loc3_++;
         }
         var _loc4_:Slot = param1.currentTarget.slot as Slot;
         _loc4_.select = _loc2_ ? true : false;
         if(_loc4_.select)
         {
            dispatchEvent(new BaseEvent("SLTECTFRUIT",_loc4_));
         }
      }
   }
}

