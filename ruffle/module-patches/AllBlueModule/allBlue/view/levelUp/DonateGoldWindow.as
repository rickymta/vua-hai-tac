package allBlue.view.levelUp
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.proxy.AllblueLevelUpProxy;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DonateGoldWindow extends PopUpWindow
   {
      
      public static const NAME:String = "allBlue.view.levelUp.DonateGoldWindow";
      
      private var _surplusNum:Label;
      
      private var _numInput:TextInput;
      
      private var _reduceBtn:ImgButton;
      
      private var _addBtn:ImgButton;
      
      private var _costLableValue:Label;
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _unitGold:int;
      
      private var _unitPoint:int;
      
      private var _donateTotalNum:int;
      
      public function DonateGoldWindow()
      {
         super(288,230);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("allblueDonateGold").bitmapData,-30);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         var _loc2_:Array = String(_loc1_.@goldContribute).split("|");
         this._donateTotalNum = int(_loc2_[0]);
         this._unitPoint = int(_loc2_[1]);
         this._unitGold = int(_loc1_.@goldContributeCost);
         var _loc3_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc3_.setSize(260,172);
         _loc3_.x = 4;
         pane.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("AllBlue.36"),TextFormatLib.format_0xFFB932_14px_center);
         _loc4_.x = 35;
         _loc4_.y = 15;
         pane.addChild(_loc4_);
         this._surplusNum = new Label("",TextFormatLib.format_0xFFFFFF_18px_verdana,[FilterLib.glow_0x272727]);
         this._surplusNum.x = 184;
         this._surplusNum.y = 12;
         pane.addChild(this._surplusNum);
         var _loc5_:Label = new Label(Globalization.getString("AllBlue.34"),TextFormatLib.format_0xffdb14_14px);
         _loc5_.x = 80;
         _loc5_.y = 40;
         pane.addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("AllBlue.32"),TextFormatLib.format_0xffb932_12px);
         _loc6_.x = 34;
         _loc6_.y = 68;
         pane.addChild(_loc6_);
         this._numInput = new TextInput("1",95);
         this._numInput.x = 65;
         this._numInput.y = 66;
         this._numInput.restrict = "0-9";
         pane.addChild(this._numInput);
         this._numInput.addEventListener(Event.CHANGE,this.onChangeText);
         var _loc7_:Label = new Label(Globalization.getString("hero.41"),TextFormatLib.format_0xffb932_12px);
         _loc7_.x = 170;
         _loc7_.y = 68;
         pane.addChild(_loc7_);
         this._reduceBtn = new ImgButton(UIManager.getMultiUISkin("minus"));
         this._reduceBtn.x = 194;
         this._reduceBtn.y = 66;
         pane.addChild(this._reduceBtn);
         this._addBtn = new ImgButton(UIManager.getMultiUISkin("plus"));
         this._addBtn.x = 220;
         this._addBtn.y = 66;
         pane.addChild(this._addBtn);
         this._costLableValue = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._costLableValue.y = 100;
         this._costLableValue.width = 254;
         this._costLableValue.autoSize = TextFieldAutoSize.CENTER;
         pane.addChild(this._costLableValue);
         this._okBtn = new Button(Globalization.queding,null,78);
         this._okBtn.x = 48;
         this._okBtn.y = 130;
         pane.addChild(this._okBtn);
         this._cancelBtn = new Button(Globalization.quxiao,null,78);
         this._cancelBtn.x = 156;
         this._cancelBtn.y = 130;
         pane.addChild(this._cancelBtn);
         this.updateCost(int(this._numInput.text));
         pane.addEventListener(MouseEvent.CLICK,this.onClickPanelHandler);
      }
      
      private function onChangeText(param1:Event) : void
      {
         var _loc2_:AllblueLevelUpProxy = AppFacade.instance.retrieveProxy(AllblueLevelUpProxy.NAME) as AllblueLevelUpProxy;
         var _loc3_:Number = Number(MainData.getInstance().userData.gold_num);
         var _loc4_:int = Math.floor(_loc3_ / this._unitGold);
         var _loc5_:int = _loc2_.surplusGoldNum;
         _loc4_ = _loc4_ >= _loc5_ ? _loc5_ : _loc4_;
         if(_loc4_ == 0)
         {
            this._numInput.text = String(1);
            return;
         }
         if(int(this._numInput.text) >= _loc4_)
         {
            this._numInput.text = String(_loc4_);
         }
         else
         {
            this._numInput.text = String(int(this._numInput.text));
         }
         this.updateCost(int(this._numInput.text));
      }
      
      private function updateCost(param1:int) : void
      {
         var _loc2_:int = param1 * this._unitGold;
         var _loc3_:int = param1 * this._unitPoint;
         this._costLableValue.htmlText = StringUtil.substitute(Globalization.getString("AllBlue.33"),_loc2_,_loc3_);
      }
      
      private function onClickPanelHandler(param1:MouseEvent) : void
      {
         var _loc7_:Number = 0;
         var _loc2_:ButtonModel = param1.target as ButtonModel;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:AllblueLevelUpProxy = AppFacade.instance.retrieveProxy(AllblueLevelUpProxy.NAME) as AllblueLevelUpProxy;
         var _loc4_:Number = Number(MainData.getInstance().userData.gold_num);
         var _loc5_:int = Math.floor(_loc4_ / this._unitGold);
         var _loc6_:int = _loc3_.surplusGoldNum;
         _loc5_ = _loc5_ >= _loc6_ ? _loc6_ : _loc5_;
         switch(_loc2_)
         {
            case this._addBtn:
               if(int(this._numInput.text) >= _loc5_)
               {
                  return;
               }
               this._numInput.text = String(int(this._numInput.text) + 1);
               this.updateCost(int(this._numInput.text));
               break;
            case this._reduceBtn:
               if(int(this._numInput.text) <= 1)
               {
                  return;
               }
               this._numInput.text = String(int(this._numInput.text) - 1);
               this.updateCost(int(this._numInput.text));
               break;
            case this._okBtn:
               if(int(this._numInput.text) <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AllBlue.59"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(AllBlueManager.instance.isMaxLevel(_loc3_.curLevel))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AllBlue.53"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(_loc3_.surplusGoldNum <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AllBlue.35"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               _loc7_ = Number(MainData.getInstance().userData.gold_num);
               if(_loc7_ < this._unitGold)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Gl.25"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_ALLBLUE_DONATE_GOLD,int(this._numInput.text));
               this.close();
               break;
            case this._cancelBtn:
               this.close();
         }
      }
      
      override public function show(param1:Object) : void
      {
         this._surplusNum.text = param1.toString();
      }
   }
}

