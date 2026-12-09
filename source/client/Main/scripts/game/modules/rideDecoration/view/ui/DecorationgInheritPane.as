package game.modules.rideDecoration.view.ui
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.items.ItemQualityInfo;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.rideDecoration.manager.DecorationInfo;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.modules.rideDecoration.view.component.DragDecorationIcon;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DecorationgInheritPane extends UISprite
   {
      
      public var srcSlot:DragDecorationIcon;
      
      public var armSlot:DragDecorationIcon;
      
      public var itemCost:RadioButton;
      
      public var goldCost:RadioButton;
      
      public var goldNum:Label;
      
      public var itemCostNum:Label;
      
      public var startHeritBtn:Button;
      
      public var natureSp:UISprite;
      
      public var natureNewSp:UISprite;
      
      public var costGoldNum:int;
      
      public var costNum:Array = [];
      
      public var effectMC:MovieClip;
      
      public var effectArmMC:MovieClip;
      
      public function DecorationgInheritPane()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("natue_bg");
         _loc1_.setSize(352,375);
         this.addChild(_loc1_);
         this.srcSlot = new DragDecorationIcon(UIManager.getUISkin("fu_equip"));
         this.srcSlot.x = 70;
         this.srcSlot.y = 9;
         addChild(this.srcSlot);
         this.srcSlot.dealDropFun = this.dealDropHandler;
         this.srcSlot.stopDropFun = this.srcDropHandler;
         this.effectMC = AssetManager.getMc("gemInlayEffect");
         this.effectMC.x = this.srcSlot.x + 25;
         this.effectMC.y = this.srcSlot.y + 20;
         this.effectMC.stop();
         this.effectMC.visible = false;
         this.effectMC.mouseEnabled = false;
         this.effectMC.mouseChildren = false;
         addChild(this.effectMC);
         this.natureSp = new UISprite();
         this.addChild(this.natureSp);
         var _loc2_:UISkin = UIManager.getUISkin("arrow");
         _loc2_.x = 170;
         _loc2_.y = 120;
         this.addChild(_loc2_);
         this.armSlot = new DragDecorationIcon(UIManager.getUISkin("main_equip"));
         this.armSlot.x = 226;
         this.armSlot.y = 9;
         addChild(this.armSlot);
         this.armSlot.dealDropFun = this.armdealDropHandler;
         this.armSlot.stopDropFun = this.armDropHandler;
         this.effectArmMC = AssetManager.getMc("gemInlayEffect");
         this.effectArmMC.x = this.armSlot.x + 25;
         this.effectArmMC.y = this.armSlot.y + 20;
         this.effectArmMC.stop();
         this.effectArmMC.visible = false;
         this.effectArmMC.mouseEnabled = false;
         this.effectArmMC.mouseChildren = false;
         addChild(this.effectArmMC);
         this.natureNewSp = new UISprite();
         this.addChild(this.natureNewSp);
         this.itemCost = new RadioButton(Globalization.getString("houseDecoration.3"),TextFormatLib.format_0xFFFFFF_12px_songti);
         this.itemCost.x = 100;
         this.itemCost.y = 260;
         this.itemCost.isCheck = true;
         addChild(this.itemCost);
         this.itemCostNum = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.itemCostNum.x = 190;
         this.itemCostNum.y = 260;
         addChild(this.itemCostNum);
         this.costNum = XmlManager.nameChangeXML.name_exchange.@itemcost.split("|");
         var _loc3_:int = MainData.getInstance().bagData.userBag.numItems(this.costNum[0]);
         this.itemCostNum.text = StringUtil.substitute(Globalization.getString("houseDecoration.4"),_loc3_,this.costNum[1]);
         this.goldCost = new RadioButton(Globalization.getString("houseDecoration.5"),TextFormatLib.format_0xFFFFFF_12px_songti);
         this.goldCost.x = 100;
         this.goldCost.y = 283;
         addChild(this.goldCost);
         this.goldNum = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.goldNum.x = 190;
         this.goldNum.y = 283;
         addChild(this.goldNum);
         this.costGoldNum = int(XmlManager.nameChangeXML.name_exchange.@goldcost);
         this.goldNum.text = StringUtil.substitute(Globalization.getString("houseDecoration.6"),this.costGoldNum);
         var _loc4_:Label = new Label(Globalization.getString("houseDecoration.15"),TextFormatLib.red_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 90;
         _loc4_.y = 310;
         addChild(_loc4_);
         this.goldCost.gpName = this.itemCost.gpName = "inheritDecoration";
         this.startHeritBtn = new Button(Globalization.getString("petSys.83"),TextFormatLib.format_0xFFB932_12px_songti,75,UIManager.getMultiUISkin("btn_normal"));
         this.startHeritBtn.x = 135;
         this.startHeritBtn.y = 330;
         addChild(this.startHeritBtn);
         this.startHeritBtn.enabled = false;
         this.startHeritBtn.addEventListener(MouseEvent.CLICK,this.startHeritHandler);
      }
      
      private function completeHandler() : void
      {
         this.effectMC.addFrameScript(this.effectMC.totalFrames - 1,null);
         this.effectMC.stop();
         this.effectMC.visible = false;
         this.srcSlot.id = 0;
         this.srcSlot.positionId = 0;
         this.srcSlot.setData(null,false,false);
         this.srcSlot.addEffect(0);
         this.srcSlot.updateBg(UIManager.getUISkin("fu_equip"));
         while(this.natureSp.numChildren > 0)
         {
            this.natureSp.removeChildAt(0);
         }
      }
      
      private function armCompleteHandler() : void
      {
         var _loc3_:int = 0;
         var _loc4_:DecorationItem = null;
         this.effectArmMC.addFrameScript(this.effectArmMC.totalFrames - 1,null);
         this.effectArmMC.stop();
         this.effectArmMC.visible = false;
         var _loc1_:DecorationInfo = DecorationManager.getDecorationInfoById(this.armSlot.id);
         var _loc2_:Array = MainData.getInstance().rideDecorationData.getDecorationOldIDsNature(_loc1_.suitId,this.armSlot.id);
         if(_loc2_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.deftNum)
            {
               if(_loc2_.length > _loc3_)
               {
                  _loc4_ = new DecorationItem(false);
                  _loc4_.x = 186;
                  _loc4_.y = 70 + 25 * _loc3_;
                  _loc4_.setData(_loc2_[_loc3_]);
                  this.natureNewSp.addChild(_loc4_);
               }
               else
               {
                  _loc4_ = new DecorationItem(false);
                  _loc4_.x = 186;
                  _loc4_.y = 70 + 25 * _loc3_;
                  _loc4_.setData(null);
                  this.natureNewSp.addChild(_loc4_);
               }
               _loc3_++;
            }
         }
      }
      
      public function updateData(param1:int) : void
      {
         var _loc2_:DecorationInfo = null;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:DecorationInfo = null;
         if(this.srcSlot.id == param1)
         {
            _loc2_ = DecorationManager.getDecorationInfoById(param1);
            _loc3_ = MainData.getInstance().rideDecorationData.getDecorationOldIDsNature(_loc2_.suitId,param1);
            this.oldHeritData(_loc3_);
            _loc4_ = UrlManager.getRideDecorationUrl(_loc2_.decorationIcon);
            this.srcSlot.id = param1;
            this.srcSlot.positionId = this.srcSlot.positionId;
            this.srcSlot.updateBg(Slot.getQualityBorder(_loc2_.decorationQuality));
            this.srcSlot.addEffect(_loc2_.decorationQuality);
            this.srcSlot.setData(_loc4_,true,true);
            if(this.armSlot.id != 0)
            {
               this.viewOld(this.srcSlot,this.armSlot);
            }
         }
         if(this.armSlot.id == param1)
         {
            _loc5_ = DecorationManager.getDecorationInfoById(param1);
            _loc4_ = UrlManager.getRideDecorationUrl(_loc5_.decorationIcon);
            this.armSlot.id = this.armSlot.id;
            this.armSlot.positionId = this.armSlot.positionId;
            this.armSlot.updateBg(Slot.getQualityBorder(_loc5_.decorationQuality));
            this.armSlot.addEffect(_loc5_.decorationQuality);
            this.armSlot.setData(_loc4_,true,true);
            if(this.srcSlot.id != 0)
            {
               this.viewOld(this.srcSlot,this.armSlot);
            }
            else
            {
               this.newHeritData(this.armSlot);
            }
         }
      }
      
      public function setData() : void
      {
         this.costNum = XmlManager.nameChangeXML.name_exchange.@itemcost.split("|");
         var _loc1_:int = MainData.getInstance().bagData.userBag.numItems(this.costNum[0]);
         this.itemCostNum.text = StringUtil.substitute(Globalization.getString("houseDecoration.4"),_loc1_,this.costNum[1]);
         this.costGoldNum = int(XmlManager.nameChangeXML.name_exchange.@goldcost);
         this.goldNum.text = StringUtil.substitute(Globalization.getString("houseDecoration.6"),this.costGoldNum);
         this.startHeritBtn.enabled = false;
         this.effectMC.addFrameScript(this.effectMC.totalFrames - 1,this.completeHandler);
         this.effectMC.play();
         this.effectMC.visible = true;
         this.effectArmMC.addFrameScript(this.effectArmMC.totalFrames - 1,this.armCompleteHandler);
         this.effectArmMC.play();
         this.effectArmMC.visible = true;
      }
      
      private function startHeritHandler(param1:MouseEvent) : void
      {
         var hasNum:int = 0;
         var srcInfo:DecorationInfo = null;
         var srcColor:uint = 0;
         var color:String = null;
         var armInfo:DecorationInfo = null;
         var armColor:uint = 0;
         var colorArm:String = null;
         var event:MouseEvent = param1;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            if(this.srcSlot.id == this.armSlot.id)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("houseDecoration.7"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(this.itemCost.isCheck)
            {
               hasNum = MainData.getInstance().bagData.userBag.numItems(120042);
               if(hasNum < this.costNum[1])
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("houseDecoration.8"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               srcInfo = DecorationManager.getDecorationInfoById(this.srcSlot.id);
               srcColor = ItemQualityInfo.getQualityColor(srcInfo.decorationQuality);
               color = "#" + srcColor.toString(16);
               armInfo = DecorationManager.getDecorationInfoById(this.armSlot.id);
               armColor = ItemQualityInfo.getQualityColor(armInfo.decorationQuality);
               colorArm = "#" + armColor.toString(16);
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("houseDecoration.9"),color,srcInfo.decorationName,colorArm,armInfo.decorationName,this.costNum[1]),function():void
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_HOUSEDECORATIONINHERIT,[1,srcSlot.id,armSlot.id]);
               },null,0,true);
            }
            if(this.goldCost.isCheck)
            {
               if(MainData.getInstance().userData.gold_num < this.costGoldNum)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("houseDecoration.10"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               srcInfo = DecorationManager.getDecorationInfoById(this.srcSlot.id);
               srcColor = ItemQualityInfo.getQualityColor(srcInfo.decorationQuality);
               color = "#" + srcColor.toString(16);
               armInfo = DecorationManager.getDecorationInfoById(this.armSlot.id);
               armColor = ItemQualityInfo.getQualityColor(armInfo.decorationQuality);
               colorArm = "#" + armColor.toString(16);
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("houseDecoration.11"),color,srcInfo.decorationName,colorArm,armInfo.decorationName,this.costGoldNum),function():void
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_HOUSEDECORATIONINHERIT,[2,srcSlot.id,armSlot.id]);
               },null,0,true);
            }
         }
      }
      
      public function srcDropHandler() : void
      {
         this.srcSlot.id = 0;
         this.srcSlot.positionId = 0;
         this.srcSlot.setData(null,false,false);
         this.srcSlot.addEffect(0);
         this.srcSlot.updateBg(UIManager.getUISkin("fu_equip"));
         while(this.natureSp.numChildren > 0)
         {
            this.natureSp.removeChildAt(0);
         }
         this.startHeritBtn.enabled = false;
         if(this.armSlot.id != 0)
         {
            this.newHeritData(this.armSlot);
         }
      }
      
      private function dealDropHandler(param1:DragDecorationIcon, param2:DragDecorationIcon) : void
      {
         var _loc4_:DecorationInfo = null;
         var _loc5_:DecorationInfo = null;
         var _loc6_:Array = null;
         var _loc7_:String = null;
         var _loc3_:DecorationInfo = DecorationManager.getDecorationInfoById(param1.id);
         if(param1.id == 0)
         {
            return;
         }
         if(this.srcSlot.id != param1.id)
         {
            _loc4_ = DecorationManager.getDecorationInfoById(this.armSlot.id);
            if(this.armSlot.positionId != 0 && this.armSlot.positionId != param1.positionId)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("houseDecoration.12"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            _loc5_ = DecorationManager.getDecorationInfoById(param1.id);
            _loc6_ = MainData.getInstance().rideDecorationData.getDecorationOldIDsNature(_loc5_.suitId,param1.id);
            if(!_loc6_ || _loc6_.length == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("houseDecoration.13"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(Boolean(_loc4_) && Boolean(_loc3_.decorationQuality > _loc4_.decorationQuality) || this.armSlot.id == this.srcSlot.id)
            {
               this.armDropHandler();
            }
            else if(this.armSlot.id != 0)
            {
               this.viewOld(param1,this.armSlot);
            }
            this.oldHeritData(_loc6_);
            _loc7_ = UrlManager.getRideDecorationUrl(_loc3_.decorationIcon);
            this.srcSlot.id = param1.id;
            this.srcSlot.positionId = param1.positionId;
            this.srcSlot.updateBg(Slot.getQualityBorder(_loc3_.decorationQuality));
            this.srcSlot.addEffect(_loc3_.decorationQuality);
            this.srcSlot.setData(_loc7_,true,true);
            if(this.armSlot.id != 0)
            {
               this.startHeritBtn.enabled = true;
            }
         }
      }
      
      public function oldHeritData(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:DecorationItem = null;
         while(this.natureSp.numChildren > 0)
         {
            this.natureSp.removeChildAt(0);
         }
         if(param1)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.length)
            {
               _loc3_ = new DecorationItem(false);
               _loc3_.x = 12;
               _loc3_.y = 70 + 25 * _loc2_;
               _loc3_.setData(param1[_loc2_]);
               this.natureSp.addChild(_loc3_);
               _loc2_++;
            }
         }
      }
      
      public function newHeritData(param1:DragDecorationIcon) : void
      {
         var _loc4_:int = 0;
         var _loc5_:DecorationItem = null;
         var _loc2_:DecorationInfo = DecorationManager.getDecorationInfoById(param1.id);
         var _loc3_:Array = MainData.getInstance().rideDecorationData.getDecorationOldIDsNature(_loc2_.suitId,param1.id);
         while(this.natureNewSp.numChildren > 0)
         {
            this.natureNewSp.removeChildAt(0);
         }
         if(_loc3_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc5_ = new DecorationItem(false);
               _loc5_.x = 186;
               _loc5_.y = 70 + 25 * _loc4_;
               _loc5_.setData(_loc3_[_loc4_]);
               this.natureNewSp.addChild(_loc5_);
               _loc4_++;
            }
         }
      }
      
      public function armDropHandler() : void
      {
         this.armSlot.id = 0;
         this.armSlot.positionId = 0;
         this.armSlot.updateBg(UIManager.getUISkin("main_equip"));
         this.armSlot.addEffect(0);
         this.armSlot.setData(null,false,false);
         while(this.natureNewSp.numChildren > 0)
         {
            this.natureNewSp.removeChildAt(0);
         }
         this.startHeritBtn.enabled = false;
      }
      
      private function armdealDropHandler(param1:DragDecorationIcon, param2:DragDecorationIcon) : void
      {
         var _loc4_:DecorationInfo = null;
         var _loc5_:String = null;
         var _loc3_:DecorationInfo = DecorationManager.getDecorationInfoById(param1.id);
         if(param1.id == 0)
         {
            return;
         }
         if(this.armSlot.id != param1.id)
         {
            _loc4_ = DecorationManager.getDecorationInfoById(this.srcSlot.id);
            if((Boolean(_loc4_)) && _loc3_.decorationQuality < _loc4_.decorationQuality)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("houseDecoration.14"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(this.srcSlot.positionId != 0 && this.srcSlot.positionId != param1.positionId)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("houseDecoration.12"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            _loc5_ = UrlManager.getRideDecorationUrl(_loc3_.decorationIcon);
            this.armSlot.id = param1.id;
            this.armSlot.positionId = param1.positionId;
            this.armSlot.updateBg(Slot.getQualityBorder(_loc3_.decorationQuality));
            this.armSlot.addEffect(_loc3_.decorationQuality);
            this.armSlot.setData(_loc5_,true,true);
            if(this.srcSlot.id != 0)
            {
               this.viewOld(this.srcSlot,param1);
            }
            else
            {
               this.newHeritData(param1);
            }
            if(this.srcSlot.id != 0)
            {
               this.startHeritBtn.enabled = true;
            }
         }
      }
      
      public function viewOld(param1:DragDecorationIcon, param2:DragDecorationIcon) : void
      {
         var _loc6_:int = 0;
         var _loc7_:DecorationItem = null;
         while(this.natureNewSp.numChildren > 0)
         {
            this.natureNewSp.removeChildAt(0);
         }
         var _loc3_:DecorationInfo = DecorationManager.getDecorationInfoById(param2.id);
         var _loc4_:DecorationInfo = DecorationManager.getDecorationInfoById(param1.id);
         var _loc5_:Array = MainData.getInstance().rideDecorationData.getDecorationOldIDsNature(_loc4_.suitId,param1.id);
         if(_loc5_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc3_.deftNum)
            {
               if(_loc5_.length > _loc6_)
               {
                  _loc7_ = new DecorationItem(false);
                  _loc7_.x = 186;
                  _loc7_.y = 70 + 25 * _loc6_;
                  _loc7_.setData(_loc5_[_loc6_]);
                  this.natureNewSp.addChild(_loc7_);
               }
               else
               {
                  _loc7_ = new DecorationItem(false);
                  _loc7_.x = 186;
                  _loc7_.y = 70 + 25 * _loc6_;
                  _loc7_.setData(null);
                  this.natureNewSp.addChild(_loc7_);
               }
               _loc6_++;
            }
         }
      }
   }
}

